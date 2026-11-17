// Normalizes news body HTML so every language version looks the same:
// - drops a leading H1 (or an H2/H3 that only repeats the post title) (the page header already shows it)
// - photo-only blocks (tables / paragraphs that contain only images) at the END of a post are moved to the top,
//   so photos always appear right under the title in every language. Images inside the text stay where they are.

const VOID = new Set(["img", "br", "hr", "input", "meta", "link", "source", "col", "wbr"]);

/** Split HTML into its top-level elements (text between elements is kept as its own block). */
export function splitTopLevel(html: string): string[] {
  const blocks: string[] = [];
  const re = /<\/?([a-zA-Z][a-zA-Z0-9]*)\b[^>]*?(\/?)>/g;
  let depth = 0;
  let start = 0;
  let m: RegExpExecArray | null;
  while ((m = re.exec(html))) {
    const tag = m[1].toLowerCase();
    const closing = m[0].startsWith("</");
    const selfClosing = m[2] === "/" || VOID.has(tag);
    if (closing) {
      depth = Math.max(0, depth - 1);
      if (depth === 0) {
        blocks.push(html.slice(start, re.lastIndex));
        start = re.lastIndex;
      }
    } else {
      if (depth === 0 && m.index > start) {
        const between = html.slice(start, m.index);
        if (between.trim()) blocks.push(between);
        start = m.index;
      }
      if (selfClosing) {
        if (depth === 0) {
          blocks.push(html.slice(start, re.lastIndex));
          start = re.lastIndex;
        }
      } else depth++;
    }
  }
  const rest = html.slice(start);
  if (rest.trim()) blocks.push(rest);
  return blocks;
}

const textOf = (b: string) =>
  b
    .replace(/<[^>]+>/g, "")
    .replace(/&nbsp;|&#160;/g, " ")
    .replace(/\s+/g, " ")
    .trim();
const isEmpty = (b: string) => !/<img\b/i.test(b) && textOf(b) === "";
const isPhotoOnly = (b: string) => /<img\b/i.test(b) && textOf(b) === "";
const norm = (s: string) => s.toLowerCase().replace(/[^\p{L}\p{N}]+/gu, "");

export function normalizeNewsContent(html: string, title: string): string {
  let blocks = splitTopLevel(html);

  // 1) leading heading that repeats the title
  const firstIdx = blocks.findIndex((b) => !isEmpty(b));
  if (firstIdx >= 0 && /^\s*<h1\b/i.test(blocks[firstIdx])) {
    // a leading H1 is always a second title (the page header already shows the title)
    blocks.splice(firstIdx, 1);
  } else if (firstIdx >= 0 && /^\s*<h[2-3]\b/i.test(blocks[firstIdx])) {
    const h = norm(textOf(blocks[firstIdx]));
    const t = norm(title);
    if (h && t && (h === t || h.startsWith(t) || t.startsWith(h))) blocks.splice(firstIdx, 1);
  }

  // 1b) an opening paragraph written entirely in italics becomes a plain "lead" paragraph (less italic text)
  const leadIdx = blocks.findIndex((b) => !isEmpty(b) && !isPhotoOnly(b));
  if (leadIdx >= 0) {
    const m = blocks[leadIdx].match(/^\s*<p>\s*<(em|i)>([\s\S]*)<\/\1>\s*<\/p>\s*$/i);
    if (m && !/<(em|i)>/i.test(m[2])) blocks[leadIdx] = `<p class="lead">${m[2]}</p>`;
  }

  // 2) trailing photo-only blocks → top
  const tail: string[] = [];
  let i = blocks.length - 1;
  while (i >= 0 && (isEmpty(blocks[i]) || isPhotoOnly(blocks[i]))) {
    if (isPhotoOnly(blocks[i])) tail.unshift(blocks[i]);
    i--;
  }
  const hasTextBefore = blocks.slice(0, i + 1).some((b) => textOf(b) !== "");
  if (tail.length && hasTextBefore) {
    blocks = blocks.slice(0, i + 1);
    const firstContent = blocks.findIndex((b) => !isEmpty(b));
    const leadingPhotos = firstContent >= 0 && isPhotoOnly(blocks[firstContent]);
    if (!leadingPhotos) blocks.unshift(...tail);
    else blocks.splice(firstContent + 1, 0, ...tail);
  }
  return blocks.join("");
}
