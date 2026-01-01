# Database Setup for Payment Features

## Required Database Migration

Before running the application, you need to add payment-related columns to your Supabase database.

### Option 1: Run SQL Migration Manually

1. Go to your Supabase project dashboard
2. Navigate to SQL Editor
3. Run the following SQL commands:

```sql
-- Add payment-related columns to bookings table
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
```

### Option 2: Use Supabase CLI

If you have the Supabase CLI installed:

```bash
# Apply the migration
supabase db push
```

## What This Migration Does

- `payment_method`: Stores the payment method (card, upi, scanner, cod)
- `payment_status`: Tracks payment status (pending, paid, collected, verified, refunded)
- `payment_details`: JSON field for payment-specific information
- `cod_collected_at`: Timestamp when COD was collected
- `cod_collected_by`: ID of provider who collected COD

## Troubleshooting

If you still get errors during booking:

1. Check browser console for specific error messages
2. Verify the migration was applied successfully
3. Ensure Supabase connection is working
4. Check that all required fields are being provided

## Testing

After migration, test the booking flow:
1. Select a service
2. Fill booking details
3. Choose payment method
4. Complete booking
5. Verify booking appears in dashboard
