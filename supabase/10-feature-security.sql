-- Galeri & Pazar 2D: güvenlik ve gerçek oyuncu işlemleri
-- Supabase SQL Editor'de bir kez çalıştırın.
grant usage on schema public to authenticated;
grant select, insert, update on public.profiles to authenticated;
alter table public.profiles enable row level security;
drop policy if exists profiles_select_own on public.profiles;
create policy profiles_select_own on public.profiles for select to authenticated using (id = auth.uid());
drop policy if exists profiles_insert_own on public.profiles;
create policy profiles_insert_own on public.profiles for insert to authenticated with check (id = auth.uid());
drop policy if exists profiles_update_own on public.profiles;
create policy profiles_update_own on public.profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());
-- İlan sahipliği ve işlemlerini yalnızca giriş yapan oyuncuya bağlar.
grant select, insert, update, delete on public.market_listings to authenticated;
alter table public.market_listings enable row level security;
drop policy if exists market_read_authenticated on public.market_listings;
create policy market_read_authenticated on public.market_listings for select to authenticated using (true);
drop policy if exists market_insert_owner on public.market_listings;
create policy market_insert_owner on public.market_listings for insert to authenticated with check (seller_id = auth.uid());
drop policy if exists market_update_owner on public.market_listings;
create policy market_update_owner on public.market_listings for update to authenticated using (seller_id = auth.uid()) with check (seller_id = auth.uid());
drop policy if exists market_delete_owner on public.market_listings;
create policy market_delete_owner on public.market_listings for delete to authenticated using (seller_id = auth.uid());
