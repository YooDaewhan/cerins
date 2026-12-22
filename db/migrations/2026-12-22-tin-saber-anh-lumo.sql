-- 0202a: tin SABER 13 ma HS - doi anh dai dien sang anh Lumo cua Brian (saber-13-ma-hs-lumo.jpg). 7 ngon ngu.
--   Chay lai nhieu lan khong sao. Hoan tac: 2026-12-22-tin-saber-anh-lumo-hoantac.sql
SET NAMES utf8mb4;
UPDATE posts SET thumbnail = '/images/news/saber-13-ma-hs-lumo.jpg' WHERE board_code = 'news' AND slug = 'saber-13-ma-hs-tu-dien-khoa-ban-le-a-rap-xe-ut';
SELECT locale, id, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'saber-13-ma-hs-tu-dien-khoa-ban-le-a-rap-xe-ut' ORDER BY id;