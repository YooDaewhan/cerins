-- Hoan tac 0105: tra anh dai dien + noi dung 12 bai tu ban sao luu.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0105_posts b ON b.id = p.id SET p.thumbnail = b.thumbnail, p.content = b.content;
SELECT COUNT(*) AS da_tra FROM bk_0105_posts;
