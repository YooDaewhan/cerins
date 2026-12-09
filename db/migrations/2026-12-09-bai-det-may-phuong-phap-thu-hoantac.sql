-- Hoan tac 0145: xoa bai Kien Thuc ma tran phuong phap thu det may (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'det-may-ma-tran-phuong-phap-thu';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'det-may-ma-tran-phuong-phap-thu';
