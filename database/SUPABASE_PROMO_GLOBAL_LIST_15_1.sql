-- MINING TYCOON-ULTRA 15.1 — globalna lista aktywnych kodów promocyjnych
-- Uruchom w Supabase SQL Editor po wcześniejszym utworzeniu tabel
-- public.mining_promo_codes oraz funkcji public.mining_redeem_promo.
-- Zwraca wyłącznie aktywne, niewygasłe kody z dostępnym limitem.
-- Nie ujawnia listy wykorzystań ani danych innych graczy.

create or replace function public.mining_list_active_promos()
returns table (
  code text,
  coins numeric,
  gems numeric,
  crystals numeric,
  titan_shards numeric,
  expires_at timestamptz
)
language sql
stable
security definer
set search_path = ''
as $$
  select
    p.code,
    p.coins,
    p.gems,
    p.crystals,
    p.titan_shards,
    p.expires_at
  from public.mining_promo_codes as p
  where p.active = true
    and (p.expires_at is null or p.expires_at > now())
    and (p.max_uses = 0 or p.used_count < p.max_uses)
  order by p.created_at desc;
$$;

revoke all on function public.mining_list_active_promos() from public, anon;
grant execute on function public.mining_list_active_promos() to authenticated;
