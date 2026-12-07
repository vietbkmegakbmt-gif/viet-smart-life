-- VIET SMART LIFE 5.24 WEB
-- Chay trong Supabase Dashboard > SQL Editor > New query.
-- Bang nay chi luu goi du lieu dong bo cua tai khoan da dang nhap.
-- Khong luu service_role key trong ma nguon trinh duyet.

create table if not exists public.vsl_user_sync (
  owner_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create or replace function public.vsl_sync_touch_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists vsl_user_sync_touch on public.vsl_user_sync;
create trigger vsl_user_sync_touch
before update on public.vsl_user_sync
for each row execute function public.vsl_sync_touch_updated_at();

alter table public.vsl_user_sync enable row level security;

drop policy if exists vsl_sync_read_own on public.vsl_user_sync;
create policy vsl_sync_read_own
on public.vsl_user_sync
for select to authenticated
using (owner_id = auth.uid() and lower(coalesce(auth.jwt()->>'email','')) = 'vietbk.mega.kbmt@gmail.com');

drop policy if exists vsl_sync_insert_own on public.vsl_user_sync;
create policy vsl_sync_insert_own
on public.vsl_user_sync
for insert to authenticated
with check (owner_id = auth.uid() and lower(coalesce(auth.jwt()->>'email','')) = 'vietbk.mega.kbmt@gmail.com');

drop policy if exists vsl_sync_update_own on public.vsl_user_sync;
create policy vsl_sync_update_own
on public.vsl_user_sync
for update to authenticated
using (owner_id = auth.uid() and lower(coalesce(auth.jwt()->>'email','')) = 'vietbk.mega.kbmt@gmail.com')
with check (owner_id = auth.uid() and lower(coalesce(auth.jwt()->>'email','')) = 'vietbk.mega.kbmt@gmail.com');

grant select, insert, update on public.vsl_user_sync to authenticated;
revoke all on public.vsl_user_sync from anon;
