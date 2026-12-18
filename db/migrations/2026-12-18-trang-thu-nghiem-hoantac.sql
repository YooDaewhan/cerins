-- Hoan tac 0168: xoa trang /testing, tra menu + chu menu ve ban sao luu bk_0168_*.
SET NAMES utf8mb4;
SET @pid := (SELECT id FROM pages WHERE slug = 'testing' AND template = 'simple' LIMIT 1);
DELETE FROM page_translations WHERE page_id = @pid;
DELETE FROM pages WHERE id = @pid;
DELETE mt FROM menu_translations mt WHERE mt.id NOT IN (SELECT id FROM bk_0168_menu_translations);
DELETE FROM menus WHERE id NOT IN (SELECT id FROM bk_0168_menus);
UPDATE menus m JOIN bk_0168_menus b ON b.id = m.id SET m.parent_id = b.parent_id, m.url = b.url, m.sort_order = b.sort_order, m.is_visible = b.is_visible;
UPDATE menu_translations t JOIN bk_0168_menu_translations b ON b.id = t.id SET t.label = b.label;
SELECT COUNT(*) AS trang_testing_con_lai FROM pages WHERE slug = 'testing';
SELECT COUNT(*) AS menu_moi_con_lai FROM menus WHERE id NOT IN (SELECT id FROM bk_0168_menus);
