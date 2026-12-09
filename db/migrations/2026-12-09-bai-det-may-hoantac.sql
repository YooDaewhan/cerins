-- Hoan tac 0143: xoa bai Kien Thuc det may (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'det-may-xuat-khau-yeu-cau-thi-truong';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'det-may-xuat-khau-yeu-cau-thi-truong';
