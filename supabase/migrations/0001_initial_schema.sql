-- BLACK SHIELD: initial Supabase schema.
-- Apply in a new Supabase project only after reviewing the policies.
create extension if not exists pgcrypto;

create type public.member_role as enum ('user', 'guardian');
create type public.commitment_status as enum ('pending', 'active', 'completed', 'cancelled');
create type public.emergency_status as enum ('pending', 'approved', 'denied', 'expired');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now()
);

create table public.guardian_links (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  guardian_id uuid not null references public.profiles(id) on delete cascade,
  status text not null check (status in ('invited','active','revoked')) default 'invited',
  created_at timestamptz not null default now(),
  unique(user_id, guardian_id),
  check (user_id <> guardian_id)
);

create table public.commitments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  starts_at timestamptz,
  ends_at timestamptz,
  duration_days int not null default 90 check (duration_days = 90),
  status public.commitment_status not null default 'pending',
  created_at timestamptz not null default now()
);

create table public.emergency_requests (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  guardian_id uuid not null references public.profiles(id) on delete restrict,
  reason text,
  status public.emergency_status not null default 'pending',
  requested_at timestamptz not null default now(),
  review_deadline timestamptz not null default (now() + interval '24 hours'),
  reviewed_at timestamptz,
  -- Never store a plaintext one-time code here. Store only a server-side hash
  -- in a separate protected table/function when that feature is implemented.
  created_at timestamptz not null default now()
);

create table public.registered_devices (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  platform text not null check (platform in ('android','ios','windows','macos','linux')),
  device_label text,
  last_seen_at timestamptz,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.guardian_links enable row level security;
alter table public.commitments enable row level security;
alter table public.emergency_requests enable row level security;
alter table public.registered_devices enable row level security;

-- A signed-in user can read/update only their own profile.
create policy "profile owner read" on public.profiles
for select to authenticated using (id = auth.uid());
create policy "profile owner update" on public.profiles
for update to authenticated using (id = auth.uid()) with check (id = auth.uid());

-- A user sees their links; a guardian sees invitations/links addressed to them.
create policy "linked parties read guardian links" on public.guardian_links
for select to authenticated
using (user_id = auth.uid() or guardian_id = auth.uid());

-- Commitment rows are readable only by the account owner.
create policy "owner reads commitments" on public.commitments
for select to authenticated using (user_id = auth.uid());

-- Emergency request visibility is limited to the requesting user and assigned guardian.
create policy "parties read emergency requests" on public.emergency_requests
for select to authenticated
using (user_id = auth.uid() or guardian_id = auth.uid());

-- Devices are visible only to their owner.
create policy "owner reads devices" on public.registered_devices
for select to authenticated using (user_id = auth.uid());

-- Intentionally no client-side INSERT/UPDATE/DELETE policies for sensitive
-- tables. Create narrowly scoped server-side Edge Functions after identity,
-- guardian acceptance, rate limits, audit logging and recovery are designed.
-- Never expose the Supabase service-role key in the mobile app.