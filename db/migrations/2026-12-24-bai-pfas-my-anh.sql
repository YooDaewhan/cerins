-- 0234d: anh dai dien bai PFAS My (Lumo, da xoa chu PFAS / PFAS-FREE tren ao). Hoan tac: -hoantac.sql
SET NAMES utf8mb4;
UPDATE posts SET thumbnail = '/images/news/pfas-my-lumo.jpg' WHERE board_code = 'news' AND slug = 'pfas-my-6-bang-siet-tu-01-01-2027';
SELECT locale, is_published, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'pfas-my-6-bang-siet-tu-01-01-2027';
