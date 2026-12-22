import { NextResponse } from "next/server";
import { getPool } from "@/src/lib/db";
import { getCurrentUser } from "@/src/lib/auth";
import { sendMail, type MailAttachment } from "@/src/lib/mail";
import { getStorageRoot, resolveStoredPath } from "@/src/lib/requestStorage";
import { mkdir, writeFile } from "node:fs/promises";
import path from "node:path";
import crypto from "node:crypto";

export const runtime = "nodejs";

// Contact popup attachments: up to 5 files, 10 MB each (PDF, Word, Excel, images).
const MAX_FILES = 5;
const MAX_FILE_BYTES = 10 * 1024 * 1024;
const ALLOWED_EXT = [".pdf", ".doc", ".docx", ".xls", ".xlsx", ".jpg", ".jpeg", ".png", ".webp", ".heic"];

// Simple anti-spam: max 5 submissions per IP per 10 minutes (memory, per server process).
const RATE_WINDOW_MS = 10 * 60 * 1000;
const RATE_MAX = 5;
const hits = new Map<string, number[]>();
function rateLimited(ip: string): boolean {
  const now = Date.now();
  const arr = (hits.get(ip) ?? []).filter((t) => now - t < RATE_WINDOW_MS);
  arr.push(now);
  hits.set(ip, arr);
  return arr.length > RATE_MAX;
}

interface StoredAttachment {
  name: string;
  path: string;
  size: number;
  mime: string;
}

interface InquiryBody {
  category?: string;
  name?: string;
  company?: string;
  email?: string;
  phone?: string;
  country?: string;
  department?: string;
  subject?: string;
  message?: string;
  /** honeypot – real visitors never fill this */
  website?: string;
  service?: string;
  market?: string;
}

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
// "추가 요청사항" 은 구 데이터 호환용으로만 남긴다(신규 접수는 "요청사항").
const CATEGORIES = ["요청사항", "불편 접수", "추가 요청사항", "기타"];

function clip(v: unknown, max: number): string | null {
  if (typeof v !== "string") return null;
  const t = v.trim();
  return t.length === 0 ? null : t.slice(0, max);
}

export async function POST(req: Request) {
  // JSON (old contact page form) or multipart/form-data (contact popup with attachments)
  let body: InquiryBody;
  let files: File[] = [];
  const ctype = req.headers.get("content-type") ?? "";
  try {
    if (ctype.includes("multipart/form-data")) {
      const fd = await req.formData();
      body = {};
      for (const k of ["category", "name", "company", "email", "phone", "country", "department", "subject", "message", "website", "service", "market"] as const) {
        const v = fd.get(k);
        if (typeof v === "string") body[k] = v;
      }
      files = fd.getAll("files").filter((f): f is File => typeof f !== "string" && f.size > 0);
    } else {
      body = (await req.json()) as InquiryBody;
    }
  } catch {
    return NextResponse.json({ error: "잘못된 요청 본문입니다." }, { status: 400 });
  }

  // Honeypot filled → pretend success, store nothing.
  if (typeof body.website === "string" && body.website.trim() !== "") {
    return NextResponse.json({ ok: true });
  }
  const ip = (req.headers.get("x-forwarded-for") ?? "").split(",")[0].trim() || "local";
  if (rateLimited(ip)) {
    return NextResponse.json({ error: "Too many requests. Please try again later." }, { status: 429 });
  }

  if (files.length > MAX_FILES) {
    return NextResponse.json({ error: `Max ${MAX_FILES} files.` }, { status: 400 });
  }
  for (const f of files) {
    const ext = path.extname(f.name).toLowerCase();
    if (!ALLOWED_EXT.includes(ext)) {
      return NextResponse.json({ error: `File type not allowed: ${f.name}` }, { status: 400 });
    }
    if (f.size > MAX_FILE_BYTES) {
      return NextResponse.json({ error: `File too large (max 10 MB): ${f.name}` }, { status: 400 });
    }
  }

  const name = clip(body.name, 190);
  // 0212: ô "name" nay là họ tên; khách đã đăng nhập thì ghi thêm ID tài khoản vào email báo
  const loginId = (await getCurrentUser().catch(() => null))?.login_id ?? null;
  const email = clip(body.email, 190);
  const service = clip(body.service, 120);
  const market = clip(body.market, 120);
  const subject =
    clip(body.subject, 255) ??
    clip([service, market].filter(Boolean).join(" · ") || "Website inquiry", 255);
  const message = clip(body.message, 5000);
  const company = clip(body.company, 190);
  const country = clip(body.country, 120) ?? market;
  const phone = clip(body.phone, 60);
  const department = clip(body.department, 190);
  const rawCategory = clip(body.category, 40);
  const category = rawCategory && CATEGORIES.includes(rawCategory) ? rawCategory : "기타";

  if (!name || !email || !phone || !subject || !message) {
    return NextResponse.json(
      { error: "이름, 이메일, 전화번호, 제목, 메시지는 필수입니다." },
      { status: 400 },
    );
  }
  if (!EMAIL_RE.test(email)) {
    return NextResponse.json({ error: "이메일 형식이 올바르지 않습니다." }, { status: 400 });
  }

  try {
    const pool = getPool();
    const [result] = await pool.execute(
      `INSERT INTO inquiries (category, name, company, email, phone, country, department, subject, message)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [category, name, company, email, phone, country, department, subject, message],
    );
    const insertId = (result as { insertId: number }).insertId;

    // Attachments → private storage, listed in inquiries.attachments (needs migration 2026-11-18-inquiry-attachments.sql)
    const stored: StoredAttachment[] = [];
    const mailFiles: MailAttachment[] = [];
    for (const f of files) {
      const ext = path.extname(f.name).toLowerCase();
      const rel = path.posix.join("inquiries", String(insertId), `${crypto.randomUUID()}${ext}`);
      const abs = resolveStoredPath(rel) ?? path.join(getStorageRoot(), rel);
      await mkdir(path.dirname(abs), { recursive: true });
      const buf = Buffer.from(await f.arrayBuffer());
      await writeFile(abs, buf);
      stored.push({ name: f.name.slice(0, 200), path: rel, size: buf.length, mime: f.type || "application/octet-stream" });
      mailFiles.push({ filename: f.name, content: buf, contentType: f.type || undefined });
    }
    if (stored.length > 0) {
      try {
        await pool.execute("UPDATE inquiries SET attachments = ? WHERE id = ?", [JSON.stringify(stored), insertId]);
      } catch (e) {
        console.error("inquiry attachments column missing? run db/migrations/2026-11-18-inquiry-attachments.sql", e);
      }
    }

    try {
      await sendMail({
        subject: `[문의:${category}] ${subject}`,
        replyTo: email,
        text: [
          `분류: ${category}`,
          `성명: ${name}`,
          `아이디: ${loginId ?? "-"}`,
          `회사: ${company ?? "-"}`,
          `직위: ${department ?? "-"}`,
          `이메일: ${email}`,
          `전화번호: ${phone ?? "-"}`,
          `국가: ${country ?? "-"}`,
          `서비스: ${service ?? "-"}`,
          `첨부: ${stored.length ? stored.map((a) => a.name).join(", ") : "-"}`,
          "",
          "메시지:",
          message,
        ].join("\n"),
        attachments: mailFiles.length ? mailFiles : undefined,
      });
    } catch (mailErr) {
      console.error("inquiry notification mail error", mailErr);
    }

    return NextResponse.json({ ok: true, id: insertId });
  } catch (err) {
    console.error("inquiry create error", err);
    return NextResponse.json({ error: "서버 오류가 발생했습니다." }, { status: 500 });
  }
}
