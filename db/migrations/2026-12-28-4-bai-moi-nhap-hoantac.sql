-- Hoan tac 0246: xoa cac dong moi them, tra noi dung cu cho dong da co.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('may-ce-ban-vao-anh-tu-20-01-2027', 'han-quoc-sua-7-tieu-chuan-kc-2026-166', 'indonesia-sni-bat-buoc-kinh-an-toan-2027', 'saso-2663-2874-2025-may-lanh-a-rap-xe-ut') AND p.id NOT IN (SELECT id FROM bk_0246_posts);
UPDATE posts p JOIN bk_0246_posts b ON b.id = p.id SET p.title = b.title, p.summary = b.summary, p.content = b.content, p.category = b.category, p.market = b.market, p.cta = b.cta;
SELECT slug, locale, id, is_published FROM posts WHERE board_code = 'news' AND slug IN ('may-ce-ban-vao-anh-tu-20-01-2027', 'han-quoc-sua-7-tieu-chuan-kc-2026-166', 'indonesia-sni-bat-buoc-kinh-an-toan-2027', 'saso-2663-2874-2025-may-lanh-a-rap-xe-ut');
