-- Hoan tac 0071: tra noi dung + banner trang Chung Nhan > Chau Au (tieng Viet) ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0071_page_translations b ON b.id = pt.id
   SET pt.content = b.content, pt.hero_image = b.hero_image;
SELECT pt.id, pt.locale, pt.hero_image FROM page_translations pt JOIN bk_0071_page_translations b ON b.id = pt.id;
