# Architecture
Flutter and Next.js consume the same versioned Route Handler API. PostgreSQL is authoritative. Public routes use hashed high-entropy contribution credentials; they never query donor tables directly. Supabase Auth identifies staff, while `admin_memberships` authorizes them. Razorpay callbacks only trigger verification. Shared production rate limiting must be configured with Upstash Redis or an equivalent service before launch.

