-- 0259 (Brian 30/12): Cong Cu Tra Cuu.
--  1) Menu Tin Tuc: them muc "/tools" ngay sau Thu Vien (VI "Cong Cu Tra Cuu", EN "Compliance Tools"; ngon ngu khac an bang LOCALE_ONLY_PAGES).
--  2) Bai CBAM mau bao cao, EUDR (vi, en) va bai CBAM tinh chi phi (vi, nhap): link "Mo cong cu o trang rieng" tro sang trang cong cu /[vi|en]/tools/<slug>
--     (cung tab). Khung cong cu nhung trong bai giu nguyen. Ngon ngu khac giu link file cong cu.
--  Sao luu: bk_0259_menus, bk_0259_posts. Hoan tac: -hoantac.sql. Chay lai nhieu lan khong sao.
SET NAMES utf8mb4;
SET @news := (SELECT parent_id FROM menus WHERE url LIKE '/news?cat=%' AND parent_id IS NOT NULL LIMIT 1);
SET @lib := (SELECT sort_order FROM menus WHERE url = '/library' AND parent_id = @news LIMIT 1);
SELECT @news AS menu_tin_tuc, @lib AS thu_tu_thu_vien;
CREATE TABLE IF NOT EXISTS bk_0259_menus AS SELECT id, sort_order FROM menus WHERE parent_id = @news;
CREATE TABLE IF NOT EXISTS bk_0259_posts AS SELECT id, slug, locale, content FROM posts WHERE board_code = 'news'
  AND slug IN ('cbam-mau-bao-cao-phat-thai-moi-2026', 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026', 'cbam-tinh-chi-phi-gia-tri-mac-dinh') AND locale IN ('vi', 'en');
-- 1) menu
SET @has := (SELECT COUNT(*) FROM menus WHERE url = '/tools');
UPDATE menus SET sort_order = sort_order + 1 WHERE parent_id = @news AND sort_order > @lib AND @has = 0;
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @news, NULL, '/tools', NULL, @lib + 1, 1 FROM DUAL
  WHERE @news IS NOT NULL AND @lib IS NOT NULL AND @has = 0;
SET @m := (SELECT id FROM menus WHERE url = '/tools' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m, 'vi', 'Công Cụ Tra Cứu' FROM DUAL
  WHERE @m IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m, 'en', 'Compliance Tools' FROM DUAL
  WHERE @m IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m AND locale = 'en');
-- 2) link trong bai
UPDATE posts SET content = REPLACE(content, '<a href="/tools/cbam/cong-cu-cbam.html?lang=vi" target="_blank" rel="noopener noreferrer">', '<a href="/vi/tools/cbam" target="_self" rel="noopener noreferrer">') WHERE board_code = 'news' AND slug = 'cbam-mau-bao-cao-phat-thai-moi-2026' AND locale = 'vi';
UPDATE posts SET content = REPLACE(content, '<a href="/tools/cbam/cong-cu-cbam.html?lang=en" target="_blank" rel="noopener noreferrer">', '<a href="/en/tools/cbam" target="_self" rel="noopener noreferrer">') WHERE board_code = 'news' AND slug = 'cbam-mau-bao-cao-phat-thai-moi-2026' AND locale = 'en';
UPDATE posts SET content = REPLACE(content, '<a href="/tools/eudr/cong-cu-eudr.html?lang=vi" target="_blank" rel="noopener noreferrer">', '<a href="/vi/tools/eudr" target="_self" rel="noopener noreferrer">') WHERE board_code = 'news' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026' AND locale = 'vi';
UPDATE posts SET content = REPLACE(content, '<a href="/tools/eudr/cong-cu-eudr.html?lang=en" target="_blank" rel="noopener noreferrer">', '<a href="/en/tools/eudr" target="_self" rel="noopener noreferrer">') WHERE board_code = 'news' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026' AND locale = 'en';
UPDATE posts SET content = REPLACE(content, '<a href="/tools/cbam/cong-cu-chi-phi-cbam.html?lang=vi" target="_blank" rel="noopener noreferrer">', '<a href="/vi/tools/cbam-chi-phi" target="_self" rel="noopener noreferrer">') WHERE board_code = 'news' AND slug = 'cbam-tinh-chi-phi-gia-tri-mac-dinh' AND locale = 'vi';
-- Kiem tra: menu (mong doi Thu Vien, Cong Cu Tra Cuu, Cau Hoi Thuong Gap lien nhau); link (mong doi 5 dong link_moi = 1)
SELECT m.id, m.sort_order, m.url, t.locale, t.label FROM menus m LEFT JOIN menu_translations t ON t.menu_id = m.id AND t.locale IN ('vi', 'en') WHERE m.parent_id = @news ORDER BY m.sort_order, t.locale;
SELECT slug, locale, LOCATE('/tools/', content) > 0 AND (LOCATE('href="/vi/tools/', content) > 0 OR LOCATE('href="/en/tools/', content) > 0) AS link_moi FROM posts WHERE board_code = 'news'
  AND slug IN ('cbam-mau-bao-cao-phat-thai-moi-2026', 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026', 'cbam-tinh-chi-phi-gia-tri-mac-dinh') AND locale IN ('vi', 'en') ORDER BY slug, locale;
