-- Hoan tac 0104: tra anh dai dien + noi dung 6 bai tu ban sao luu.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0104_posts b ON b.id = p.id SET p.thumbnail = b.thumbnail, p.content = b.content;
SELECT COUNT(*) AS da_tra FROM bk_0104_posts;
