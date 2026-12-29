-- Hoan tac 0249d
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0249d_posts b ON b.id = p.id SET p.thumbnail = b.thumbnail;
