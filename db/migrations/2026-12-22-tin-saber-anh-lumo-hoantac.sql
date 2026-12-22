-- Hoan tac 0202a: tra anh dai dien tam (cang Jeddah).
SET NAMES utf8mb4;
UPDATE posts SET thumbnail = '/images/news/saber-13-ma-hs.jpg' WHERE board_code = 'news' AND slug = 'saber-13-ma-hs-tu-dien-khoa-ban-le-a-rap-xe-ut';
SELECT locale, id, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'saber-13-ma-hs-tu-dien-khoa-ban-le-a-rap-xe-ut' ORDER BY id;