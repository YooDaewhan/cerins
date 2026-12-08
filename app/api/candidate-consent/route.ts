import { NextResponse } from "next/server";
import crypto from "node:crypto";
import { getPool } from "@/src/lib/db";
import { CONSENT_LOCALES, CONSENT_NOTICE_VERSION } from "@/src/lib/candidateConsent";

export const runtime = "nodejs";

// 0135: ghi nhận sự đồng ý của ứng viên trước khi gửi CV (NĐ 356/2025 Đ6: phải kiểm chứng được thời điểm + nội dung đồng ý).
// Không lưu IP hay thông tin cá nhân nào khác – chỉ mã đồng ý, lựa chọn, kênh, phiên bản thông báo, thời điểm.

const RATE_WINDOW_MS = 10 * 60 * 1000;
const RATE_MAX = 10;
const hits = new Map<string, number[]>();
function rateLimited(ip: string): boolean {
  const now = Date.now();
  const arr = (hits.get(ip) ?? []).filter((t) => now - t < RATE_WINDOW_MS);
  arr.push(now);
  hits.set(ip, arr);
  return arr.length > RATE_MAX;
}

const CHANNELS = ["email", "zalo", "whatsapp"];
const ALPHABET = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"; // bỏ I, O, 0, 1 cho dễ đọc

function newCode(): string {
  const bytes = crypto.randomBytes(6);
  let s = "";
  for (const b of bytes) s += ALPHABET[b % ALPHABET.length];
  return `CV-${s}`;
}

export async function POST(req: Request) {
  const ip = (req.headers.get("x-forwarded-for") ?? "").split(",")[0].trim() || "local";
  if (rateLimited(ip)) return NextResponse.json({ error: "rate" }, { status: 429 });

  let body: { locale?: unknown; channel?: unknown; review?: unknown; keep?: unknown; transfer?: unknown };
  try {
    body = await req.json();
  } catch {
    return NextResponse.json({ error: "bad body" }, { status: 400 });
  }
  const locale = typeof body.locale === "string" && (CONSENT_LOCALES as readonly string[]).includes(body.locale) ? body.locale : null;
  const channel = typeof body.channel === "string" && CHANNELS.includes(body.channel) ? body.channel : null;
  if (!locale || !channel || body.review !== true) {
    return NextResponse.json({ error: "invalid" }, { status: 400 });
  }

  const pool = getPool();
  for (let attempt = 0; attempt < 3; attempt++) {
    const code = newCode();
    try {
      await pool.execute(
        `INSERT INTO candidate_consents (code, locale, channel, agree_review, agree_keep, agree_transfer, notice_version)
         VALUES (?, ?, ?, 1, ?, ?, ?)`,
        [code, locale, channel, body.keep === true ? 1 : 0, body.transfer === true ? 1 : 0, CONSENT_NOTICE_VERSION],
      );
      return NextResponse.json({ code });
    } catch (e) {
      if ((e as { code?: string }).code === "ER_DUP_ENTRY") continue;
      console.error("candidate-consent insert failed", e);
      return NextResponse.json({ error: "db" }, { status: 500 });
    }
  }
  return NextResponse.json({ error: "db" }, { status: 500 });
}
