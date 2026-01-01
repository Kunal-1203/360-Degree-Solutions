-- Copy this entire SQL script
-- Go to your Supabase dashboard -> SQL Editor -> paste and run

-- Add payment columns to bookings table
ALTER TABLE bookings 
ADD COLUMN payment_method TEXT,
ADD COLUMN payment_status TEXT DEFAULT 'pending',
ADD COLUMN payment_details JSONB,
ADD COLUMN cod_collected_at TIMESTAMPTZ,
ADD COLUMN cod_collected_by TEXT;

-- Create indexes for better performance
CREATE INDEX idx_bookings_payment_status ON bookings(payment_status);
CREATE INDEX idx_bookings_payment_method ON bookings(payment_method);
CREATE INDEX idx_bookings_cod_collected_by ON bookings(cod_collected_by);
