-- Run this in the Supabase SQL Editor

-- Messages table
CREATE TABLE IF NOT EXISTS public.messages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  slug TEXT UNIQUE NOT NULL,
  sender_name TEXT NOT NULL,
  recipient_name TEXT NOT NULL,
  custom_note TEXT,
  photo_url TEXT,
  season TEXT NOT NULL CHECK (season IN ('christmas', 'newyear')),
  view_count INTEGER DEFAULT 0,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_messages_slug ON public.messages(slug);
CREATE INDEX IF NOT EXISTS idx_messages_created ON public.messages(created_at DESC);

-- Message views (each open generates a new AI message)
CREATE TABLE IF NOT EXISTS public.message_views (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  message_id UUID REFERENCES public.messages(id) ON DELETE CASCADE,
  generated_title TEXT,
  generated_body TEXT,
  generated_closing TEXT,
  viewer_fingerprint TEXT,
  viewed_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_views_message ON public.message_views(message_id);

-- Storage bucket for photos (run in dashboard or via API)
-- Create a public bucket named "message-photos"
-- Policies: allow public read, authenticated or service role upload

-- Enable RLS (optional but recommended)
ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.message_views ENABLE ROW LEVEL SECURITY;

-- Public can insert messages (anon)
CREATE POLICY "Allow public insert messages"
  ON public.messages FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

-- Public can read active messages by slug (via service role we bypass, but for safety)
CREATE POLICY "Allow public select messages"
  ON public.messages FOR SELECT
  TO anon, authenticated
  USING (is_active = true);

-- Service role will handle views & updates
CREATE POLICY "Allow public insert views"
  ON public.message_views FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

-- Admin user: create in Supabase Auth with email ss.ashraf2002@gmail.com
-- and set a strong password. No extra table needed.
