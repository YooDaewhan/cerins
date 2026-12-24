-- Hoan tac 0230: xoa 6 ngon ngu moi them, tra anh dai dien cu cho ban VI.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026' AND p.locale <> 'vi' AND p.id NOT IN (SELECT id FROM bk_0230_posts_eudr);
UPDATE posts p JOIN bk_0230_posts_eudr b ON b.id = p.id SET p.thumbnail = b.thumbnail;
SELECT locale, id, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026';
