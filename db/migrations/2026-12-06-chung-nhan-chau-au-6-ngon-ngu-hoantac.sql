-- Hoan tac 0074: tra noi dung + banner trang Chung Nhan > Chau Au (en ko zh ru kk ja) ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0074_page_translations b ON b.id = pt.id
   SET pt.content = b.content, pt.hero_image = b.hero_image;
SELECT pt.id, pt.locale, pt.hero_image FROM page_translations pt JOIN bk_0074_page_translations b ON b.id = pt.id;
