# UI_Vault_chickoo

A responsive UI component gallery built with Next.js, React, TypeScript and custom CSS.

## Run locally
```bash
npm install
npm run dev
```
Open http://localhost:3000.

## Included starter features
- Responsive public component gallery
- Search by title, description, category and tags
- Category filters
- Component preview/source modal
- Copy source code and download source files
- Admin studio placeholder at `/admin`

## Important implementation status
The public gallery currently uses six demo components defined in `app/page.tsx`. The admin route is a visual placeholder only: authentication, persistent uploads, publishing and storage are not yet connected. Do not enter real credentials into the placeholder form.

## Production backend plan
Connect Supabase Auth, Postgres and Storage. Enforce admin roles and write permissions server-side; allow public reads only for published components. Store each component's complete source as text and its thumbnail in object storage. There is no 3,000-line limit in the design. Never expose a service-role key in client-side code.

## Flutter component
`components/flutter/glossy_card.dart` contains the reusable glossy glass card painter, theme definitions, squircle shape helper, inherited theme scope and theme tween. The public gallery includes the full Dart source in its preview/copy/download modal.
