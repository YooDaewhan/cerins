-- Hoan tac 0141: xoa bai Kien Thuc ISO 14000 (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'iso-14000-tong-quan-ho-tieu-chuan';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'iso-14000-tong-quan-ho-tieu-chuan';
