-- Hoan tac 0131: tra noi dung trang Lap Ho So Ky Thuat ve bk_0131_page_translations.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0131_page_translations b ON b.id = pt.id SET pt.content = b.content;
