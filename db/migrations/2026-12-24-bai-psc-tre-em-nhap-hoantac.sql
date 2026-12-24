-- Hoan tac 0233: xoa bai nhap PSC tre em (chi khi con la ban nhap).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'do-choi-xuat-nhat-dau-psc-tre-em-duoi-3-tuoi' AND is_published = 0;
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'do-choi-xuat-nhat-dau-psc-tre-em-duoi-3-tuoi';
