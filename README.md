# Darul Irfan contribution MVP
A Flutter/Next.js/Supabase/Razorpay monorepo for one-time contributions to Darul Irfan Islamic Academy, Pandikkad.

## Structure
`apps/mobile` is the Android-first Flutter client; `apps/web` contains public pages, admin UI, and Route Handlers; `packages/contracts` is the OpenAPI contract; `supabase` contains schema/RLS; `docs` contains operational details.

## Quick start
Requires Node 20.9+ and, for mobile, stable Flutter/Dart. Copy `.env.example` to `apps/web/.env.local`.

```powershell
cd apps/web
npm.cmd install
npm.cmd run dev
```

Open `http://localhost:3000`. Demo mode is persistently labelled, uses fictitious process-local data, and never invokes Razorpay. It is exploration-only; restarting the server clears records. Production builds disable demo confirmation.

```powershell
cd apps/mobile
flutter pub get
flutter run --dart-define=DEMO_MODE=true
```

Run web checks with `npm.cmd run lint`, `npm.cmd run typecheck`, `npm.cmd test`, and `npm.cmd run build`. Run mobile checks with `dart format --set-exit-if-changed .`, `flutter analyze`, and `flutter test`.

## Real test-mode setup
Create Supabase and Razorpay test projects, apply `supabase/migrations` then `supabase/seed.sql`, and set every real-mode variable in `.env.example`. Public identifiers may use `NEXT_PUBLIC_`; service role, Razorpay secret, webhook secret, receipt signing key, and cron secret must remain backend-only. See [development](docs/development.md), [payment flow](docs/payment-flow.md), and [deployment](docs/deployment.md).

The first administrator is created manually in Supabase Auth and added to `admin_memberships` via trusted SQL; there is no public registration. Emulator backend URLs use `10.0.2.2`; physical devices and webhooks require HTTPS-reachable URLs.

## Current limitations
The demo UI and security/schema foundation work without credentials. Real Supabase persistence, Razorpay order fetch/capture verification, PDF generation/storage, protected admin CRUD/export wiring, shared rate limiting, and Playwright coverage require completing deployment adapters and credentials. This repository is not production-ready. Provisional sponsorship amounts and all policy/contact copy require college confirmation.

