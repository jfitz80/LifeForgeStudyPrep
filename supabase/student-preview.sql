-- Preview only. Run once in a dedicated Supabase development project.
-- Enable email OTP and set the Magic Link email template to include {{ .Token }}.
-- Configure preview environment variables STUDENT_SUPABASE_URL (no trailing slash)
-- and STUDENT_SUPABASE_PUBLISHABLE_KEY (sb_publishable_ only), then redeploy.
-- Test two separate email accounts at /llqp-diagnostic.html before release.
-- Sessions are memory-only. Refresh requires signing in again. No guest import.
begin;
create table public.student_progress (
 user_id uuid primary key references auth.users(id) on delete cascade,
 progress jsonb not null default '{}'::jsonb check (octet_length(progress::text)<=65536),
 revision integer not null default 0 check(revision>=0)
);
alter table public.student_progress enable row level security;
revoke all on public.student_progress from public, anon, authenticated;
grant select, insert(user_id), update(progress,revision) on public.student_progress to authenticated;
create policy own_progress on public.student_progress for all to authenticated
 using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
commit;
