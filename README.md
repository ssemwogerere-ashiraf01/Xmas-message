# Surprise Message – Christmas & New Year

A complete festive surprise-message platform.

Users can create and share personalized Christmas (or Happy New Year after Dec 25) messages **without signing in**.  
Each time a link is opened a **new AI-generated message** is produced silently via Google Gemini.  
Background music, photo attachment, download-as-image, and WhatsApp/Messenger sharing are included.

Admin area is protected and only accessible by `ss.ashraf2002@gmail.com`.

## Features

- **Public create flow** – name + optional note + optional recipient photo
- **Interactive “door + bell” open animation** (matches the original experience)
- **Silent Gemini generation** on every view → different message each open
- **Season switch**: Christmas until Dec 25, then New Year automatically
- **Live countdown** to Christmas / New Year
- **Background festive music** (extracted from your screen recording)
- **Download message card as PNG**
- **Share via native share / WhatsApp**
- **Admin dashboard** – total messages, views, recent list
- **Supabase** for DB, Auth (admin only), and photo storage

## Tech Stack

- Next.js 15 (App Router) + TypeScript + Tailwind CSS
- Supabase (Postgres, Auth, Storage)
- Google Gemini 1.5 Flash (server-side only)
- Framer Motion, html2canvas, Lucide icons

## Setup

### 1. Clone & install

```bash
git clone <your-repo>
cd surprise-msg
npm install
```

### 2. Supabase

1. Create a new project at https://supabase.com
2. Go to **SQL Editor** → paste and run `supabase-schema.sql`
3. Create a **Storage bucket** named `message-photos` (Public)
4. Under **Authentication → Users** create a user with email  
   `ss.ashraf2002@gmail.com` and a strong password
5. Copy Project URL, anon key, and service-role key

### 3. Gemini

1. Get an API key at https://aistudio.google.com/app/apikey
2. Keep it server-side only

### 4. Environment

```bash
cp .env.example .env.local
```

Fill in:

```
NEXT_PUBLIC_SUPABASE_URL=...
NEXT_PUBLIC_SUPABASE_ANON_KEY=...
SUPABASE_SERVICE_ROLE_KEY=...
GEMINI_API_KEY=...
NEXT_PUBLIC_APP_URL=http://localhost:3000
ADMIN_EMAIL=ss.ashraf2002@gmail.com
```

Also add to the client-visible env if needed:

```
NEXT_PUBLIC_ADMIN_EMAIL=ss.ashraf2002@gmail.com
```

### 5. Run

```bash
npm run dev
```

Open http://localhost:3000

Admin: http://localhost:3000/admin/login

## Deployment (Vercel recommended)

1. Push to GitHub
2. Import in Vercel
3. Add the same environment variables
4. Deploy

## Project Structure

```
src/
  app/
    page.tsx              # Landing
    create/page.tsx       # Create form
    m/[slug]/page.tsx     # Message viewer (door + content)
    admin/login           # Admin login
    admin/dashboard       # Stats
    api/messages          # Create + view APIs
    api/admin/stats       # Protected stats
  components/
  lib/
    gemini.ts             # Silent AI generation
    supabase/             # Clients
    utils.ts              # Season helpers
  types/
public/audio/christmas-bg.mp3
```

## Notes

- Messages are generated **on every open** – users never see the same text twice for the same link.
- After 25 December the system automatically switches to New Year templates.
- Photo uploads go to Supabase Storage; make the bucket public for display.
- The background track is the audio extracted from the provided screen recording.

Enjoy spreading festive joy! 🎄✨
