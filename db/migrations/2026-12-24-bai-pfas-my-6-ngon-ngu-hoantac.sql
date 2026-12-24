-- Hoan tac 0237: xoa 6 ngon ngu moi them.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug = 'pfas-my-6-bang-siet-tu-01-01-2027' AND p.locale <> 'vi' AND p.id NOT IN (SELECT id FROM bk_0237_posts);
SELECT locale, id, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'pfas-my-6-bang-siet-tu-01-01-2027';
