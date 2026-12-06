-- Hoan tac 0078: tra noi dung 4 trang Nga, Kazakhstan, Trung Quoc, An Do (6 ngon ngu) ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0078_page_translations b ON b.id = pt.id SET pt.content = b.content;
SELECT pt.id, pt.locale FROM page_translations pt JOIN bk_0078_page_translations b ON b.id = pt.id;
