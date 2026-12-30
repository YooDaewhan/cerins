-- Hoan tac 0258: tra noi dung cu.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0258_posts b ON b.id = p.id SET p.content = b.content;
SELECT COUNT(*) AS da_tra FROM posts p JOIN bk_0258_posts b ON b.id = p.id WHERE p.content = b.content;
