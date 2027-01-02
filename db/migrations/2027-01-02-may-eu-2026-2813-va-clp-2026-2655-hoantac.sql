-- Hoan tac 0273: tra noi dung 2 bai ve ban truoc khi sua (tu bk_0273_posts).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0273_posts b ON b.id = p.id SET p.content = b.content;
SELECT p.id, p.locale, p.slug, LENGTH(p.content) AS dai FROM posts p JOIN bk_0273_posts b ON b.id = p.id ORDER BY p.slug, p.id;
