-- Hoan tac 0195: xoa dong greeting them moi, tra title/summary ve ban sao luu bk_0195_posts.
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale IN ('ru','kk','zh','ja')
  AND id NOT IN (SELECT id FROM bk_0195_posts);
UPDATE posts p JOIN bk_0195_posts b ON b.id = p.id SET p.title = b.title, p.summary = b.summary;
SELECT locale, title FROM posts WHERE board_code = 'greeting' ORDER BY locale;
