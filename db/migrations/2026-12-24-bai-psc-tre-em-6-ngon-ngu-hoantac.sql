-- Hoan tac 0238: xoa 6 ngon ngu moi them.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug = 'do-choi-xuat-nhat-dau-psc-tre-em-duoi-3-tuoi' AND p.locale <> 'vi' AND p.id NOT IN (SELECT id FROM bk_0238_posts);
SELECT locale, id, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'do-choi-xuat-nhat-dau-psc-tre-em-duoi-3-tuoi';
