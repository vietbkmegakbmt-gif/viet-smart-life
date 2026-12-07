-- VIET SMART LIFE: GPS tracking with hashed pairing tokens.
-- Run the whole script in Supabase Dashboard > SQL Editor > New query.
create extension if not exists pgcrypto;
create table if not exists public.vsl_gps_sessions (
  id uuid primary key default gen_random_uuid(),
  owner_hash text not null,
  phone_hash text not null,
  created_at timestamptz not null default now(),
  active boolean not null default true
);
create table if not exists public.vsl_gps_points (
  id bigint generated always as identity primary key,
  session_id uuid not null references public.vsl_gps_sessions(id) on delete cascade,
  lat double precision not null check (lat between -90 and 90),
  lon double precision not null check (lon between -180 and 180),
  accuracy double precision,
  recorded_at timestamptz not null default now()
);
alter table public.vsl_gps_sessions enable row level security;
alter table public.vsl_gps_points enable row level security;
revoke all on public.vsl_gps_sessions from anon, authenticated;
revoke all on public.vsl_gps_points from anon, authenticated;

create or replace function public.vsl_create_gps_session(p_owner_hash text, p_phone_hash text)
returns uuid language plpgsql security definer set search_path=public, extensions as $$
declare v_id uuid;
begin
 if length(p_owner_hash) <> 64 or length(p_phone_hash) <> 64 then raise exception 'Invalid pairing hashes'; end if;
 insert into public.vsl_gps_sessions(owner_hash,phone_hash) values(p_owner_hash,p_phone_hash) returning id into v_id;
 return v_id;
end; $$;

create or replace function public.vsl_add_gps_point(p_session_id uuid,p_phone_token_hash text,p_lat double precision,p_lon double precision,p_accuracy double precision,p_recorded_at timestamptz)
returns boolean language plpgsql security definer set search_path=public, extensions as $$
declare v_ok boolean;
begin
 select active and phone_hash=p_phone_token_hash into v_ok from public.vsl_gps_sessions where id=p_session_id;
 if coalesce(v_ok,false) is not true then raise exception 'Invalid or inactive phone pairing'; end if;
 insert into public.vsl_gps_points(session_id,lat,lon,accuracy,recorded_at) values(p_session_id,p_lat,p_lon,p_accuracy,coalesce(p_recorded_at,now()));
 return true;
end; $$;

create or replace function public.vsl_get_gps_points(p_session_id uuid,p_owner_token text)
returns table(id bigint,lat double precision,lon double precision,accuracy double precision,recorded_at timestamptz)
language plpgsql security definer set search_path=public, extensions as $$
declare v_hash text;
begin
 v_hash:=encode(digest(p_owner_token,'sha256'),'hex');
 if not exists(select 1 from public.vsl_gps_sessions where id=p_session_id and owner_hash=v_hash) then raise exception 'Invalid owner token'; end if;
 return query select p.id,p.lat,p.lon,p.accuracy,p.recorded_at from public.vsl_gps_points p where p.session_id=p_session_id order by p.recorded_at asc;
end; $$;

create or replace function public.vsl_stop_gps_session(p_session_id uuid,p_owner_token text)
returns boolean language plpgsql security definer set search_path=public, extensions as $$
declare v_hash text;
begin
 v_hash:=encode(digest(p_owner_token,'sha256'),'hex');
 update public.vsl_gps_sessions set active=false where id=p_session_id and owner_hash=v_hash;
 if not found then raise exception 'Invalid owner token'; end if;
 return true;
end; $$;

revoke all on function public.vsl_create_gps_session(text,text) from public;
revoke all on function public.vsl_add_gps_point(uuid,text,double precision,double precision,double precision,timestamptz) from public;
revoke all on function public.vsl_get_gps_points(uuid,text) from public;
revoke all on function public.vsl_stop_gps_session(uuid,text) from public;
grant execute on function public.vsl_create_gps_session(text,text) to anon, authenticated;
grant execute on function public.vsl_add_gps_point(uuid,text,double precision,double precision,double precision,timestamptz) to anon, authenticated;
grant execute on function public.vsl_get_gps_points(uuid,text) to anon, authenticated;
grant execute on function public.vsl_stop_gps_session(uuid,text) to anon, authenticated;
