-- ANIDUVIA Multi-Language Anime support
-- Run once in Supabase Dashboard > SQL Editor > New query.
ALTER TABLE public.episodes
ADD COLUMN IF NOT EXISTS language text NOT NULL DEFAULT 'Japanese';

-- Existing episode rows will use Japanese by default.
-- New uploads can set language to Japanese, English, Hindi, Bengali, Tamil,
-- Telugu, Korean, Chinese, French, Spanish, German, Arabic, or Russian.
