-- Hoan tac 0146: xoa tin nhan nang luong 2027 (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'nhan-nang-luong-bat-buoc-2027';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'nhan-nang-luong-bat-buoc-2027';
