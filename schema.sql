create extension if not exists pgcrypto;
create table if not exists public.internships (
 id uuid primary key default gen_random_uuid(),
 source text not null,
 source_id text not null,
 company text not null,
 role text not null,
 stipend text,
 skills text[] not null default '{}',
 location text,
 internship_type text,
 duration text,
 application_url text not null,
 published_at timestamptz,
 expires_at timestamptz,
 last_seen_at timestamptz not null default now(),
 active boolean not null default true,
 unique(source,source_id)
);
create index if not exists internships_latest_idx on public.internships(published_at desc nulls last) where active;
alter table public.internships enable row level security;
drop policy if exists "Anyone can read active internships" on public.internships;
create policy "Anyone can read active internships" on public.internships for select using(active and (expires_at is null or expires_at>now()));
