-- Hoan tac 0093: tra anh truot trang chu va anh banner 7 trang Giam Dinh ve ban sao luu.
SET NAMES utf8mb4;
UPDATE home_slides h JOIN bk_0093_home_slides b ON b.id = h.id SET h.image = b.image;
UPDATE page_translations pt JOIN bk_0093_page_translations b ON b.id = pt.id SET pt.hero_image = b.hero_image;
