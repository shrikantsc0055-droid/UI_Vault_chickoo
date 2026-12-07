-- UI_Vault_chickoo: run this entire script in Supabase SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.components (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null,
  language text not null,
  description text not null default '',
  tags text[] not null default '{}',
  source_code text not null,
  thumbnail_url text,
  is_published boolean not null default false,
  created_by uuid not null references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists components_published_created_idx
  on public.components (is_published, created_at desc);
create index if not exists components_category_idx
  on public.components (category);

create or replace function public.is_ui_vault_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1 from public.admin_users
    where user_id = (select auth.uid())
  );
$$;

alter table public.admin_users enable row level security;
alter table public.components enable row level security;

drop policy if exists "Admins can read admin list" on public.admin_users;
create policy "Admins can read admin list" on public.admin_users
  for select to authenticated using (public.is_ui_vault_admin());

drop policy if exists "Public reads published components" on public.components;
create policy "Public reads published components" on public.components
  for select to anon, authenticated
  using (is_published or public.is_ui_vault_admin());

drop policy if exists "Admins insert components" on public.components;
create policy "Admins insert components" on public.components
  for insert to authenticated
  with check (public.is_ui_vault_admin() and created_by = (select auth.uid()));

drop policy if exists "Admins update components" on public.components;
create policy "Admins update components" on public.components
  for update to authenticated
  using (public.is_ui_vault_admin())
  with check (public.is_ui_vault_admin());

drop policy if exists "Admins delete components" on public.components;
create policy "Admins delete components" on public.components
  for delete to authenticated
  using (public.is_ui_vault_admin());

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('component-thumbnails','component-thumbnails',true,10485760,
  array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set public = true, file_size_limit = 10485760;

drop policy if exists "Public can view component thumbnails" on storage.objects;
create policy "Public can view component thumbnails" on storage.objects
  for select to anon, authenticated
  using (bucket_id = 'component-thumbnails');

drop policy if exists "Admins upload component thumbnails" on storage.objects;
create policy "Admins upload component thumbnails" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'component-thumbnails' and public.is_ui_vault_admin());

drop policy if exists "Admins update component thumbnails" on storage.objects;
create policy "Admins update component thumbnails" on storage.objects
  for update to authenticated
  using (bucket_id = 'component-thumbnails' and public.is_ui_vault_admin())
  with check (bucket_id = 'component-thumbnails' and public.is_ui_vault_admin());

drop policy if exists "Admins delete component thumbnails" on storage.objects;
create policy "Admins delete component thumbnails" on storage.objects
  for delete to authenticated
  using (bucket_id = 'component-thumbnails' and public.is_ui_vault_admin());

-- After creating your account under Supabase Authentication > Users, run:
-- insert into public.admin_users (user_id)
-- select id from auth.users where email = 'YOUR_LOGIN_EMAIL';
