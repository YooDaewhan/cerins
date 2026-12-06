-- Hoan tac 0089: tra anh banner 4 trang Giam Dinh ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0089_page_translations b ON b.id = pt.id SET pt.hero_image = b.hero_image;
