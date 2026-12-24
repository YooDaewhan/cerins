-- Hoan tac 0226: xoa bai nhap REACH CMR (chi khi con la ban nhap).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'reach-cmr-quy-dinh-2026-2754-muc-28-29-30' AND is_published = 0;
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'reach-cmr-quy-dinh-2026-2754-muc-28-29-30';
