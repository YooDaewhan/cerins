-- Hoan tac 0122: tra banner trang Cong Nhan Va Chi Dinh ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0122_page_translations b ON b.page_id = t.page_id AND b.locale = t.locale SET t.hero_image = b.hero_image;
SELECT t.locale, t.hero_image FROM page_translations t JOIN bk_0122_page_translations b ON b.page_id = t.page_id AND b.locale = t.locale ORDER BY t.locale;
