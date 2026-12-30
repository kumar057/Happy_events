-- Run this script in the Supabase SQL editor.
create extension if not exists pgcrypto;
create table if not exists public.events (
 id uuid primary key default gen_random_uuid(),
 owner_id uuid not null references auth.users(id) on delete cascade,
 slug text not null unique,
 title text not null,
 content jsonb not null default '{}'::jsonb,
 is_published boolean not null default false,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
alter table public.events enable row level security;
drop policy if exists "Owners can read their events" on public.events;
create policy "Owners can read their events" on public.events for select to authenticated using (auth.uid() = owner_id);
drop policy if exists "Owners can create events" on public.events;
create policy "Owners can create events" on public.events for insert to authenticated with check (auth.uid() = owner_id);
drop policy if exists "Owners can update events" on public.events;
create policy "Owners can update events" on public.events for update to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
drop policy if exists "Owners can delete events" on public.events;
create policy "Owners can delete events" on public.events for delete to authenticated using (auth.uid() = owner_id);
drop policy if exists "Published events are public" on public.events;
create policy "Published events are public" on public.events for select to anon using (is_published = true);
create index if not exists events_owner_id_idx on public.events(owner_id);
create index if not exists events_slug_idx on public.events(slug);