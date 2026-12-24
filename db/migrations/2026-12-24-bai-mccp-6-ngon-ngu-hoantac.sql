-- Hoan tac 0232: xoa 6 ngon ngu moi them, bo anh dai dien.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug = 'mccp-eu-cam-tu-16-12-2026-cap-cao-su-keo-son' AND p.locale <> 'vi' AND p.id NOT IN (SELECT id FROM bk_0232_posts_mccp);
UPDATE posts p JOIN bk_0232_posts_mccp b ON b.id = p.id SET p.thumbnail = b.thumbnail;
SELECT locale, id, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'mccp-eu-cam-tu-16-12-2026-cap-cao-su-keo-son';
