import sanitizeHtml, { type IOptions } from "sanitize-html";

const POST_OPTIONS: IOptions = {
  allowedTags: [
    "p",
    "br",
    "strong",
    "em",
    "u",
    "s",
    "h1",
    "h2",
    "h3",
    "h4",
    "ul",
    "ol",
    "li",
    "blockquote",
    "code",
    "pre",
    "a",
    "img",
    "hr",
    "table",
    "thead",
    "tbody",
    "tr",
    "td",
    "th",
    "span",
    "div",
    "figure",
    "figcaption",
    "small",
    "b",
    "i",
    "sup",
    "sub",
    "video",
    "source",
    // 0220: công cụ của CERINS nhúng trong bài (chỉ src bắt đầu bằng /tools/ – xem exclusiveFilter)
    "iframe",
  ],
  allowedAttributes: {
    a: ["href", "target", "rel"],
    img: ["src", "alt", "title", "width", "height"],
    video: [
      "src",
      "controls",
      "autoplay",
      "loop",
      "muted",
      "playsinline",
      "poster",
      "preload",
      "width",
      "height",
    ],
    source: ["src", "type"],
    iframe: ["src", "title", "width", "height", "frameborder", "loading", "data-cerins-tool"],
    span: ["style"],
    td: ["colspan", "rowspan"],
    th: ["colspan", "rowspan"],
    "*": ["class"],
  },
  allowedSchemes: ["http", "https", "mailto"],
  allowedSchemesByTag: {
    img: ["http", "https", "data"],
    video: ["http", "https"],
    source: ["http", "https"],
  },
  // 0220: bỏ mọi iframe không trỏ tới công cụ nội bộ /tools/... (không cho nhúng trang của tên miền khác)
  exclusiveFilter: (frame) => frame.tag === "iframe" && !isToolSrc(frame.attribs.src),
  transformTags: {
    a: (tagName, attribs) => ({
      tagName,
      attribs: {
        ...attribs,
        rel: "noopener noreferrer",
        target: attribs.target ?? "_blank",
      },
    }),
  },
};

function isToolSrc(src: string | undefined): boolean {
  return !!src && /^\/tools\/[A-Za-z0-9_\-./]+(\?[A-Za-z0-9_=&\-.%]*)?$/.test(src) && !src.includes("..");
}

export function sanitizePostHtml(input: string): string {
  if (!input) return "";
  return sanitizeHtml(input, POST_OPTIONS);
}
