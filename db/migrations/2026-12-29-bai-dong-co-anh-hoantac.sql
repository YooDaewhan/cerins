-- Hoan tac 0249c
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0249c_posts b ON b.id = p.id SET p.thumbnail = b.thumbnail;
