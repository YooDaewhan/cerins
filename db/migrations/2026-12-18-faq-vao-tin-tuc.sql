-- 0168a: Cau Hoi Thuong Gap vao menu Tin Tuc DANG HIEN (0168 chon nham menu Tin Tuc cu da an).
-- Chay lai nhieu lan khong sao. Sao luu: bk_0168a_menus. Hoan tac: 2026-12-18-faq-vao-tin-tuc-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0168a_menus AS SELECT * FROM menus;
SET @tt := (SELECT parent_id FROM menus WHERE url LIKE '/news?cat=%' AND is_visible = 1 AND parent_id IS NOT NULL LIMIT 1);
SET @fq := (SELECT m.id FROM menus m LEFT JOIN pages p ON p.id = m.page_id WHERE (p.template = 'faq_list' OR m.url LIKE '%/faq') AND m.parent_id IS NOT NULL ORDER BY m.id LIMIT 1);
SELECT @tt AS tin_tuc_dang_hien, @fq AS menu_faq, (SELECT parent_id FROM menus WHERE id = @fq) AS cha_hien_tai;
SET @mx := (SELECT MAX(sort_order) FROM menus WHERE parent_id = @tt AND id <> @fq);
UPDATE menus SET parent_id = @tt, sort_order = @mx + 1, is_visible = 1 WHERE id = @fq AND @tt IS NOT NULL;
SELECT m.sort_order, mt.label FROM menus m JOIN menu_translations mt ON mt.menu_id = m.id AND mt.locale = 'vi' WHERE m.parent_id = @tt AND m.is_visible = 1 ORDER BY m.sort_order;
