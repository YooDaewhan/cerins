// 0186a: ngành của bài tin (Tin Tức + Kiến Thức) lưu ở bảng riêng post_industries (board_code, slug) –
// tài khoản CSDL của web không có quyền ALTER bảng posts. Bảng chưa có → coi như chưa gắn ngành (không lỗi trang).
import type { RowDataPacket } from "mysql2/promise";
import { getPool } from "@/src/lib/db";
import { isKnowledgeIndustry } from "@/src/lib/knowledge";

export async function getIndustryMap(boardCode: string): Promise<Map<string, string>> {
  try {
    const [rows] = await getPool().query<RowDataPacket[]>(
      "SELECT slug, industry FROM post_industries WHERE board_code = ?",
      [boardCode],
    );
    return new Map(rows.map((r) => [String(r.slug), String(r.industry)]));
  } catch (e) {
    console.error("post_industries missing? run db/migrations/2026-12-19-tin-tuc-nganh.sql", e);
    return new Map();
  }
}

export async function setIndustry(boardCode: string, slug: string, industry: string | null): Promise<void> {
  try {
    if (isKnowledgeIndustry(industry)) {
      await getPool().execute(
        "INSERT INTO post_industries (board_code, slug, industry) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE industry = VALUES(industry)",
        [boardCode, slug, industry],
      );
    } else {
      await getPool().execute("DELETE FROM post_industries WHERE board_code = ? AND slug = ?", [boardCode, slug]);
    }
  } catch (e) {
    console.error("post_industries missing? run db/migrations/2026-12-19-tin-tuc-nganh.sql", e);
  }
}
