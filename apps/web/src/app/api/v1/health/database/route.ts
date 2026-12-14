import { NextResponse } from "next/server";

import { checkDatabaseConnection } from "@/lib/server/db";

export async function GET() {
  try {
    const result = await checkDatabaseConnection();
    return NextResponse.json({
      status: "ok",
      database: result.database,
      checkedAt: result.checked_at,
    });
  } catch {
    return NextResponse.json(
      { status: "unavailable", error: "Database connection failed" },
      { status: 503 },
    );
  }
}
