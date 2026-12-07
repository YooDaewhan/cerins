-- Hoan tac 0111: xoa bai Kien Thuc CE va EAC (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'ce-eac-module-so-do-danh-gia-su-phu-hop';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'ce-eac-module-so-do-danh-gia-su-phu-hop';
