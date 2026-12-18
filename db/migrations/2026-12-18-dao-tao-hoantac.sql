-- Hoan tac 0169: xoa trang /training, tra trang consulting/documentation + menu ve ban sao luu bk_0169_*.
SET NAMES utf8mb4;
SET @pid := (SELECT id FROM pages WHERE slug = 'training' AND template = 'simple' LIMIT 1);
DELETE FROM page_translations WHERE page_id = @pid;
DELETE FROM pages WHERE id = @pid;
UPDATE pages p JOIN bk_0169_pages b ON b.id = p.id SET p.is_published = b.is_published;
UPDATE page_translations t JOIN bk_0169_page_translations b ON b.id = t.id SET t.title = b.title, t.subtitle = b.subtitle, t.content = b.content, t.meta_title = b.meta_title, t.meta_description = b.meta_description;
DELETE FROM menu_translations WHERE id NOT IN (SELECT id FROM bk_0169_menu_translations);
DELETE FROM menus WHERE id NOT IN (SELECT id FROM bk_0169_menus);
UPDATE menus m JOIN bk_0169_menus b ON b.id = m.id SET m.parent_id = b.parent_id, m.sort_order = b.sort_order, m.is_visible = b.is_visible;
UPDATE menu_translations t JOIN bk_0169_menu_translations b ON b.id = t.id SET t.label = b.label;
SELECT COUNT(*) AS trang_training_con_lai FROM pages WHERE slug = 'training';
