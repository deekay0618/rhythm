# Rhythm

A calm personal life planner — Today, Calendar, Plans, Health, Money, Family, Library and Journal in one screen.

Made for Kee, and open for everyone to use. ♡ specially curated for Kee — on every page.

- Faster, calmer motion: still Blossom/Mountain background with a few drifting petals/sparkles (Blossom) or snow/mist (Mountain); lighter glass so scrolling stays smooth on phones.
- Calendar Month / Week / Year views, recurring blocks (daily, weekly, monthly), goal next steps that land on Today, and a Sunday/Monday weekly-review prompt.
- Clean empty start, no mock data. Enter your name on first open.
- Currency in rupees (₹). Chennai / IST clock.
- Past Logs: view and edit any past day's journal, mood, health, money, tasks and notes.
- Reset always asks for confirmation and backs up first, with restore and export/import.
- Works on-device out of the box. Add Firebase config for sign-in and cross-device sync: sign in on another device and previous logs appear, live-updating.

## Host on GitHub Pages

Repo Settings → Pages → Source: Deploy from a branch → Branch `main`, folder `/ (root)`.
Your site: `https://YOUR-USERNAME.github.io/rhythm/`

## Enable sync (Firebase, free)

1. Create a project at console.firebase.google.com named `rhythm`; add a Web app and copy its `firebaseConfig` values into the `CONFIG` block at the top of the script in `index.html`. The web apiKey is a public identifier; security rules protect each person's data. Never commit any private key.
2. Authentication: enable Email/Password and Google; add your Pages domain under Authorized domains.
3. Firestore Database: create in Production mode; publish these rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
  }
}
```

Each signed-in person gets one private document `users/{uid}` holding their name, full state including past logs, and backup.
