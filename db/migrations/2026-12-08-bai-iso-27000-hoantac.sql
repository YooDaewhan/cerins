-- Hoan tac 0140: xoa bai Kien Thuc ISO/IEC 27000 (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'iso-iec-27000-tong-quan-ho-tieu-chuan';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'iso-iec-27000-tong-quan-ho-tieu-chuan';
