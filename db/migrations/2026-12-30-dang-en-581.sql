-- 0262 (Brian 30/12 "bai E581 duyet"): dang bai en-581-2026-ban-ghe-ngoai-troi (VI), ngay dang 30/12/2026. Sao luu: bk_0262_posts
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0262_posts AS SELECT id, is_published, published_at FROM posts WHERE board_code = 'news' AND slug = 'en-581-2026-ban-ghe-ngoai-troi';
UPDATE posts SET is_published = 1, published_at = '2026-12-30' WHERE board_code = 'news' AND slug = 'en-581-2026-ban-ghe-ngoai-troi' AND locale = 'vi';
SELECT slug, locale, id, is_published, published_at FROM posts WHERE board_code = 'news' AND slug = 'en-581-2026-ban-ghe-ngoai-troi';
