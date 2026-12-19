import type { RowDataPacket } from "mysql2/promise";
import { getPool } from "@/src/lib/db";
import { sanitizePostHtml } from "@/src/lib/sanitizeHtml";
import { isNewsMarket } from "@/src/lib/markets";
import { isKnowledgeKind } from "@/src/lib/knowledge";
import { getIndustryMap, setIndustry } from "@/src/lib/postIndustry";
import type { LocaleCode } from "@/src/lib/types";

export const SUPPORTED_POST_LOCALES: LocaleCode[] = [
  "ko",
  "en",
  "ja",
  "zh",
  "ru",
];

export interface AdminPostTranslation {
  id: number;
  locale: LocaleCode;
  title: string;
  summary: string;
  content: string;
  thumbnail: string | null;
  author: string | null;
  is_published: boolean;
  is_popup: boolean;
  popup_type: number;
  popup_start: string | null;
  popup_end: string | null;
  category: string;
  market: string | null;
  kind: string | null;
  industry: string | null;
  topics: string | null;
  cta: string | null;
  published_at: string;
}

export interface AdminPostGroup {
  slug: string;
  translations: Partial<Record<LocaleCode, AdminPostTranslation>>;
}

interface PostRow extends RowDataPacket {
  id: number;
  board_code: string;
  locale: LocaleCode;
  slug: string;
  title: string;
  summary: string;
  content: string;
  thumbnail: string | null;
  author: string | null;
  is_published: number;
  is_popup: number;
  popup_type: number;
  popup_start: string | null;
  popup_end: string | null;
  category?: string | null;
  market?: string | null;
  kind?: string | null;
  industry?: string | null;
  topics?: string | null;
  cta?: string | null;
  published_at: string;
}

function rowToTranslation(row: PostRow): AdminPostTranslation {
  return {
    id: row.id,
    locale: row.locale,
    title: row.title,
    summary: row.summary,
    content: row.content,
    thumbnail: row.thumbnail,
    author: row.author,
    is_published: row.is_published === 1,
    is_popup: row.is_popup === 1,
    popup_type: row.popup_type,
    popup_start: row.popup_start,
    popup_end: row.popup_end,
    category: row.category ?? "company",
    market: row.market ?? null,
    kind: row.kind ?? null,
    industry: row.industry ?? null,
    topics: row.topics ?? null,
    cta: row.cta ?? null,
    published_at: row.published_at,
  };
}

export async function listAdminPostGroups(
  boardCode: string,
): Promise<AdminPostGroup[]> {
  const [rows] = await getPool().query<PostRow[]>(
    "SELECT * FROM posts WHERE board_code = ? ORDER BY published_at DESC, id DESC",
    [boardCode],
  );

  const map = new Map<string, AdminPostGroup>();
  for (const row of rows) {
    let group = map.get(row.slug);
    if (!group) {
      group = { slug: row.slug, translations: {} };
      map.set(row.slug, group);
    }
    group.translations[row.locale] = rowToTranslation(row);
  }
  return Array.from(map.values());
}

export async function getAdminPostGroup(
  boardCode: string,
  slug: string,
): Promise<AdminPostGroup | null> {
  const [rows] = await getPool().query<PostRow[]>(
    "SELECT * FROM posts WHERE board_code = ? AND slug = ?",
    [boardCode, slug],
  );
  if (rows.length === 0) return null;
  const group: AdminPostGroup = { slug, translations: {} };
  const industry = (await getIndustryMap(boardCode)).get(slug) ?? null;
  for (const row of rows) {
    group.translations[row.locale] = { ...rowToTranslation(row), industry };
  }
  return group;
}

export interface PostTranslationInput {
  title: string;
  summary: string;
  content: string;
  thumbnail?: string | null;
  author?: string | null;
  is_published: boolean;
  // 뉴스 게시판만 사용. 미지정 시 팝업 아님(0)/타입 1. (FAQ 등 다른 게시판은 생략)
  is_popup?: boolean;
  popup_type?: number;
  // 팝업 노출기간. 빈 값/미지정 = 제한 없음.
  popup_start?: string | null;
  popup_end?: string | null;
  // 뉴스 분류 (뉴스 게시판만). 저장 시 같은 slug 의 모든 언어판에 동일하게 적용.
  category?: string;
  market?: string | null;
  kind?: string | null;
  industry?: string | null;
  topics?: string | null;
  // Thanh "CERINS đồng hành" (chữ thường, theo từng ngôn ngữ). undefined = không đổi
  cta?: string | null;
  published_at: string;
}

export const POST_CATEGORIES = ["company", "regulation", "knowledge", "other"] as const;
// Hỏi Đáp: lĩnh vực câu hỏi (nút chọn ở trang Hỏi Đáp)
export const FAQ_CATEGORIES = ["cr", "eac", "ce", "general"] as const;

export interface UpsertResult {
  slug: string;
  inserted: LocaleCode[];
  updated: LocaleCode[];
  deleted: LocaleCode[];
}

export async function nextNumericSlug(boardCode: string): Promise<string> {
  const [rows] = await getPool().query<RowDataPacket[]>(
    "SELECT COALESCE(MAX(CAST(slug AS UNSIGNED)), 0) + 1 AS next FROM posts WHERE board_code = ? AND slug REGEXP '^[0-9]+$'",
    [boardCode],
  );
  const next = (rows[0] as { next: number | string }).next;
  return String(next);
}

// Cột cta cần migration 2026-11-22-news-cta.sql; chưa chạy thì bỏ qua, không làm hỏng việc lưu bài
async function saveCta(
  conn: import("mysql2/promise").PoolConnection,
  id: number,
  cta: string | null | undefined,
) {
  if (cta === undefined) return;
  const v = (cta ?? "").trim().slice(0, 4000) || null;
  try {
    await conn.execute("UPDATE posts SET cta = ? WHERE id = ?", [v, id]);
  } catch (e) {
    console.error("posts.cta missing? run db/migrations/2026-11-22-news-cta.sql", e);
  }
}

export async function upsertPostGroup(
  boardCode: string,
  slug: string,
  translations: Partial<Record<LocaleCode, PostTranslationInput | null>>,
): Promise<UpsertResult> {
  const pool = getPool();
  const conn = await pool.getConnection();
  const inserted: LocaleCode[] = [];
  const updated: LocaleCode[] = [];
  const deleted: LocaleCode[] = [];
  try {
    await conn.beginTransaction();

    const [existingRows] = await conn.query<PostRow[]>(
      "SELECT * FROM posts WHERE board_code = ? AND slug = ?",
      [boardCode, slug],
    );
    const existingByLocale = new Map<LocaleCode, PostRow>();
    for (const row of existingRows) existingByLocale.set(row.locale, row);

    // Only touch locales the client explicitly submitted. A value upserts that
    // locale; an explicit `null` deletes it. Locales NOT present in the payload
    // are left untouched — this lets a per-language admin save only their own
    // locale without wiping the others (e.g. an EN admin must not delete KO).
    const localeSet = new Set<LocaleCode>(
      Object.keys(translations) as LocaleCode[],
    );
    for (const locale of localeSet) {
      const input = translations[locale];
      const existing = existingByLocale.get(locale);

      if (input === null || input === undefined) {
        if (existing) {
          await conn.execute("DELETE FROM posts WHERE id = ?", [existing.id]);
          deleted.push(locale);
        }
        continue;
      }

      const sanitized = sanitizePostHtml(input.content);
      const publishedFlag = input.is_published ? 1 : 0;
      const popupFlag = input.is_popup ? 1 : 0;
      const popupType = [1, 2, 3].includes(input.popup_type ?? 1)
        ? (input.popup_type ?? 1)
        : 1;
      const popupStart = input.popup_start?.trim() || null;
      const popupEnd = input.popup_end?.trim() || null;
      const thumbnail =
        input.thumbnail && input.thumbnail.trim() ? input.thumbnail.trim() : null;
      const author =
        input.author && input.author.trim() ? input.author.trim() : null;

      if (existing) {
        await conn.execute(
          `UPDATE posts
             SET title = ?, summary = ?, content = ?, thumbnail = ?, author = ?,
                 is_published = ?, is_popup = ?, popup_type = ?,
                 popup_start = ?, popup_end = ?, published_at = ?
           WHERE id = ?`,
          [
            input.title,
            input.summary,
            sanitized,
            thumbnail,
            author,
            publishedFlag,
            popupFlag,
            popupType,
            popupStart,
            popupEnd,
            input.published_at,
            existing.id,
          ],
        );
        updated.push(locale);
        await saveCta(conn, existing.id, input.cta);
      } else {
        const [maxRow] = await conn.query<RowDataPacket[]>(
          "SELECT COALESCE(MAX(id), 0) + 1 AS next_id FROM posts",
        );
        const nextId = Number((maxRow[0] as { next_id: number }).next_id);
        await conn.execute(
          `INSERT INTO posts
             (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, popup_start, popup_end, published_at)
           VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
          [
            nextId,
            boardCode,
            locale,
            slug,
            input.title,
            input.summary,
            sanitized,
            thumbnail,
            author,
            publishedFlag,
            popupFlag,
            popupType,
            popupStart,
            popupEnd,
            input.published_at,
          ],
        );
        inserted.push(locale);
        await saveCta(conn, nextId, input.cta);
      }
    }

    // 분류는 글 단위: 입력된 언어판 중 분류가 지정된 값을 같은 slug 의 모든 언어판에 맞춘다.
    const cat = Object.values(translations).find((t) => t && t.category)?.category;
    const allowed: readonly string[] = boardCode === "faq" ? FAQ_CATEGORIES : POST_CATEGORIES;
    if (cat && allowed.includes(cat)) {
      await conn.execute(
        "UPDATE posts SET category = ? WHERE board_code = ? AND slug = ?",
        [cat, boardCode, slug],
      );
    }

    // 시장 태그도 글 단위로 모든 언어판에 맞춘다. 빈 값("") = 태그 없음.
    const mk = Object.values(translations).find((t) => t && t.market !== undefined)?.market;
    if (mk !== undefined) {
      await conn.execute(
        "UPDATE posts SET market = ? WHERE board_code = ? AND slug = ?",
        [isNewsMarket(mk) ? mk : null, boardCode, slug],
      );
    }

    // Kiến Thức: loại bài + chủ đề, cũng theo slug (cần migration 2026-11-18-news-knowledge.sql)
    const kd = Object.values(translations).find((t) => t && t.kind !== undefined)?.kind;
    const tp = Object.values(translations).find((t) => t && t.topics !== undefined)?.topics;
    const ind = Object.values(translations).find((t) => t && t.industry !== undefined)?.industry;
    if (kd !== undefined || tp !== undefined) {
      try {
        if (kd !== undefined)
          await conn.execute("UPDATE posts SET kind = ? WHERE board_code = ? AND slug = ?", [isKnowledgeKind(kd) ? kd : null, boardCode, slug]);
        if (tp !== undefined)
          await conn.execute("UPDATE posts SET topics = ? WHERE board_code = ? AND slug = ?", [(tp ?? "").trim().slice(0, 255) || null, boardCode, slug]);
      } catch (e) {
        console.error("posts.kind/topics missing? run db/migrations/2026-11-18-news-knowledge.sql", e);
      }
    }

    await conn.commit();
    if (ind !== undefined) await setIndustry(boardCode, slug, ind ?? null); // 0186a: bảng post_industries
    return { slug, inserted, updated, deleted };
  } catch (err) {
    await conn.rollback();
    throw err;
  } finally {
    conn.release();
  }
}

export async function deletePostGroup(
  boardCode: string,
  slug: string,
): Promise<number> {
  const [result] = await getPool().execute(
    "DELETE FROM posts WHERE board_code = ? AND slug = ?",
    [boardCode, slug],
  );
  const meta = result as { affectedRows?: number };
  return meta.affectedRows ?? 0;
}
