// Nội dung trang (chứng nhận / giám định) bắt đầu bằng <div class="cert-lead" data-items="…">…</div>
// → hiển thị thành hộp giới thiệu phía trên. data-items = tiêu đề danh mục hạng mục (tuỳ chọn).
export function splitCertLead(html: string): { lead: string | null; itemsTitle: string | null; rest: string } {
  const m = (html || "").match(/^\s*<div class="cert-lead"(?:\s+data-items="([^"]*)")?>([\s\S]*?)<\/div>/);
  if (!m) return { lead: null, itemsTitle: null, rest: html || "" };
  return { lead: m[2], itemsTitle: m[1] || null, rest: html.slice(m[0].length) };
}

// Trang nước dạng landing: nội dung chia thành các dải <div class="cl-sec …">.
// Gắn id cho từng dải và lấy nhãn (ưu tiên <div class="cl-k">, sau đó <h2>) cho thanh "Trên trang này".
export function isLanding(html: string): boolean {
  return /<div class="cl-sec[\s"]/.test(html || "");
}

export function prepareLanding(html: string): { html: string; sections: { id: string; label: string }[] } {
  const sections: { id: string; label: string }[] = [];
  const parts = html.split(/(?=<div class="cl-sec[\s"])/);
  const out = parts.map((part) => {
    if (!part.startsWith('<div class="cl-sec')) return part;
    const id = `muc-${sections.length + 1}`;
    const raw =
      part.match(/<div class="cl-k">([\s\S]*?)<\/div>/)?.[1] ?? part.match(/<h2[^>]*>([\s\S]*?)<\/h2>/)?.[1] ?? "";
    const label = raw.replace(/<[^>]+>/g, "").replace(/\s+/g, " ").trim();
    if (label) sections.push({ id, label });
    return part.replace('<div class="cl-sec', `<div id="${id}" class="cl-sec`);
  });
  return { html: out.join(""), sections };
}
