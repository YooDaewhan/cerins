-- Hoan tac 0219: tra noi dung trang Chau Au (bk_0219_page_translations).
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0219_page_translations b ON b.id = pt.id SET pt.content = b.content;
