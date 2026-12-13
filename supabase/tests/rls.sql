begin;
set local role anon;
select count(*) from public.contribution_options;
-- These statements must fail under pgTAP/local Supabase: select * from public.contributions; insert into public.admin_memberships(user_id) values(gen_random_uuid());
rollback;

