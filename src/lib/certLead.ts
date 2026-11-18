// Nội dung trang (chứng nhận / giám định) bắt đầu bằng <div class="cert-lead" data-items="…">…</div>
// → hiển thị thành hộp giới thiệu phía trên. data-items = tiêu đề danh mục hạng mục (tuỳ chọn).
export function splitCertLead(html: string): { lead: string | null; itemsTitle: string | null; rest: string } {
  const m = (html || "").match(/^\s*<div class="cert-lead"(?:\s+data-items="([^"]*)")?>([\s\S]*?)<\/div>/);
  if (!m) return { lead: null, itemsTitle: null, rest: html || "" };
  return { lead: m[2], itemsTitle: m[1] || null, rest: html.slice(m[0].length) };
}
