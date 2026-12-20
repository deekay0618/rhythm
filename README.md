# Rhythm

A calm personal life planner — Today, Calendar, Plans, Health, Money, Family, Library and Journal in one screen.

- Clean empty start, no mock data. Enter your name on first open.
- Currency in rupees (₹). Chennai / IST clock.
- Reset always asks for confirmation and backs up first, with restore and export/import.
- Works on-device out of the box (localStorage). Add Supabase config for email sign-in and cross-device sync.

## Host on GitHub Pages

Repo Settings → Pages → Source: Deploy from a branch → Branch `main`, folder `/ (root)`.
Your site: `https://YOUR-USERNAME.github.io/rhythm/`

## Enable sync (Supabase, free)

1. Create a project at supabase.com named `rhythm`.
2. SQL Editor → run `supabase.sql` from this repo.
3. Authentication → URL Configuration: set Site URL and Redirect URL to your Pages URL.
4. Project Settings → API: copy Project URL and anon/publishable key into the `CONFIG` block at the top of the script in `index.html` (`SUPABASE_URL`, `SUPABASE_ANON_KEY`). These are public values; Row Level Security protects each person's data. Never commit the `service_role` key or database password.

Each signed-in person gets one private row; their name and entries follow them to any device where they sign in with the same email.
