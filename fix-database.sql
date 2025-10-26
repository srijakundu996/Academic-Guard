-- ✅ Fix existing database - add missing columns to documents table
-- This adds the missing columns without trying to recreate existing tables

-- Add analysis_data column to documents table (if it doesn't exist)
ALTER TABLE public.documents 
ADD COLUMN IF NOT EXISTS analysis_data JSONB;

-- Add preview_url column (if it doesn't exist)
ALTER TABLE public.documents 
ADD COLUMN IF NOT EXISTS preview_url TEXT;

-- Add java_preview column (if it doesn't exist)
ALTER TABLE public.documents 
ADD COLUMN IF NOT EXISTS java_preview TEXT;

-- Update the status column to have better default values
ALTER TABLE public.documents 
ALTER COLUMN status SET DEFAULT 'pending';

-- Add some helpful comments
COMMENT ON COLUMN public.documents.analysis_data IS 'Stores analysis results as JSON when analyses table is not available';
COMMENT ON COLUMN public.documents.preview_url IS 'URL for document preview';
COMMENT ON COLUMN public.documents.java_preview IS 'Java source code preview for .java files';

-- Check if analyses table exists, if not create it
CREATE TABLE IF NOT EXISTS public.analyses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  document_id UUID REFERENCES public.documents(id) ON DELETE CASCADE NOT NULL,
  plagiarism_score NUMERIC(5,2),
  originality_score NUMERIC(5,2),
  innovation_score NUMERIC(5,2),
  feasibility_score NUMERIC(5,2),
  uniqueness_score NUMERIC(5,2),
  depth_score NUMERIC(5,2),
  applicability_score NUMERIC(5,2),
  research_domain TEXT,
  keywords TEXT[],
  summary TEXT,
  recommendations JSONB,
  similar_papers JSONB,
  detailed_report JSONB,
  analyzed_at TIMESTAMPTZ DEFAULT now()
);

-- Enable RLS on analyses table if not already enabled
ALTER TABLE public.analyses ENABLE ROW LEVEL SECURITY;

-- Create RLS policies for analyses table if they don't exist
DO $$
BEGIN
    -- Check if policy exists before creating
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies 
        WHERE tablename = 'analyses' 
        AND policyname = 'Users can view own analyses'
    ) THEN
        CREATE POLICY "Users can view own analyses"
          ON public.analyses FOR SELECT
          USING (
            EXISTS (
              SELECT 1 FROM public.documents
              WHERE documents.id = analyses.document_id
              AND documents.user_id = auth.uid()
            )
          );
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies 
        WHERE tablename = 'analyses' 
        AND policyname = 'System can insert analyses'
    ) THEN
        CREATE POLICY "System can insert analyses"
          ON public.analyses FOR INSERT
          WITH CHECK (true);
    END IF;
END $$;
