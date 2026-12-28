-- Hoan tac 0246c: xoa 5 ngon ngu moi them.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('may-ce-ban-vao-anh-tu-20-01-2027', 'han-quoc-sua-7-tieu-chuan-kc-2026-166', 'indonesia-sni-bat-buoc-kinh-an-toan-2027') AND p.id NOT IN (SELECT id FROM bk_0246c_posts);
