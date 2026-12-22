// Normalizes news body HTML so every language version looks the same.
// splitNewsMedia(): every photo / video block is lifted out of the text and shown as one gallery at the top,
// and the old contact line (Zalo/WhatsApp | email | web) is removed (contacts live on the Contact page).
//
// Older notes:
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


export interface NewsMedia {
  kind: "img" | "video" | "iframe";
  src: string;
  alt?: string;
  html?: string; // original tag for video / iframe
}

const attr = (tag: string, name: string) => {
  const m = tag.match(new RegExp(`\\b${name}\\s*=\\s*("([^"]*)"|'([^']*)')`, "i"));
  return m ? (m[2] ?? m[3] ?? "") : "";
};
// 0220: iframe công cụ (data-cerins-tool) giữ tại chỗ trong bài, không gom lên khung video đầu bài
const isVideoOnly = (b: string) => /<(video|iframe)\b/i.test(b) && !/data-cerins-tool/i.test(b) && textOf(b) === "";
const CONTACT_P = /<p\b[^>]*>(?:(?!<\/p>)[\s\S])*?(?:📞|Zalo\s*\/\s*WhatsApp)(?:(?!<\/p>)[\s\S])*?<\/p>/gi;

/**
 * Runs normalizeNewsContent, then takes every photo-only / video-only block out of the body.
 * Returns the media (photos in reading order, videos first) and the remaining text.
 * When the post has no media, the post thumbnail (if any) is used as the single photo.
 */
export function splitNewsMedia(
  html: string,
  title: string,
  thumbnail?: string | null,
): { media: NewsMedia[]; body: string } {
  const cleaned = normalizeNewsContent((html || "").replace(CONTACT_P, ""), title);
  const videos: NewsMedia[] = [];
  const photos: NewsMedia[] = [];
  const keep: string[] = [];
  for (const b of splitTopLevel(cleaned)) {
    if (isPhotoOnly(b) || isVideoOnly(b)) {
      for (const m of b.matchAll(/<video\b[\s\S]*?<\/video>|<iframe\b[\s\S]*?(?:<\/iframe>|\/>)|<img\b[^>]*>/gi)) {
        const tag = m[0];
        if (/^<img/i.test(tag)) {
          const src = attr(tag, "src");
          if (src) photos.push({ kind: "img", src, alt: attr(tag, "alt") });
        } else if (/^<video/i.test(tag)) {
          videos.push({ kind: "video", src: attr(tag, "src"), html: tag });
        } else {
          videos.push({ kind: "iframe", src: attr(tag, "src"), html: tag });
        }
      }
    } else keep.push(b);
  }
  // an empty CTA box left behind after removing its contact line
  const body = keep.join("").replace(/<div class="cta">\s*<\/div>/g, "");
  const media = [...videos, ...photos];
  if (media.length === 0 && thumbnail) media.push({ kind: "img", src: thumbnail, alt: title });
  return { media, body };
}

/** Kiến Thức: body text with photos kept where the author placed them (no gallery). */
export function knowledgeBody(html: string, title: string): string {
  return normalizeNewsContent((html || "").replace(CONTACT_P, ""), title).replace(/<div class="cta">\s*<\/div>/g, "");
}
