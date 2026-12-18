-- 0168b: Cau Hoi Thuong Gap vao menu Tin Tuc (0168a khong chuyen duoc). Lay dung muc con lai duoi menu Ho Tro da an.
-- Chay lai nhieu lan khong sao. Sao luu: bk_0168b_menus. Hoan tac: 2026-12-18-faq-vao-tin-tuc-b-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0168b_menus AS SELECT * FROM menus;
-- tra lai neu 0168a da chuyen nham muc khac
CREATE TABLE IF NOT EXISTS bk_0168a_menus AS SELECT * FROM menus;
UPDATE menus m JOIN bk_0168a_menus b ON b.id = m.id SET m.parent_id = b.parent_id, m.sort_order = b.sort_order, m.is_visible = b.is_visible
  WHERE NOT (m.parent_id <=> b.parent_id AND m.sort_order = b.sort_order AND m.is_visible = b.is_visible);
SET @cvp := (SELECT id FROM pages WHERE slug = 'certificate-verification' LIMIT 1);
SET @ht := (SELECT parent_id FROM bk_0168_menus WHERE page_id = @cvp AND parent_id IS NOT NULL LIMIT 1);
SET @tt := (SELECT parent_id FROM menus WHERE url = '/news?cat=knowledge' AND parent_id IS NOT NULL LIMIT 1);
SELECT @ht AS ho_tro_an, @tt AS tin_tuc;
SELECT m.id, m.page_id, m.url, m.is_visible, mt.label FROM menus m LEFT JOIN menu_translations mt ON mt.menu_id = m.id AND mt.locale = 'vi' WHERE m.parent_id = @ht;
SET @fq := (SELECT id FROM menus WHERE parent_id = @ht ORDER BY sort_order LIMIT 1);
SET @mx := (SELECT MAX(sort_order) FROM menus WHERE parent_id = @tt);
UPDATE menus SET parent_id = @tt, sort_order = @mx + 1, is_visible = 1 WHERE id = @fq AND @tt IS NOT NULL;
SELECT m.sort_order, m.is_visible, mt.label FROM menus m JOIN menu_translations mt ON mt.menu_id = m.id AND mt.locale = 'vi' WHERE m.parent_id = @tt ORDER BY m.sort_order;
