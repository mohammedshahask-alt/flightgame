create schema if not exists skybound_private;
revoke all on schema skybound_private from public,anon,authenticated;
create table skybound_private.saves (
 code uuid primary key default gen_random_uuid(),
 medals text not null check (medals ~ '^[0-3]{8}$'),
 created_at timestamptz not null default now()
);
alter table skybound_private.saves enable row level security;
revoke all on skybound_private.saves from public,anon,authenticated;
create function public.skybound_save(medals_text text) returns uuid
language sql security definer set search_path='' as $$
 insert into skybound_private.saves(medals) values(medals_text) returning code;
$$;
create function public.skybound_load(save_code uuid) returns text
language sql stable security definer set search_path='' as $$
 select medals from skybound_private.saves where code=save_code;
$$;
revoke all on function public.skybound_save(text),public.skybound_load(uuid) from public;
grant execute on function public.skybound_save(text),public.skybound_load(uuid) to anon,authenticated;
