// 0259: phần đọc CSDL của Công Cụ Tra Cứu (tách khỏi tools.ts để component phía trình duyệt dùng được tools.ts).
import { getPostBySlug, getPostLocales } from "@/src/lib/mockRepository";
import { TOOLS, type ToolDef, type ToolLocale } from "@/src/lib/tools";

/** Công cụ đang hiện: bỏ công cụ có bài đi kèm chưa đăng (requiresPost). */
export async function visibleTools(): Promise<ToolDef[]> {
  const ok = await Promise.all(
    TOOLS.map(async (t) => !t.requiresPost || (await getPostLocales("news", t.requiresPost).catch(() => [])).length > 0),
  );
  return TOOLS.filter((_, i) => ok[i]);
}

/** Bài liên quan đã đăng ở ngôn ngữ đang xem: { slug, title } */
export async function toolArticles(tool: ToolDef, locale: ToolLocale) {
  const posts = await Promise.all((tool.articles ?? []).map((s) => getPostBySlug("news", s, locale).catch(() => null)));
  return posts.filter((p): p is NonNullable<typeof p> => !!p).map((p) => ({ slug: p.slug, title: p.title }));
}
