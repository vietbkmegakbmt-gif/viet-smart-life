-- VIET SMART LIFE GPS: chay toan bo trong Supabase > SQL Editor > New query.
create extension if not exists pgcrypto;
create table if not exists public.vsl_pairing_codes (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null,
  code_hash text not null unique,
  expires_at timestamptz not null,
  claimed_by uuid,
  created_at timestamptz not null default now()
);
create table if not exists public.vsl_paired_devices (
  owner_id uuid not null,
  device_id uuid not null,
  created_at timestamptz not null default now(),
  primary key(owner_id, device_id)
);
create table if not exists public.vsl_route_points (
  id bigint generated always as identity primary key,
  owner_id uuid not null,
  device_id uuid not null,
  latitude double precision not null,
  longitude double precision not null,
  accuracy double precision,
  recorded_at timestamptz not null default now()
);
create index if not exists vsl_route_points_owner_time_idx on public.vsl_route_points(owner_id, recorded_at desc);
alter table public.vsl_pairing_codes enable row level security;
alter table public.vsl_paired_devices enable row level security;
alter table public.vsl_route_points enable row level security;
drop policy if exists vsl_points_owner_read on public.vsl_route_points;
create policy vsl_points_owner_read on public.vsl_route_points for select to authenticated using (owner_id = auth.uid());
drop policy if exists vsl_points_paired_insert on public.vsl_route_points;
create policy vsl_points_paired_insert on public.vsl_route_points for insert to authenticated with check (exists(select 1 from public.vsl_paired_devices d where d.owner_id = vsl_route_points.owner_id and d.device_id = auth.uid()));
create or replace function public.vsl_create_pairing_code() returns text language plpgsql security definer set search_path=public, extensions as $$
declare c text;
begin
 if auth.uid() is null then raise exception 'Not authenticated'; end if;
 c := upper(encode(gen_random_bytes(4),'hex'));
 insert into public.vsl_pairing_codes(owner_id,code_hash,expires_at) values(auth.uid(),encode(digest(c,'sha256'),'hex'),now()+interval '10 minutes');
 return c;
end; $$;
create or replace function public.vsl_claim_pairing_code(p_code text) returns uuid language plpgsql security definer set search_path=public, extensions as $$
declare o uuid;
begin
 if auth.uid() is null then raise exception 'Not authenticated'; end if;
 update public.vsl_pairing_codes set claimed_by=auth.uid() where code_hash=encode(digest(upper(trim(p_code)),'sha256'),'hex') and expires_at>now() and claimed_by is null returning owner_id into o;
 if o is null then raise exception 'Ma ghep noi khong hop le, da het han hoac da su dung'; end if;
 insert into public.vsl_paired_devices(owner_id,device_id) values(o,auth.uid()) on conflict do nothing;
 return o;
end; $$;
revoke all on function public.vsl_create_pairing_code() from public;
revoke all on function public.vsl_claim_pairing_code(text) from public;
grant execute on function public.vsl_create_pairing_code() to authenticated;
grant execute on function public.vsl_claim_pairing_code(text) to authenticated;
grant select,insert on public.vsl_route_points to authenticated;


-- NANG CAP QUAN LY TOI DA 5 DIEN THOAI DONG THOI
alter table public.vsl_paired_devices add column if not exists device_name text not null default 'Điện thoại';
drop policy if exists vsl_devices_owner_read on public.vsl_paired_devices;
create policy vsl_devices_owner_read on public.vsl_paired_devices for select to authenticated using (owner_id = auth.uid());
drop policy if exists vsl_devices_self_update on public.vsl_paired_devices;
create policy vsl_devices_self_update on public.vsl_paired_devices for update to authenticated using (device_id = auth.uid()) with check (device_id = auth.uid());
grant select, update on public.vsl_paired_devices to authenticated;

-- Thay ham claim cu bang ham co khoa dong bo va gioi han 5 thiet bi moi tai khoan.
create or replace function public.vsl_claim_pairing_code(p_code text) returns uuid
language plpgsql security definer set search_path=public, extensions as $$
declare o uuid; device_count integer;
begin
 if auth.uid() is null then raise exception 'Not authenticated'; end if;
 update public.vsl_pairing_codes
   set claimed_by=auth.uid()
   where code_hash=encode(digest(upper(trim(p_code)),'sha256'),'hex')
     and expires_at>now() and claimed_by is null
   returning owner_id into o;
 if o is null then raise exception 'Ma ghep noi khong hop le, da het han hoac da su dung'; end if;
 perform pg_advisory_xact_lock(hashtext(o::text));
 if exists(select 1 from public.vsl_paired_devices where owner_id=o and device_id=auth.uid()) then
   return o;
 end if;
 select count(*) into device_count from public.vsl_paired_devices where owner_id=o;
 if device_count >= 5 then
   raise exception 'Tai khoan da dat gioi han 5 dien thoai. Hay go mot thiet bi cu truoc.';
 end if;
 insert into public.vsl_paired_devices(owner_id,device_id,device_name)
 values(o,auth.uid(),'Điện thoại') on conflict(owner_id,device_id) do nothing;
 return o;
end; $$;
revoke all on function public.vsl_claim_pairing_code(text) from public;
grant execute on function public.vsl_claim_pairing_code(text) to authenticated;

drop policy if exists vsl_devices_owner_delete on public.vsl_paired_devices;
create policy vsl_devices_owner_delete on public.vsl_paired_devices for delete to authenticated using (owner_id = auth.uid());
grant delete on public.vsl_paired_devices to authenticated;
