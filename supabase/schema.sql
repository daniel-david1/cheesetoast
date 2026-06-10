-- ===== CHEESE TOAST — Supabase schema =====
-- Run this in the Supabase SQL Editor (Dashboard → SQL → New query → Run).

-- Waitlist / "notify me" signups from the website
create table if not exists public.signups (
  id          bigint generated always as identity primary key,
  email       text not null,
  source      text default 'website',     -- where the signup came from
  created_at  timestamptz not null default now()
);

-- one row per email (ignore duplicate sign-ups)
create unique index if not exists signups_email_unique on public.signups (lower(email));

-- Row Level Security: allow anonymous visitors to INSERT only (no read/update/delete from the client)
alter table public.signups enable row level security;

drop policy if exists "anon can insert signups" on public.signups;
create policy "anon can insert signups"
  on public.signups
  for insert
  to anon
  with check (true);

-- NOTE: there is intentionally NO select policy for anon, so the public anon key
-- cannot read the email list. View signups from the Supabase dashboard (Table editor),
-- which uses the service role and bypasses RLS.
