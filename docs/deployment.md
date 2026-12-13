# Deployment and launch gates
Deploy the web app over HTTPS. Configure backend secrets only in the host. Apply migrations, confirm provisional sponsorship amounts and all institution/policy/contact copy, create a private receipt bucket, connect shared rate limiting, and configure the reconciliation schedule.

Create the first Supabase Auth user manually, then use the SQL editor with a trusted operator to insert that user's UUID into `admin_memberships`. Never expose this operation publicly and never seed a password. Configure Razorpay test webhooks first; provider onboarding and live activation are manual launch gates.

