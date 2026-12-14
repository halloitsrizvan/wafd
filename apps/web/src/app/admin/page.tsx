import { redirect } from "next/navigation";

import { auth } from "@/lib/auth/server";
import { getDatabase } from "@/lib/server/db";

export const dynamic = "force-dynamic";

type Summary = {
  captured_paise: string;
  pending_paise: string;
  refunded_paise: string;
  captured_count: string;
};

type ContributionRow = {
  id: string;
  donor_name: string;
  option_name: string;
  amount_paise: string;
  status: string;
};

function currency(paise: string) {
  return new Intl.NumberFormat("en-IN", {
    style: "currency",
    currency: "INR",
    maximumFractionDigits: 0,
  }).format(Number(paise) / 100);
}

export default async function AdminPage() {
  const { data: session } = await auth.getSession();
  if (!session?.user) redirect("/auth/sign-in");

  const sql = getDatabase();
  const memberships = await sql`
    select role
    from public.admin_memberships
    where user_id = ${session.user.id}
    limit 1
  `;

  if (memberships.length === 0) {
    return (
      <section>
        <div className="eyebrow">Administration</div>
        <h1>Access unavailable</h1>
        <p className="muted">Your account is signed in but is not an administrator.</p>
      </section>
    );
  }

  const [summary] = await sql`
    select
      coalesce(sum(amount_paise) filter (where status = 'captured'), 0)::text as captured_paise,
      coalesce(sum(amount_paise) filter (where status in ('created', 'pending')), 0)::text as pending_paise,
      coalesce(sum(refunded_amount_paise), 0)::text as refunded_paise,
      count(*) filter (where status = 'captured')::text as captured_count
    from public.contributions
  ` as unknown as Summary[];

  const rows = await sql`
    select
      c.id,
      c.donor_name,
      o.name as option_name,
      c.amount_paise::text,
      c.status::text
    from public.contributions c
    join public.contribution_options o on o.id = c.option_id
    order by c.created_at desc
    limit 50
  ` as unknown as ContributionRow[];

  return (
    <section>
      <div className="eyebrow">Protected administration</div>
      <h1>Contribution overview</h1>
      <div className="admin-grid">
        <div className="card"><span className="muted">Captured</span><h2>{currency(summary.captured_paise)}</h2></div>
        <div className="card"><span className="muted">Pending</span><h2>{currency(summary.pending_paise)}</h2></div>
        <div className="card"><span className="muted">Refunded</span><h2>{currency(summary.refunded_paise)}</h2></div>
        <div className="card"><span className="muted">Confirmed</span><h2>{summary.captured_count}</h2></div>
      </div>
      <div className="card" style={{ marginTop: 20, overflowX: "auto" }}>
        <h2>Contributions</h2>
        <table>
          <thead><tr><th>Donor</th><th>Fund</th><th>Amount</th><th>Status</th></tr></thead>
          <tbody>
            {rows.map((row) => (
              <tr key={row.id}>
                <td>{row.donor_name}</td>
                <td>{row.option_name}</td>
                <td>{currency(row.amount_paise)}</td>
                <td>{row.status}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </section>
  );
}
