-- Hoan tac 0163: xoa tin chi trong son (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'chi-trong-son-90-ppm-2027';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'chi-trong-son-90-ppm-2027';
