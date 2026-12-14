-- Forward-only migration from Supabase Auth identifiers to Neon Managed Auth.
-- Application routes enforce membership authorization after validating the
-- Managed Better Auth session. Database credentials remain server-only.

drop policy if exists "membership self read" on public.admin_memberships;
drop policy if exists "admins read options" on public.contribution_options;
drop policy if exists "admins manage options" on public.contribution_options;
drop policy if exists "admins read contributions" on public.contributions;
drop policy if exists "admins read attempts" on public.payment_attempts;
drop policy if exists "admins read events" on public.payment_events;
drop policy if exists "admins read receipts" on public.receipts;
drop policy if exists "admins read audit" on public.audit_logs;

drop function if exists public.is_admin();

alter table public.admin_memberships
  drop constraint if exists admin_memberships_user_id_fkey,
  drop constraint if exists admin_memberships_created_by_fkey;

alter table public.audit_logs
  drop constraint if exists audit_logs_actor_user_id_fkey;

alter table public.admin_memberships
  alter column user_id type text using user_id::text,
  alter column created_by type text using created_by::text;

alter table public.audit_logs
  alter column actor_user_id type text using actor_user_id::text;

alter table public.admin_memberships
  add constraint admin_memberships_neon_user_fkey
    foreign key (user_id) references neon_auth."user"(id) on delete restrict,
  add constraint admin_memberships_creator_neon_user_fkey
    foreign key (created_by) references neon_auth."user"(id) on delete restrict;

alter table public.audit_logs
  add constraint audit_logs_actor_neon_user_fkey
    foreign key (actor_user_id) references neon_auth."user"(id) on delete set null;
