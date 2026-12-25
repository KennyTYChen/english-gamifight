# English Gamifight

Gamified English trainer – A1 to C2, 10,872 words (Oxford 5000 + IELTS/TOEFL), 51 grammar topics,
33 stories, 9 games. Works offline and installs like an app. Optional login, cloud sync and
leaderboard with Supabase.

## 1. Put it on GitHub Pages
1. Create a repository (e.g. `english-gamifight`) and upload **all files in this folder**, including `.nojekyll`.
2. Repository → **Settings → Pages** → Source: *Deploy from a branch* → `main` / `(root)` → Save.
3. After a minute the app is live at `https://<your-user>.github.io/english-gamifight/`.

Without step 2 below the app already works – progress is saved on each device.

## 2. Turn on login, sync and the leaderboard (Supabase)
1. Create a project at supabase.com (or reuse the German app's project – the tables here are separate: `en_players`, `en_progress`).
2. **SQL Editor** → New query → paste `supabase-setup.sql` → **Run**.
3. **Authentication → URL Configuration**
   - Site URL: your GitHub Pages address
   - Redirect URLs: add the same address (needed for e-mail confirmation and password reset).
4. **Project Settings → API**: copy the *Project URL* and the *anon / publishable* key into `config.js`
   (never the service_role key – this file is public). Commit the change.
5. Reload the app: a sign-in screen appears. People can create an account or continue without one.

## 3. Offline and installing
- Open the site once while online; after that it works without internet.
- iPhone/iPad (Safari): Share → *Add to Home Screen*. Android/desktop Chrome or Edge: *Install app*.
- Progress made offline syncs to the account the next time the device is online.

## Updating
Replace `index.html`, then change `CACHE` in `sw.js` (e.g. `english-gamifight-v2`) so devices load the new version.

## Credits
Levels follow the Oxford 3000/5000 CEFR lists. Meanings and word forms partly from ECDICT (MIT licence).
Some example sentences from Tatoeba.org (CC BY 2.0 FR).
