-- Hoan tac 0102: xoa bai tin ISO 14001:2026 (3 ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'iso-14001-2026-published-transition' AND locale IN ('vi','en','ko');
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'iso-14001-2026-published-transition';
