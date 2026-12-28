-- Hoan tac 0246d: xoa 5 ngon ngu moi them, VI + EN tro lai nhap.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0246d_posts b ON b.id = p.id SET p.is_published = b.is_published, p.published_at = b.published_at;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('saso-2663-2874-2025-may-lanh-a-rap-xe-ut') AND p.id NOT IN (SELECT id FROM bk_0246d_posts);
