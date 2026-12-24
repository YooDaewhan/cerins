-- Hoan tac 0234: xoa bai nhap PFAS My (chi khi con la ban nhap).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'pfas-my-6-bang-siet-tu-01-01-2027' AND is_published = 0;
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'pfas-my-6-bang-siet-tu-01-01-2027';
