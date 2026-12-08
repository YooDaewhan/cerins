import { NextResponse } from "next/server";
import { getPool } from "@/src/lib/db";
import { requireAdmin } from "@/src/lib/auth";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

// 0135: admin tra mã đồng ý của ứng viên (trang admin Tuyển Dụng).
export async function GET(req: Request) {
  if (!(await requireAdmin())) return NextResponse.json({ error: "unauthorized" }, { status: 401 });
  const q = (new URL(req.url).searchParams.get("q") ?? "").trim().toUpperCase().slice(0, 20);
  const pool = getPool();
  const [rows] = q
    ? await pool.execute(
        `SELECT code, locale, channel, agree_review, agree_keep, agree_transfer, notice_version, created_at
           FROM candidate_consents WHERE code LIKE ? ORDER BY id DESC LIMIT 200`,
        [`%${q}%`],
      )
    : await pool.query(
        `SELECT code, locale, channel, agree_review, agree_keep, agree_transfer, notice_version, created_at
           FROM candidate_consents ORDER BY id DESC LIMIT 200`,
      );
  return NextResponse.json({ rows });
}
