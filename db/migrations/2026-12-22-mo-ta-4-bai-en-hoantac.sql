-- Hoan tac 0217: tra tom tat 4 bai EN ve nhu truoc (bk_0217_posts).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0217_posts b ON b.id = p.id SET p.summary = b.summary;
