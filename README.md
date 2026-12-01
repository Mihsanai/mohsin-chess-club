# Mohsin Chess Club — Version 2 (GitHub Pages)

Premium chess-club web app starter for Government Hazi Muhammad Mohsin College.

## Files
- `index.html` — UI and board layout
- `app.js` — chess logic, Stockfish loader, Supabase auth and room sync
- `supabase-schema.sql` — database table, RLS policies and Realtime publication

## Publish on GitHub Pages
1. Create a GitHub repository, e.g. `mohsin-chess-club`.
2. Upload all three files to the repository root (not inside another folder).
3. Go to Settings → Pages → Deploy from a branch.
4. Choose `main` and `/(root)`, then Save.

## Enable real accounts and online multiplayer (Supabase)
1. Create a project at https://supabase.com/ (club executive/advisor should own it).
2. In Supabase, open SQL Editor and run all of `supabase-schema.sql`.
3. Open Project Settings → API. Copy the Project URL and `anon` / publishable key.
4. In `app.js`, replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_KEY`.
5. In Authentication → URL Configuration, add your GitHub Pages URL to Site URL and Redirect URLs.
6. In Database → Replication / Publications, ensure `chess_rooms` is enabled for `supabase_realtime` (the SQL attempts to add it).
7. Commit and push the updated files.

Only the public anon/publishable key belongs in browser code. NEVER put a Supabase service-role key, database password or private secret in `app.js` or GitHub.

## Current functionality
- Responsive premium navy/gold layout
- Legal local chess moves via chess.js; move history, undo, flip, PGN copy
- Stockfish worker loader (CDN path is a prototype; browser/CDN compatibility may vary)
- Supabase email/password sign-up and login once configured
- Basic 2-player room creation/joining and Realtime FEN/PGN synchronization once configured
- Learn, review and club pages

## Important limitations before inviting students
This is a working starter, not a production chess.com replacement. Before real student use, ask a trusted adult/college club advisor to own the Supabase project and review security. The sample room RLS policies are intentionally basic; they should be tightened so only the two room participants can read/update their own room, with server-side validation of moves and turn ownership. Email confirmation and password reset should be configured. Do not ask students to reuse personal passwords.

The current room sync sends board positions; it is not yet a full matchmaking/rating system. No ELO, tournament brackets, chat, puzzle database, anti-cheat, complete move-by-move accuracy report, or admin moderation is implemented yet.

## Stockfish
The app tries a CDN worker URL. A production version should vendor a tested Stockfish web build (including WASM assets) locally, pinned to a release and with its licence notice. Stockfish is GPL-licensed; comply with the exact distribution's licence when bundling it.
