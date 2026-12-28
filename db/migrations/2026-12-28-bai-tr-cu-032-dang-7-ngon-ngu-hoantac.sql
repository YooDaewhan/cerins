-- Hoan tac 0245: xoa 6 ngon ngu moi them, ban VI tro lai nhap.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug = 'tr-cu-032-2013-sua-doi-quyet-dinh-124-2026-thiet-bi-ap-luc' AND p.id NOT IN (SELECT id FROM bk_0245_posts);
UPDATE posts p JOIN bk_0245_posts b ON b.id = p.id SET p.is_published = b.is_published, p.published_at = b.published_at;
SELECT locale, id, is_published FROM posts WHERE board_code = 'news' AND slug = 'tr-cu-032-2013-sua-doi-quyet-dinh-124-2026-thiet-bi-ap-luc';
