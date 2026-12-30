-- Hoan tac 0259: xoa muc menu /tools, tra thu tu menu va link trong bai.
SET NAMES utf8mb4;
DELETE t FROM menu_translations t JOIN menus m ON m.id = t.menu_id WHERE m.url = '/tools';
DELETE FROM menus WHERE url = '/tools';
UPDATE menus m JOIN bk_0259_menus b ON b.id = m.id SET m.sort_order = b.sort_order;
UPDATE posts p JOIN bk_0259_posts b ON b.id = p.id SET p.content = b.content;
SELECT COUNT(*) AS con_menu_tools FROM menus WHERE url = '/tools';
