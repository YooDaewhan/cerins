-- Hoan tac 0160: xoa tin EAEU Ex i (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'eaeu-gost-31610-11-2025-ex-i';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'eaeu-gost-31610-11-2025-ex-i';
