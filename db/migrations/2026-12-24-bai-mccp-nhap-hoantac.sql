-- Hoan tac 0231: xoa bai nhap MCCP (chi khi con la ban nhap).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'mccp-eu-cam-tu-16-12-2026-cap-cao-su-keo-son' AND is_published = 0;
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'mccp-eu-cam-tu-16-12-2026-cap-cao-su-keo-son';
