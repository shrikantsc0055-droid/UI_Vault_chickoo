# UI_Vault_chickoo

A responsive public UI component gallery and private admin studio built with Next.js, React, TypeScript and Supabase.

## Features in the repository
- Public gallery with search, category filtering, preview, copy and source download
- Published components load from Supabase; demo cards remain as starter examples
- Admin email/password sign-in through Supabase Auth
- Admin-only create, edit, delete and publish/draft controls
- Thumbnail uploads to Supabase Storage
- Complete source code stored as text; no artificial 3,000-line limit
- Supabase Row Level Security policies protect private drafts and all write operations
- Flutter `GlossyCard` component source in `components/flutter/glossy_card.dart`

## 1. Create and configure Supabase
1. Create a project at https://supabase.com.
2. Open **SQL Editor**, paste all of `supabase/schema.sql`, and run it.
3. In **Project Settings → API**, copy the Project URL and the publishable key (or legacy anon key). Never use the service-role key in the browser.
4. In the repository deployment settings, add these environment variables:

```env
NEXT_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY
```

For local development, copy `.env.example` to `.env.local` and fill in those two values.

## 2. Create your admin login
1. In Supabase, open **Authentication → Users → Add user** and create your own email/password account.
2. Copy that user's UUID from the Users table.
3. In **SQL Editor**, run this statement after replacing the UUID:

```sql
insert into public.admin_users (user_id)
values ('PASTE-YOUR-AUTH-USER-UUID-HERE')
on conflict (user_id) do nothing;
```

Only user IDs listed in `public.admin_users` can manage components. Do not share the admin password or add public users to this table.

## 3. Deploy the website
1. Open https://vercel.com and import `shrikantsc0055-droid/UI_Vault_chickoo` from GitHub.
2. Keep the framework preset as **Next.js**.
3. Add the two Supabase environment variables above in Vercel project settings.
4. Deploy. Whenever the repository's `main` branch receives a commit, Vercel can build a new deployment automatically.

## 4. Use the admin studio
Open `/admin` on your deployed website. Sign in with the account created above. Add a title, category, language/framework, tags, description, full source file and optional thumbnail. Choose **Publish now** to show it publicly; leave it unchecked to save a private draft. Edit and delete existing records from the collection list.

The source editor stores the full text as a database text field. It has no 3,000-line cap. Thumbnail files are stored in the `component-thumbnails` bucket.

## Security notes
- The browser uses only the Supabase publishable/anon key. Row Level Security enforces the admin allowlist.
- Never put a Supabase service-role key in `NEXT_PUBLIC_*` variables or client code.
- The admin page is not usable until Supabase is configured and your user UUID is added to `admin_users`.
- Public visitors can read published components only; drafts and write actions are admin-only.

## Run locally
```bash
npm install
npm run dev
```
Open http://localhost:3000.
