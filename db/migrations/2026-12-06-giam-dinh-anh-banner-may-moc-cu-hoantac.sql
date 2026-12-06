-- Hoan tac 0081: tra anh banner va noi dung cac trang Giam Dinh ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0081_page_translations b ON b.id = pt.id SET pt.content = b.content, pt.hero_image = b.hero_image;
SELECT COUNT(*) AS so_dong_hoan_tac FROM bk_0081_page_translations;
