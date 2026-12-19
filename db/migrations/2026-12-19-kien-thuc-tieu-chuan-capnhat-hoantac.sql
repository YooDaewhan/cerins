-- Hoan tac 0180: tra noi dung 13 bai ve ban 0177 (tu bk_0180_posts).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0180_posts b ON b.id = p.id SET p.title = b.title, p.summary = b.summary, p.content = b.content, p.topics = b.topics;
SELECT COUNT(*) AS so_dong_khoi_phuc FROM posts p JOIN bk_0180_posts b ON b.id = p.id;
