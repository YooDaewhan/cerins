-- Hoan tac 0092/0093: tra noi dung 9 trang Giam Dinh Thuong Mai va menu ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0092_page_translations b ON b.id = pt.id SET pt.content = b.content;
UPDATE menus m JOIN bk_0092_menus b ON b.id = m.id SET m.is_visible = b.is_visible;
