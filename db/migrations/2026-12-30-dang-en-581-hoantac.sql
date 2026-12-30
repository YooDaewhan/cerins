-- Hoan tac 0262: tra trang thai dang + ngay dang bai EN 581 ve truoc 0262.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0262_posts b ON b.id = p.id SET p.is_published = b.is_published, p.published_at = b.published_at;
SELECT slug, locale, id, is_published, published_at FROM posts WHERE board_code = 'news' AND slug = 'en-581-2026-ban-ghe-ngoai-troi';
