-- Hoan tac 0103: tra anh dai dien + noi dung 8 bai cu tu ban sao luu, xoa bai PED.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0103_posts b ON b.id = p.id SET p.thumbnail = b.thumbnail, p.content = b.content;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'eu-ped-harmonised-standards-2026' AND locale IN ('vi','en','ko');
SELECT COUNT(*) AS bai_ped_con_lai FROM posts WHERE board_code = 'news' AND slug = 'eu-ped-harmonised-standards-2026';
