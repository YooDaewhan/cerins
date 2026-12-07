-- Hoan tac 0107: tra noi dung trang Chau Au va Quan Ly Du An ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0107_page_translations b ON b.id = pt.id SET pt.content = b.content;
