-- 0162 muc 7 (Brian 17/12/2026): go dich vu thong quan khoi web.
--   (1) an trang Logistics Va Dai Ly Hai Quan (services/logistics-customs-brokerage) + muc menu/chan trang tro toi trang do (moi ngon ngu);
--       proxy.ts chuyen 301 -> /services/documentation.
--   (2) doi slug Quan Ly Du An project-management-custom-brokerage -> project-management (menu tu theo slug);
--       proxy.ts chuyen 301 tu duong dan cu; thay link cu trong noi dung trang, bai viet, menu.url.
--   (3) trang Quan Ly Du An bo chu "thong quan" (KO/EN/VI).
--   Sao luu: bk_0162b_pages, bk_0162b_menus, bk_0162b_page_translations, bk_0162b_posts. Hoan tac: 2026-12-17-go-thong-quan-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0162b_pages AS SELECT * FROM pages WHERE slug IN ('logistics-customs-brokerage','project-management-custom-brokerage','project-management');
CREATE TABLE IF NOT EXISTS bk_0162b_menus AS SELECT m.* FROM menus m LEFT JOIN pages p ON p.id = m.page_id
  WHERE p.slug IN ('logistics-customs-brokerage','project-management-custom-brokerage') OR m.url LIKE '%logistics-customs-brokerage%' OR m.url LIKE '%project-management-custom-brokerage%';
CREATE TABLE IF NOT EXISTS bk_0162b_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id
  WHERE p.slug = 'project-management-custom-brokerage' OR pt.content LIKE '%project-management-custom-brokerage%' OR pt.content LIKE '%logistics-customs-brokerage%';
CREATE TABLE IF NOT EXISTS bk_0162b_posts AS SELECT * FROM posts WHERE content LIKE '%project-management-custom-brokerage%' OR content LIKE '%logistics-customs-brokerage%';

-- (1) an trang Logistics + menu
UPDATE pages SET is_published = 0 WHERE template = 'services' AND slug = 'logistics-customs-brokerage';
UPDATE menus m LEFT JOIN pages p ON p.id = m.page_id SET m.is_visible = 0
  WHERE p.slug = 'logistics-customs-brokerage' OR m.url LIKE '%logistics-customs-brokerage%';

-- (2) doi slug Quan Ly Du An (chi khi chua co trang nao ten project-management)
UPDATE pages SET slug = 'project-management'
  WHERE template = 'services' AND slug = 'project-management-custom-brokerage'
    AND NOT EXISTS (SELECT 1 FROM (SELECT id FROM pages WHERE slug = 'project-management') x);
UPDATE menus SET url = REPLACE(url, '/services/project-management-custom-brokerage', '/services/project-management') WHERE url LIKE '%project-management-custom-brokerage%';
UPDATE page_translations SET content = REPLACE(content, '/services/project-management-custom-brokerage', '/services/project-management') WHERE content LIKE '%project-management-custom-brokerage%';
UPDATE posts SET content = REPLACE(content, '/services/project-management-custom-brokerage', '/services/project-management') WHERE content LIKE '%project-management-custom-brokerage%';
-- link toi trang Logistics da an -> trang Lap Ho So Ky Thuat (giong chuyen 301)
UPDATE page_translations SET content = REPLACE(content, '/services/logistics-customs-brokerage', '/services/documentation') WHERE content LIKE '%logistics-customs-brokerage%';
UPDATE posts SET content = REPLACE(content, '/services/logistics-customs-brokerage', '/services/documentation') WHERE content LIKE '%logistics-customs-brokerage%';

-- (3) noi dung Quan Ly Du An bo "thong quan"
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(JSON_UNQUOTE(pt.content), '납품, 통관 또는 시운전 전에', '납품 또는 시운전 전에'))
  WHERE p.template = 'services' AND p.slug = 'project-management' AND pt.locale = 'ko' AND JSON_TYPE(pt.content) = 'STRING';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(JSON_UNQUOTE(pt.content), 'before delivery, customs clearance or commissioning', 'before delivery or commissioning'))
  WHERE p.template = 'services' AND p.slug = 'project-management' AND pt.locale = 'en' AND JSON_TYPE(pt.content) = 'STRING';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(JSON_UNQUOTE(pt.content), 'trước khi giao hàng, thông quan hoặc đưa vào vận hành', 'trước khi giao hàng hoặc đưa vào vận hành'))
  WHERE p.template = 'services' AND p.slug = 'project-management' AND pt.locale = 'vi' AND JSON_TYPE(pt.content) = 'STRING';

-- Kiem tra: logistics is_published = 0; project-management co 1 dong; menu logistics an; 0 link cu
SELECT id, slug, is_published FROM pages WHERE slug IN ('logistics-customs-brokerage','project-management-custom-brokerage','project-management');
SELECT m.id, p.slug, m.url, m.is_visible FROM menus m LEFT JOIN pages p ON p.id = m.page_id WHERE p.slug IN ('logistics-customs-brokerage','project-management') OR m.url LIKE '%brokerage%' OR m.url LIKE '%project-management%';
SELECT (SELECT COUNT(*) FROM page_translations WHERE content LIKE '%custom-brokerage%' OR content LIKE '%logistics-customs%') AS link_cu_trang,
       (SELECT COUNT(*) FROM posts WHERE content LIKE '%custom-brokerage%' OR content LIKE '%logistics-customs%') AS link_cu_bai,
       (SELECT COUNT(*) FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'project-management' AND pt.locale IN ('ko','en','vi')
          AND (pt.content LIKE '%통관%' OR pt.content LIKE '%customs%' OR pt.content LIKE '%thông quan%')) AS qlda_con_thong_quan;
