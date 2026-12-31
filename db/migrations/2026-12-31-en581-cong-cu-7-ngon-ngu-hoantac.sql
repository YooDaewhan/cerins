-- Hoan tac 0266: tra noi dung bai en-581-2026-ban-ghe-ngoai-troi ko/ru/kk/zh/ja ve ban truoc (bk_0266_posts).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0266_posts b ON b.id = p.id SET p.content = b.content;
SELECT locale, SUBSTRING(content, LOCATE('cong-cu-en581.html?lang=', content) + 24, 2) AS lang FROM posts WHERE board_code = 'news' AND slug = 'en-581-2026-ban-ghe-ngoai-troi' ORDER BY locale;
