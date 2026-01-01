-- Add Aadhaar number column to profiles table
-- Copy and paste this in your Supabase SQL Editor

ALTER TABLE profiles 
ADD COLUMN aadhaar_number TEXT;

-- Create index for better performance
CREATE INDEX idx_profiles_aadhaar_number ON profiles(aadhaar_number);

-- Add constraint to ensure exactly 12 digits
ALTER TABLE profiles 
ADD CONSTRAINT check_aadhaar_length 
CHECK (LENGTH(aadhaar_number) = 12 AND aadhaar_number ~ '^[0-9]{12}$');

-- Make Aadhaar number unique
ALTER TABLE profiles 
ADD CONSTRAINT unique_aadhaar_number 
UNIQUE (aadhaar_number);
