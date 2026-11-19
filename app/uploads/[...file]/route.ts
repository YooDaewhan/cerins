import { readFile } from "node:fs/promises";
import path from "node:path";

// Ảnh/video tải lên qua admin được ghi vào public/uploads khi web đang chạy.
// `next start` chỉ phục vụ file có sẵn trong public/ lúc build, nên file mới tải lên
// trả về 404 cho đến lần build sau. Route này đọc thẳng từ đĩa để file hiện ngay.
export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const TYPES: Record<string, string> = {
  ".png": "image/png",
  ".jpg": "image/jpeg",
  ".jpeg": "image/jpeg",
  ".gif": "image/gif",
  ".webp": "image/webp",
  ".svg": "image/svg+xml",
  ".mp4": "video/mp4",
  ".webm": "video/webm",
  ".ogv": "video/ogg",
  ".pdf": "application/pdf",
};

export async function GET(_req: Request, { params }: { params: Promise<{ file: string[] }> }) {
  const { file } = await params;
  const name = file.join("/");
  const ext = path.extname(name).toLowerCase();
  const type = TYPES[ext];
  if (!type || name.includes("..") || name.includes("\\")) {
    return new Response("Not found", { status: 404 });
  }
  const root = path.join(process.cwd(), "public", "uploads");
  const full = path.join(root, name);
  if (!full.startsWith(root + path.sep)) return new Response("Not found", { status: 404 });
  try {
    const buf = await readFile(full);
    return new Response(new Uint8Array(buf), {
      headers: {
        "Content-Type": type,
        "Cache-Control": "public, max-age=31536000, immutable",
        ...(ext === ".svg" ? { "Content-Security-Policy": "default-src 'none'; style-src 'unsafe-inline'" } : {}),
      },
    });
  } catch {
    return new Response("Not found", { status: 404 });
  }
}
