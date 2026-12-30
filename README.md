# EventNest Studio

A polished event invitation builder built with Next.js, React, TypeScript and Supabase.

## Features
- Responsive landing page and event studio
- 12 event templates across weddings, birthdays, engagements, baby showers, housewarmings, graduation, corporate and parties
- Live invitation preview and editable event details
- Local draft saving
- Supabase email/password authentication
- Owner-only event records with public read access only for published events
- Shareable public event pages
- SQL schema with row-level security policies

## Run locally
1. Install Node.js 20+.
2. Run `npm install`.
3. Copy `.env.example` to `.env.local` and fill in your Supabase project URL and anon key.
4. Run the SQL in `supabase/schema.sql` in the Supabase SQL editor.
5. Run `npm run dev` and open http://localhost:3000.

## Deployment
Import this repository into Vercel and configure the three environment variables from `.env.example`. Run the SQL schema before enabling production publishing.

## Important implementation notes
- Never put a Supabase service-role key in browser environment variables.
- Supabase RLS protects owner data. Public visitors can select only published events.
- Local preview mode stores draft and published data in the current browser only; it is not a production publishing backend.
- Hosted image/video uploads, RSVP persistence, email notifications, billing, and production monitoring are planned follow-on modules and require service configuration.
