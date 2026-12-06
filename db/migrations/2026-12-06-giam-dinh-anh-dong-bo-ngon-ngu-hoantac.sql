-- Hoan tac 0082: tra anh banner trang Giam Dinh (6 ngon ngu) ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0082_page_translations b ON b.id = pt.id SET pt.hero_image = b.hero_image;
SELECT COUNT(*) AS so_dong_hoan_tac FROM bk_0082_page_translations;
