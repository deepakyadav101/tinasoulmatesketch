-- Run this once in Supabase: Dashboard > SQL Editor > New query > paste > Run
create extension if not exists pgcrypto;

create table if not exists public.reviews (
  id         uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  name       text not null check (char_length(name) between 2 and 40),
  rating     smallint not null check (rating between 1 and 5),
  title      text check (title is null or char_length(title) <= 80),
  body       text not null check (char_length(body) between 20 and 1000),
  status     text not null default 'published' check (status in ('published','hidden')),
  -- block links/spam at the database level too
  constraint no_links check (
    body !~* '(https?://|www\.)' and name !~* '(https?://|www\.)' and coalesce(title,'') !~* '(https?://|www\.)'
  )
);

alter table public.reviews enable row level security;

-- everyone on the internet can READ published reviews
drop policy if exists "public can read published" on public.reviews;
create policy "public can read published" on public.reviews
  for select to anon, authenticated using (status = 'published');

-- everyone can ADD a review, but only as 'published' (cannot edit or delete anyone's)
drop policy if exists "public can insert" on public.reviews;
create policy "public can insert" on public.reviews
  for insert to anon, authenticated with check (status = 'published');

grant usage on schema public to anon, authenticated;
grant select, insert on public.reviews to anon, authenticated;

-- To remove a bad review later: Table Editor > reviews > set status to 'hidden' (or delete the row).
