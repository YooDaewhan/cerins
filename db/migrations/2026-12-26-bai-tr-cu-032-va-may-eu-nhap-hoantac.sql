-- Hoan tac 0240: xoa 2 bai nhap (chi khi con la ban nhap).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'tr-cu-032-2013-sua-doi-quyet-dinh-124-2026-thiet-bi-ap-luc' AND is_published = 0;
DELETE FROM posts WHERE board_code = 'news' AND slug = '800-tieu-chuan-hai-hoa-quy-dinh-may-eu-2023-1230' AND is_published = 0;
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug IN ('tr-cu-032-2013-sua-doi-quyet-dinh-124-2026-thiet-bi-ap-luc', '800-tieu-chuan-hai-hoa-quy-dinh-may-eu-2023-1230');
