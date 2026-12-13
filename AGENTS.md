# Project conventions

- Preserve `apps/mobile`, `apps/web`, `packages/contracts`, `supabase`, and `docs`.
- Keep amount selection, payment confirmation, refunds, and receipt issuance server-side.
- Never expose service-role, Razorpay, webhook, signing, or scheduled-job secrets.
- Keep `packages/contracts/openapi.yaml` current whenever an endpoint changes.
- Add a forward-only migration for every schema change.
- Test permission boundaries and payment transitions whenever they change.
- Avoid unrelated refactors and dependencies that do not serve the MVP.
- Clearly distinguish demo behavior from real integrations and document external setup honestly.

