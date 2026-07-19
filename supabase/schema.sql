-- DamuLink Supabase schema
-- Run this in the Supabase SQL editor (Project -> SQL Editor -> New query).
-- Requires the pgcrypto extension for gen_random_uuid(), which Supabase
-- enables by default.

-- ============================================================
-- profiles
-- One row per auth user. id matches auth.users.id.
-- ============================================================
create table if not exists profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text not null default '',
  donor_id text,
  blood_type text,
  points integer not null default 0,
  created_at timestamptz not null default now()
);

alter table profiles enable row level security;

create policy "Users can view their own profile"
  on profiles for select
  using (auth.uid() = id);

create policy "Users can update their own profile"
  on profiles for update
  using (auth.uid() = id);

create policy "Users can insert their own profile"
  on profiles for insert
  with check (auth.uid() = id);

-- ============================================================
-- donations
-- ============================================================
create table if not exists donations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  donation_date timestamptz not null,
  location text not null default '',
  donation_type text not null default 'Whole Blood',
  status text not null default 'scheduled', -- scheduled | completed | cancelled
  created_at timestamptz not null default now()
);

alter table donations enable row level security;

create policy "Users can view their own donations"
  on donations for select
  using (auth.uid() = user_id);

create policy "Users can insert their own donations"
  on donations for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own donations"
  on donations for update
  using (auth.uid() = user_id);

-- ============================================================
-- badges (catalog, readable by everyone)
-- ============================================================
create table if not exists badges (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  name text not null,
  category text not null
);

alter table badges enable row level security;

create policy "Anyone can view the badge catalog"
  on badges for select
  using (true);

-- ============================================================
-- user_badges (which badges each user has earned)
-- ============================================================
create table if not exists user_badges (
  user_id uuid not null references auth.users (id) on delete cascade,
  badge_id uuid not null references badges (id) on delete cascade,
  earned_at timestamptz not null default now(),
  primary key (user_id, badge_id)
);

alter table user_badges enable row level security;

create policy "Users can view their own earned badges"
  on user_badges for select
  using (auth.uid() = user_id);

-- ============================================================
-- rewards (catalog, readable by everyone)
-- ============================================================
create table if not exists rewards (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text not null default '',
  points_cost integer not null
);

alter table rewards enable row level security;

create policy "Anyone can view the rewards catalog"
  on rewards for select
  using (true);

-- ============================================================
-- reward_redemptions
-- ============================================================
create table if not exists reward_redemptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  reward_id uuid not null references rewards (id) on delete cascade,
  redeemed_at timestamptz not null default now()
);

alter table reward_redemptions enable row level security;

create policy "Users can view their own redemptions"
  on reward_redemptions for select
  using (auth.uid() = user_id);

-- Redemption should happen atomically (check points, deduct, insert row)
-- so it belongs in a SECURITY DEFINER function rather than as separate
-- client-side calls, which could race and let points go negative.
create or replace function redeem_reward(reward_id_input uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  cost integer;
  current_points integer;
begin
  select points_cost into cost from rewards where id = reward_id_input;
  if cost is null then
    raise exception 'Reward not found';
  end if;

  select points into current_points from profiles where id = auth.uid() for update;
  if current_points is null or current_points < cost then
    raise exception 'Not enough points';
  end if;

  update profiles set points = points - cost where id = auth.uid();
  insert into reward_redemptions (user_id, reward_id) values (auth.uid(), reward_id_input);
end;
$$;

-- ============================================================
-- teams
-- ============================================================
create table if not exists teams (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  created_by uuid references auth.users (id),
  created_at timestamptz not null default now()
);

alter table teams enable row level security;

create policy "Anyone can view teams"
  on teams for select
  using (true);

create policy "Authenticated users can create teams"
  on teams for insert
  with check (auth.uid() = created_by);

create table if not exists team_members (
  team_id uuid not null references teams (id) on delete cascade,
  user_id uuid not null references auth.users (id) on delete cascade,
  joined_at timestamptz not null default now(),
  primary key (user_id) -- a user can only be on one team at a time
);

alter table team_members enable row level security;

create policy "Anyone can view team membership"
  on team_members for select
  using (true);

create policy "Users can join/leave teams themselves"
  on team_members for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- ============================================================
-- Seed data (optional) — sample badges and rewards so the app
-- isn't empty the first time you run it.
-- ============================================================
insert into badges (code, name, category) values
  ('welcome', 'Welcome', 'General'),
  ('blood_donor', 'Blood Donor', 'General'),
  ('power_red_donor', 'Power Red Donor', 'General'),
  ('platelet_donor', 'Platelet Donor', 'General'),
  ('ab_elite_donor', 'AB Elite Donor', 'General'),
  ('first_timer', 'First Timer', 'Donations'),
  ('second_timer', 'Second Timer', 'Donations'),
  ('hat_trick', 'Hat Trick', 'Donations')
on conflict (code) do nothing;

insert into rewards (name, description, points_cost) values
  ('Beanie Hat', 'Keep warm wherever the day takes you.', 400),
  ('$10 e-gift card', 'Choose from your choice of merchants.', 500)
on conflict do nothing;
