# Surendra Sir Chemistry Web

Website for Surendra Sir's Chemistry tuition classes (ICSE & CBSE, Classes 9–12) in Jamshedpur.

**Live site:** [surendra-sir-chemistry-web.lovable.app](https://surendra-sir-chemistry-web.lovable.app/)

## Features

- **Course & Teacher Overview:** Hero, About, Courses, and SEO content sections covering ICSE & CBSE Class 9–12 batches.
- **Student Reviews (Supabase):** Public review list and submission form backed by PostgreSQL with Row Level Security (RLS) and length/range constraints.
- **Testimonials & Contact:** Curated student testimonials, contact details, and quick-action floating buttons.
- **Free Sample Notes:** Downloadable Chemistry PDF notes hosted via [GitHub Releases (`notes-v1`)](https://github.com/AyushGupta-08/surendra-sir-chemistry-web/releases/tag/notes-v1) to keep the Git repository lightweight.

## Tech Stack

- [React 18](https://react.dev/) + [TypeScript](https://www.typescriptlang.org/)
- [Vite](https://vitejs.dev/)
- [Tailwind CSS](https://tailwindcss.com/) + [shadcn/ui](https://ui.shadcn.com/)
- [Supabase](https://supabase.com/) (reviews storage and RLS)
- [GitHub Actions](https://github.com/features/actions) (CI lint and build checks)

## Local Development

**Prerequisites:** Node.js 20+ and npm.

```sh
git clone https://github.com/AyushGupta-08/surendra-sir-chemistry-web.git
cd surendra-sir-chemistry-web
npm ci
npm run dev
```

### Useful Scripts

| Command | Description |
| :--- | :--- |
| `npm run dev` | Start the local Vite development server |
| `npm run lint` | Run ESLint across the codebase |
| `npm run build` | Build the production bundle into `dist/` |
| `npm run preview` | Preview the production build locally |

## Database Migrations

SQL migrations for Supabase live under [`supabase/migrations/`](./supabase/migrations/):

- `20250702161840-037ecfaa-8d06-43bb-802f-a58f274e0fdc.sql` — creates `public.reviews` with RLS enabled and index on `created_at`.
- `20261224160500_tighten_reviews_constraints.sql` — adds trimmed length/range `CHECK` constraints (`NOT VALID` for safe rollout on existing data) and tightens the anonymous `INSERT` RLS policy.

Apply pending migrations using the Supabase CLI or SQL Editor for your connected project.

## Sample Notes Assets

Large PDF notes are stored in the [`notes-v1` GitHub Release](https://github.com/AyushGupta-08/surendra-sir-chemistry-web/releases/tag/notes-v1) rather than tracked in Git:

- `d_f_block_elements.pdf` — D & F Block Elements sample notes
- `organic_notes.pdf` — Organic Chemistry sample notes

## License

Licensed under the [MIT License](./LICENSE).
