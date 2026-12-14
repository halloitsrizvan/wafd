import "server-only";

import { neon } from "@neondatabase/serverless";

export function getDatabase() {
  const databaseUrl = process.env.DATABASE_URL;
  if (!databaseUrl) {
    throw new Error("DATABASE_URL is not configured");
  }

  return neon(databaseUrl);
}

export async function checkDatabaseConnection() {
  const sql = getDatabase();
  const [result] = await sql`select current_database() as database, now() as checked_at`;
  return result as { database: string; checked_at: string };
}
