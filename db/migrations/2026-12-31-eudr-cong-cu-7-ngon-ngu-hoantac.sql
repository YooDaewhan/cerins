-- Hoan tac 0267: tra noi dung bai eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026 ko/ru/kk/zh/ja ve ban truoc (bk_0267_posts).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0267_posts b ON b.id = p.id SET p.content = b.content;
SELECT locale, SUBSTRING(content, LOCATE('cong-cu-eudr.html?lang=', content) + 23, 2) AS lang FROM posts WHERE board_code = 'news' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026' ORDER BY locale;
