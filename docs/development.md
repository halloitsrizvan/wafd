# Development
Web demo: copy `.env.example` to `apps/web/.env.local`, keep `NEXT_PUBLIC_APP_MODE=demo`, then run `npm.cmd install` and `npm.cmd run dev` in `apps/web`. Set the pooled Neon `DATABASE_URL`, branch `NEON_AUTH_BASE_URL`, `NEON_AUTH_JWKS_URL`, and a random 32+ character `NEON_AUTH_COOKIE_SECRET`. Never prefix database, Auth cookie, or Object Storage credentials with `NEXT_PUBLIC_`.

Mobile demo: install stable Flutter, run `flutter pub get`, then `flutter run --dart-define=DEMO_MODE=true`. Android emulators reach the host at `10.0.2.2`; a physical device needs an HTTPS-reachable backend or an explicitly permitted local development address.

Real test mode requires a Neon branch with Managed Auth enabled, applied migrations/seed, Razorpay test keys, and a webhook pointed at `/api/v1/webhooks/razorpay`. Run mobile with `--dart-define=DEMO_MODE=false --dart-define=API_BASE_URL=https://.../api/v1`. Real-device UPI handoff and return must be verified on Android hardware; mocks cannot prove it.

Malayalam ARB resources are the next localization step.

