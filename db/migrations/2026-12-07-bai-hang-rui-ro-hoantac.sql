-- Hoan tac 0118: xoa bai Kien Thuc hang rui ro (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026';
