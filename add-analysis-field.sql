-- ✅ Add analysis_data field to documents table
-- This allows storing analysis results directly in the document record
-- Run this in your Supabase SQL editor

-- Add analysis_data column to documents table
ALTER TABLE public.documents 
ADD COLUMN IF NOT EXISTS analysis_data JSONB;

-- Add preview_url and java_preview columns if they don't exist
ALTER TABLE public.documents 
ADD COLUMN IF NOT EXISTS preview_url TEXT;

ALTER TABLE public.documents 
ADD COLUMN IF NOT EXISTS java_preview TEXT;

-- Update the status column to have better default values
ALTER TABLE public.documents 
ALTER COLUMN status SET DEFAULT 'pending';

-- Add some helpful comments
COMMENT ON COLUMN public.documents.analysis_data IS 'Stores analysis results as JSON when analyses table is not available';
COMMENT ON COLUMN public.documents.preview_url IS 'URL for document preview';
COMMENT ON COLUMN public.documents.java_preview IS 'Java source code preview for .java files';
