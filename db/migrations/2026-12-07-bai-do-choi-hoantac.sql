-- Hoan tac 0110: xoa bai Kien Thuc an toan do choi (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'an-toan-do-choi-14-thi-truong';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'an-toan-do-choi-14-thi-truong';
