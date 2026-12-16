-- Hoan tac 0158: xoa tin EAEU dinh chi 2027 (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-2027';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-2027';
