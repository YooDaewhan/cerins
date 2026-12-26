-- Hoan tac 0240b: tra noi dung 2 bai ve ban truoc khi sua (tu bk_0240b_posts).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0240b_posts b ON b.id = p.id SET p.content = b.content;
SELECT p.id, p.slug, LENGTH(p.content) AS dai FROM posts p JOIN bk_0240b_posts b ON b.id = p.id;
