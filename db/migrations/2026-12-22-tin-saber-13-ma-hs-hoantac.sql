-- Hoan tac 0202: xoa tin SABER 13 ma HS (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'saber-13-ma-hs-tu-dien-khoa-ban-le-a-rap-xe-ut';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'saber-13-ma-hs-tu-dien-khoa-ban-le-a-rap-xe-ut';
