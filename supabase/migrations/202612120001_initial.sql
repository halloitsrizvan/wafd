create extension if not exists pgcrypto;
create type public.contribution_status as enum ('created','pending','captured','partially_refunded','refunded','failed','cancelled');
create type public.payment_status as enum ('created','authorized','captured','failed','refunded');

create table public.contribution_options (
  id uuid primary key default gen_random_uuid(), slug text not null unique, name text not null,
  description text not null default '', amount_type text not null check (amount_type in ('custom','fixed')),
  fixed_amount_paise bigint, min_amount_paise bigint, max_amount_paise bigint,
  currency text not null default 'INR' check (currency='INR'), is_active boolean not null default true,
  sort_order integer not null default 0, created_at timestamptz not null default now(), updated_at timestamptz not null default now(), archived_at timestamptz,
  check ((amount_type='fixed' and fixed_amount_paise>0) or (amount_type='custom' and min_amount_paise>0 and max_amount_paise>=min_amount_paise))
);
create table public.contributions (
  id uuid primary key default gen_random_uuid(), option_id uuid not null references public.contribution_options(id),
  amount_paise bigint not null check(amount_paise>0), currency text not null default 'INR' check(currency='INR'),
  donor_name text not null, donor_email text, donor_phone text, status public.contribution_status not null default 'created',
  access_token_hash text not null unique, idempotency_key uuid not null unique, confirmed_at timestamptz,
  refunded_amount_paise bigint not null default 0 check(refunded_amount_paise>=0), created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table public.payment_attempts (
  id uuid primary key default gen_random_uuid(), contribution_id uuid not null references public.contributions(id),
  provider text not null check(provider='razorpay'), provider_order_id text unique, provider_payment_id text unique,
  amount_paise bigint not null check(amount_paise>0), currency text not null check(currency='INR'), status public.payment_status not null default 'created',
  idempotency_key uuid not null unique, last_checked_at timestamptz, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table public.payment_events (
  id uuid primary key default gen_random_uuid(), payment_attempt_id uuid references public.payment_attempts(id),
  provider_event_id text not null unique, event_type text not null, payload jsonb not null,
  signature_valid boolean not null, occurred_at timestamptz, received_at timestamptz not null default now(), processed_at timestamptz
);
create table public.receipts (
  id uuid primary key default gen_random_uuid(), contribution_id uuid not null unique references public.contributions(id),
  receipt_number text not null unique, pdf_storage_path text not null unique, issued_at timestamptz not null default now()
);
create table public.admin_memberships (
  user_id uuid primary key references auth.users(id) on delete restrict, role text not null default 'admin' check(role in ('admin','viewer')),
  created_by uuid references auth.users(id) on delete restrict, created_at timestamptz not null default now()
);
create table public.audit_logs (
  id bigint generated always as identity primary key, actor_user_id uuid references auth.users(id) on delete set null,
  action text not null, entity_type text not null, entity_id text not null, metadata jsonb not null default '{}', created_at timestamptz not null default now()
);
create index contributions_created_idx on public.contributions(created_at desc);
create index contributions_status_idx on public.contributions(status,created_at desc);
create index contributions_email_idx on public.contributions(lower(donor_email));
create index attempts_contribution_idx on public.payment_attempts(contribution_id,created_at desc);
create index events_attempt_idx on public.payment_events(payment_attempt_id,received_at);

alter table public.contribution_options enable row level security;
alter table public.contributions enable row level security;
alter table public.payment_attempts enable row level security;
alter table public.payment_events enable row level security;
alter table public.receipts enable row level security;
alter table public.admin_memberships enable row level security;
alter table public.audit_logs enable row level security;

create function public.is_admin() returns boolean language sql stable security definer set search_path='' as $$
  select exists(select 1 from public.admin_memberships where user_id=auth.uid());
$$;
revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to authenticated;

create policy "active options public read" on public.contribution_options for select to anon,authenticated using (is_active and archived_at is null);
create policy "admins read options" on public.contribution_options for select to authenticated using (public.is_admin());
create policy "admins manage options" on public.contribution_options for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admins read contributions" on public.contributions for select to authenticated using (public.is_admin());
create policy "admins read attempts" on public.payment_attempts for select to authenticated using (public.is_admin());
create policy "admins read events" on public.payment_events for select to authenticated using (public.is_admin());
create policy "admins read receipts" on public.receipts for select to authenticated using (public.is_admin());
create policy "membership self read" on public.admin_memberships for select to authenticated using (user_id=auth.uid());
create policy "admins read audit" on public.audit_logs for select to authenticated using (public.is_admin());
-- No donor table policies and no membership insert/update policies. Backend service-role routes mediate both.

