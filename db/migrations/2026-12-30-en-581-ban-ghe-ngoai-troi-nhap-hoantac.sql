-- Hoan tac 0261: xoa bai en-581-2026-ban-ghe-ngoai-troi + nganh (neu truoc 0261 chua co).
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug = 'en-581-2026-ban-ghe-ngoai-troi' AND p.id NOT IN (SELECT id FROM bk_0261_posts);
DELETE FROM post_industries WHERE board_code = 'news' AND slug = 'en-581-2026-ban-ghe-ngoai-troi' AND slug NOT IN (SELECT slug FROM bk_0261_ind);
SELECT slug, locale, id, is_published FROM posts WHERE board_code = 'news' AND slug = 'en-581-2026-ban-ghe-ngoai-troi';
