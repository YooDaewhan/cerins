-- 0246b: dang 3 bai (Brian duyet 28/12): may CE ban vao Anh, Han Quoc 7 KC, Indonesia SNI kinh – VI + EN. Bai SASO may lanh VAN NHAP.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0246b_posts AS SELECT id, is_published, published_at FROM posts WHERE board_code = 'news' AND slug IN ('may-ce-ban-vao-anh-tu-20-01-2027', 'han-quoc-sua-7-tieu-chuan-kc-2026-166', 'indonesia-sni-bat-buoc-kinh-an-toan-2027');
UPDATE posts SET is_published = 1, published_at = '2026-12-28' WHERE board_code = 'news' AND slug IN ('may-ce-ban-vao-anh-tu-20-01-2027', 'han-quoc-sua-7-tieu-chuan-kc-2026-166', 'indonesia-sni-bat-buoc-kinh-an-toan-2027');
SELECT slug, locale, is_published FROM posts WHERE board_code = 'news' AND slug IN ('may-ce-ban-vao-anh-tu-20-01-2027', 'han-quoc-sua-7-tieu-chuan-kc-2026-166', 'indonesia-sni-bat-buoc-kinh-an-toan-2027', 'saso-2663-2874-2025-may-lanh-a-rap-xe-ut') ORDER BY slug, locale;
