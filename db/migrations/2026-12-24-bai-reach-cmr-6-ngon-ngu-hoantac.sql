-- Hoan tac 0228: xoa 6 ngon ngu moi them, tra anh dai dien cu cho ban VI.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug = 'reach-cmr-quy-dinh-2026-2754-muc-28-29-30' AND p.locale <> 'vi' AND p.id NOT IN (SELECT id FROM bk_0228_posts_reach);
UPDATE posts p JOIN bk_0228_posts_reach b ON b.id = p.id SET p.thumbnail = b.thumbnail;
SELECT locale, id, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'reach-cmr-quy-dinh-2026-2754-muc-28-29-30';
