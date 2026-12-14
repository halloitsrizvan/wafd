# Deployment and launch gates
Deploy the web app over HTTPS. Configure backend secrets only in the host. Apply migrations, confirm provisional sponsorship amounts and all institution/policy/contact copy, create a private receipt bucket, connect shared rate limiting, and configure the reconciliation schedule.

Create the first Neon Managed Auth user through the configured sign-in flow, then use the SQL editor with a trusted operator to insert that user's Neon Auth ID into `admin_memberships`. Never expose this operation publicly and never seed a password. Configure a custom SMTP provider before production Auth use. Rotate the database and Object Storage credentials if they have appeared in chat, logs, screenshots, or source control. Configure Razorpay test webhooks first; provider onboarding and live activation are manual launch gates.

