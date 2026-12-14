# Architecture
Flutter and Next.js consume the same versioned Route Handler API. Neon Postgres is authoritative and is accessed only by server-side Next.js Route Handlers through `DATABASE_URL`. Public routes use hashed high-entropy contribution credentials; they never query donor tables directly.

Neon Managed Auth identifies staff. The Next.js Auth proxy keeps session cookies same-origin, while `admin_memberships` remains the authorization boundary: authentication alone never grants administrator access. Object Storage credentials are server-only and must be used through presigned upload or download URLs when receipt storage is implemented. Razorpay callbacks only trigger verification. Shared production rate limiting must be configured with Upstash Redis or an equivalent service before launch.

