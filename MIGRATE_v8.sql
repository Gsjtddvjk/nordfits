-- NORD FITS — Migration v8: video + product details
-- Run this in Supabase SQL Editor

-- 1. Add video column
DO $$ BEGIN ALTER TABLE products ADD COLUMN video TEXT; EXCEPTION WHEN duplicate_column THEN null; END $$;

-- 2. Add advanced product fields
DO $$ BEGIN ALTER TABLE products ADD COLUMN material TEXT; EXCEPTION WHEN duplicate_column THEN null; END $$;
DO $$ BEGIN ALTER TABLE products ADD COLUMN care TEXT; EXCEPTION WHEN duplicate_column THEN null; END $$;
DO $$ BEGIN ALTER TABLE products ADD COLUMN origin TEXT; EXCEPTION WHEN duplicate_column THEN null; END $$;
DO $$ BEGIN ALTER TABLE products ADD COLUMN style_code TEXT; EXCEPTION WHEN duplicate_column THEN null; END $$;
DO $$ BEGIN ALTER TABLE products ADD COLUMN subcategory TEXT; EXCEPTION WHEN duplicate_column THEN null; END $$;

-- 3. Fix category CHECK constraint (allow single category: clothes)
DO $$ BEGIN
  ALTER TABLE products DROP CONSTRAINT IF EXISTS products_category_check;
  ALTER TABLE products ADD CONSTRAINT products_category_check CHECK (category IN ('clothes'));
EXCEPTION WHEN OTHERS THEN null; END $$;
