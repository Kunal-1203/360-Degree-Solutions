# Cleaning Services Platform

A full-stack cleaning services booking platform built with React, TypeScript, and Supabase.

## Features

- **Customer Dashboard**: Browse services, book cleanings, and view booking history
- **Provider Dashboard**: Manage assigned bookings and track revenue
- **Admin Dashboard**: Manage services and view platform statistics

## Prerequisites

- Node.js (v18 or higher)
- npm or yarn
- Supabase account (free tier works)

## Setup Instructions

### 1. Install Dependencies

```bash
npm install
```

### 2. Configure Supabase

1. Create a new project at [Supabase](https://app.supabase.com)
2. Go to Project Settings > API
3. Copy your Project URL and anon/public key
4. Create a `.env` file in the project root:

```env
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

### 3. Run Database Migrations

1. Install Supabase CLI (optional, or use Supabase Dashboard):
   ```bash
   npm install -g supabase
   ```

2. Link your project:
   ```bash
   supabase link --project-ref your-project-ref
   ```

3. Run migrations:
   ```bash
   supabase db push
   ```

   Or manually run the SQL files from `supabase/migrations/` in your Supabase SQL Editor.

### 4. Start Development Server

```bash
npm run dev
```

The app will be available at `http://localhost:5173` (or the port shown in terminal).

## Project Structure

```
project/
├── src/
│   ├── components/       # React components
│   ├── contexts/         # React contexts (Auth)
│   ├── lib/             # Supabase client
│   └── main.tsx         # Entry point
├── supabase/
│   └── migrations/      # Database migrations
└── package.json
```

## User Types

- **Customer**: Can browse and book services
- **Provider**: Can view and manage assigned bookings
- **Admin**: Can manage services and view all bookings

## Admin Signup

Admin accounts have a separate signup page for security:

- **Admin Signup URL**: `http://localhost:5173/admin-signup`
- **Admin Access Code**: `ADMIN2024` (default - change this in `AdminSignup.tsx`)

**Note**: Regular users (customers/providers) cannot sign up as admins through the normal signup form. Only the dedicated admin signup page allows admin account creation.

## Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run preview` - Preview production build
- `npm run lint` - Run ESLint

## Database Schema

- `profiles` - User accounts
- `services` - Available cleaning services
- `provider_services` - Provider-specific offerings
- `bookings` - Service bookings

All tables have Row Level Security (RLS) enabled for data protection.





