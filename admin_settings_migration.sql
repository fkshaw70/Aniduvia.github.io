-- ANIDUVIA Admin CMS settings
-- Run once in Supabase Dashboard > SQL Editor.
-- This migration creates a public-readable, admin-writable settings row.
-- It does not change permissions on existing anime, episodes, profiles or comments tables.

create or replace function public.is_aniduvia_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles p
    where p.id = auth.uid()
      and lower(coalesce(p.role, '')) in ('admin', 'owner')
  );
$$;

revoke all on function public.is_aniduvia_admin() from public;
grant execute on function public.is_aniduvia_admin() to authenticated;

create table if not exists public.site_settings (
  id text primary key check (id = 'global'),
  settings jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users(id) on delete set null
);

alter table public.site_settings enable row level security;

grant select on public.site_settings to anon, authenticated;
grant insert, update, delete on public.site_settings to authenticated;

drop policy if exists "Public can read ANIDUVIA site settings" on public.site_settings;
create policy "Public can read ANIDUVIA site settings"
  on public.site_settings for select
  using (true);

drop policy if exists "Admins can insert ANIDUVIA site settings" on public.site_settings;
create policy "Admins can insert ANIDUVIA site settings"
  on public.site_settings for insert to authenticated
  with check (public.is_aniduvia_admin());

drop policy if exists "Admins can update ANIDUVIA site settings" on public.site_settings;
create policy "Admins can update ANIDUVIA site settings"
  on public.site_settings for update to authenticated
  using (public.is_aniduvia_admin())
  with check (public.is_aniduvia_admin());

drop policy if exists "Admins can delete ANIDUVIA site settings" on public.site_settings;
create policy "Admins can delete ANIDUVIA site settings"
  on public.site_settings for delete to authenticated
  using (public.is_aniduvia_admin());
