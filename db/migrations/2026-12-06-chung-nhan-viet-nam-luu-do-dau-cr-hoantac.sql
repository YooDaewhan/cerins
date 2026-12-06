-- Hoan tac 0075: tra noi dung trang Chung Nhan > Viet Nam (7 ngon ngu) ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0075_page_translations b ON b.id = pt.id SET pt.content = b.content;
SELECT pt.id, pt.locale FROM page_translations pt JOIN bk_0075_page_translations b ON b.id = pt.id;
