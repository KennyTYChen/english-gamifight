// English Gamifight – Supabase settings (login, cloud sync, leaderboard)
// 1. Supabase dashboard → Project Settings → API (or "Connect").
// 2. url = Project URL, key = the anon / "publishable" key.
//    NEVER put the service_role / secret key here – this file is public.
// Leave the PASTE_ values to run the app without login (progress stays on the device).
window.CLOUD_CONFIG = {
  url: 'PASTE_YOUR_SUPABASE_PROJECT_URL',
  key: 'PASTE_YOUR_SUPABASE_ANON_KEY'
};
