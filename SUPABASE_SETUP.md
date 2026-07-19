# Connecting DamuLink to Supabase

## 1. Create a project
Go to [supabase.com](https://supabase.com), create a project, then open
**Project Settings -> API** and copy the **Project URL** and **anon public**
key.

## 2. Add your credentials
Open `lib/config/supabase_config.dart` and replace the placeholders:

```dart
class SupabaseConfig {
  static const String url = 'https://YOUR_PROJECT_REF.supabase.co';
  static const String anonKey = 'YOUR_SUPABASE_ANON_KEY';
}
```

## 3. Create the tables
Open **SQL Editor** in your Supabase dashboard, paste in the contents of
`supabase/schema.sql` from this project, and run it. This creates:

- `profiles` — one row per user (name, donor id, points)
- `donations` — each user's donation history
- `badges` / `user_badges` — badge catalog + which ones each user earned
- `rewards` / `reward_redemptions` — reward catalog + redemption log,
  plus a `redeem_reward()` function that deducts points atomically
- `teams` / `team_members`

Row Level Security is turned on for every table, with policies so a user
can only read/write their own rows (badges and rewards catalogs are
readable by everyone, since they're not user-specific).

## 4. Turn on email auth
In **Authentication -> Providers**, email/password is on by default. If
you want to skip email confirmation while testing, go to
**Authentication -> Settings** and turn off "Confirm email" — just
remember to turn it back on before you ship.

## 5. Install and run
```bash
flutter pub get
flutter run
```

## What's already wired up
- `lib/services/supabase_service.dart` initializes the client in `main.dart`
- `lib/services/auth_repository.dart` — sign up / sign in / sign out
- `lib/services/profile_repository.dart` — read/update the current user's profile
- `lib/services/donation_repository.dart` — donation history + scheduling
- `lib/services/badge_repository.dart` — badge catalog + earned badges
- `lib/services/reward_repository.dart` — reward catalog + redemption

Screens using real data now: splash (session check), login, signup,
settings (sign out), profile, home (welcome name), donation history,
badges, rewards.

## Screens still using mock/static content
`schedule_screen.dart`'s "Find Appointments" button doesn't call
`DonationRepository.scheduleDonation()` yet — wire that up if you want
scheduling to actually write a row. `teams_screen.dart` and
`my_team_screen.dart` still show static sample data; the `teams` /
`team_members` tables exist in the schema if you want to build that out
next. The reference/informational screens (eligibility, medications,
donation process, etc.) are static text and don't need a database.

## Adding badges automatically when someone donates
Right now nothing marks a badge as earned. The simplest approach is a
Postgres trigger on `donations` insert that checks the user's donation
count and inserts into `user_badges` when a milestone is hit — ask if
you want that trigger written out.
