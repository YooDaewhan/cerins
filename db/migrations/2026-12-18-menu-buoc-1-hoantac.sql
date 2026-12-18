-- Hoan tac 0166: tra menu, 5 trang Trung Quoc/An Do va mo ta trang Viet Nam ve nhu truoc (tu bk_0166_*).
SET NAMES utf8mb4;
DELETE mt FROM menu_translations mt JOIN menus m ON m.id = mt.menu_id WHERE m.id NOT IN (SELECT id FROM bk_0166_menus);
DELETE FROM menus WHERE id NOT IN (SELECT id FROM bk_0166_menus);
UPDATE menus m JOIN bk_0166_menus b ON b.id = m.id SET m.parent_id = b.parent_id, m.url = b.url, m.sort_order = b.sort_order, m.is_visible = b.is_visible;
UPDATE pages p JOIN bk_0166_pages b ON b.id = p.id SET p.is_published = b.is_published;
UPDATE page_translations pt JOIN bk_0166_page_translations b ON b.id = pt.id SET pt.meta_description = b.meta_description;
SELECT slug, is_published FROM pages WHERE template = 'certification' AND slug IN ('china','ccc','indiacerti','india-bis-isi','india-bis-crs');
SELECT COUNT(*) AS menu_moi_con_lai FROM menus WHERE id NOT IN (SELECT id FROM bk_0166_menus);
