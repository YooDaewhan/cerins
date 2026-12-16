-- Hoan tac 0159: xoa bai Kien Thuc EAEU dinh chi (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-eac-huong-dan';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-eac-huong-dan';
