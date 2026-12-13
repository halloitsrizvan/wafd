# Payment flow
1. Server validates the option and amount, then creates an idempotent contribution.
2. Server creates or reuses a matching unresolved Razorpay order.
3. Checkout returns identifiers and a signature; the client sends them to `/payments/verify`.
4. Server validates the HMAC, fetches provider state, and confirms order, INR amount, and captured status.
5. Signed webhooks are stored uniquely and processed idempotently. Captured is monotonic; later failure events cannot downgrade it.
6. One transaction confirms the contribution and inserts its unique receipt. Refund events update refunded totals without deleting payment history.
7. The protected reconciliation endpoint rechecks unresolved attempts. Configure it in the deployment scheduler; no schedule is active by default.

