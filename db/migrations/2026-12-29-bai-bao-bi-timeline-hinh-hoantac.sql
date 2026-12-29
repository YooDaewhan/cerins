-- Hoan tac 0249a
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0249a_posts b ON b.id = p.id SET p.content = b.content, p.thumbnail = b.thumbnail;
