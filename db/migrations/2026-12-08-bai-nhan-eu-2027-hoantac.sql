-- Hoan tac 0142: xoa bai Kien Thuc Nhan EU 2027 (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'nhan-hang-xuat-khau-eu-2027';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'nhan-hang-xuat-khau-eu-2027';
