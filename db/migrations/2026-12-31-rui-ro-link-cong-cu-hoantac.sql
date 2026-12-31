-- Hoan tac 0270b: tra bai hang-rui-ro-trung-binh-rui-ro-cao-2026 ve ban truoc (bk_0270_posts).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0270_posts b ON b.id = p.id SET p.content = b.content;
SELECT locale, LOCATE('tools/rui-ro-vn', content) > 0 AS co_link FROM posts WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' ORDER BY locale;
