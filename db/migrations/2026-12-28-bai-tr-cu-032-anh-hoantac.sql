-- Hoan tac 0245a: tra anh dai dien ve nhu truoc.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0245a_posts b ON b.id = p.id SET p.thumbnail = b.thumbnail;
