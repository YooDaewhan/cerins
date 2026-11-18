// Download one attachment of a contact inquiry (admins only).
import { NextResponse } from "next/server";
import type { RowDataPacket } from "mysql2/promise";
import { getPool } from "@/src/lib/db";
import { requireAdmin } from "@/src/lib/auth";
import { readStoredFile } from "@/src/lib/requestStorage";

export const runtime = "nodejs";

interface Ctx {
  params: Promise<{ id: string; idx: string }>;
}

export async function GET(_req: Request, ctx: Ctx) {
  const admin = await requireAdmin();
  if (!admin) return NextResponse.json({ error: "권한이 없습니다." }, { status: 403 });
  const { id, idx } = await ctx.params;
  const [rows] = await getPool().query<RowDataPacket[]>("SELECT attachments FROM inquiries WHERE id = ?", [Number(id)]);
  const raw = rows[0]?.attachments;
  const list = (typeof raw === "string" ? JSON.parse(raw) : raw) as { name: string; path: string; mime: string }[] | null;
  const file = list?.[Number(idx)];
  if (!file) return NextResponse.json({ error: "파일을 찾을 수 없습니다." }, { status: 404 });
  const buf = await readStoredFile(file.path);
  if (!buf) return NextResponse.json({ error: "파일을 찾을 수 없습니다." }, { status: 404 });
  return new NextResponse(new Uint8Array(buf), {
    headers: {
      "Content-Type": file.mime || "application/octet-stream",
      "Content-Disposition": `attachment; filename*=UTF-8''${encodeURIComponent(file.name)}`,
    },
  });
}
