-- Hoan tac 0268: tra noi dung bai cbam-mau-bao-cao-phat-thai-moi-2026 ko/ru/kk/zh/ja ve ban truoc (bk_0268_posts).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0268_posts b ON b.id = p.id SET p.content = b.content;
SELECT locale, SUBSTRING(content, LOCATE('cong-cu-cbam.html?lang=', content) + 23, 2) AS lang FROM posts WHERE board_code = 'news' AND slug = 'cbam-mau-bao-cao-phat-thai-moi-2026' ORDER BY locale;
