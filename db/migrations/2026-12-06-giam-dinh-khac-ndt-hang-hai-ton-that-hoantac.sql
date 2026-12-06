-- Hoan tac 0095: tra noi dung 3 trang Giam Dinh Khac ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0095_page_translations b ON b.id = pt.id SET pt.content = b.content;
