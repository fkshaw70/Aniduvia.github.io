-- Run this once in the Supabase SQL Editor before using manual catalog grouping.
-- This is additive: it does not rename, delete, or move any anime or episode rows.
alter table public.anime
  add column if not exists catalog_group_id text;

create index if not exists anime_catalog_group_id_idx
  on public.anime (catalog_group_id)
  where catalog_group_id is not null;
