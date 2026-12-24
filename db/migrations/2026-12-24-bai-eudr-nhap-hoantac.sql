-- Hoan tac 0229: xoa bai nhap EUDR (chi khi con la ban nhap).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026' AND is_published = 0;
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026';
