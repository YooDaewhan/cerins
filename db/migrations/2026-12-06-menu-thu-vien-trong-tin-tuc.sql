-- 0087: them muc Thu Vien (/library) vao cuoi menu Tin Tuc, 7 ngon ngu. Chay lai nhieu lan khong sao.
-- Hoan tac: file -hoantac.sql xoa theo url '/library'.
SET NAMES utf8mb4;
SET @news := (SELECT parent_id FROM menus WHERE url LIKE '/news?cat=%' AND parent_id IS NOT NULL LIMIT 1);
SELECT @news AS menu_tin_tuc;
SET @sort := (SELECT COALESCE(MAX(sort_order), 0) + 1 FROM menus WHERE parent_id = @news);
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @news, NULL, '/library', NULL, @sort, 1 FROM DUAL
  WHERE @news IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/library');
SET @m := (SELECT id FROM menus WHERE url = '/library' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m, 'vi', 'Thư Viện' FROM DUAL
  WHERE @m IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m, 'en', 'Library' FROM DUAL
  WHERE @m IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m, 'ko', '자료실' FROM DUAL
  WHERE @m IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m, 'zh', '资料库' FROM DUAL
  WHERE @m IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m, 'ru', 'Медиатека' FROM DUAL
  WHERE @m IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m, 'kk', 'Медиатека' FROM DUAL
  WHERE @m IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m, 'ja', 'ライブラリー' FROM DUAL
  WHERE @m IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m AND locale = 'ja');
SELECT m.id, m.parent_id, m.sort_order, t.locale, t.label FROM menus m JOIN menu_translations t ON t.menu_id = m.id WHERE m.url = '/library';
