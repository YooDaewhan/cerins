-- 0214 (Brian 22/12/2026, Dot 2 muc 4 chon (a)): an 3 trang Chau Au gan nhu trong:
--   eu-technical-file, eu-notified-body -> 301 /certification/europe; eu-ce-training -> 301 /training (proxy.ts MOVED_PAGES).
--   An trang (is_published = 0) + an muc menu tro toi 3 trang (trang chu, menu, danh sach con trang Chau Au tu mat theo is_published).
--   Chay lai nhieu lan khong sao. Sao luu: bk_0214_menus, bk_0214_pages. Hoan tac: -hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0214_menus AS SELECT * FROM menus;
CREATE TABLE IF NOT EXISTS bk_0214_pages AS SELECT * FROM pages WHERE template = 'certification' AND slug IN ('eu-technical-file','eu-notified-body','eu-ce-training');

UPDATE pages SET is_published = 0 WHERE template = 'certification' AND slug IN ('eu-technical-file','eu-notified-body','eu-ce-training');
UPDATE menus m LEFT JOIN pages p ON p.id = m.page_id SET m.is_visible = 0
  WHERE (p.template = 'certification' AND p.slug IN ('eu-technical-file','eu-notified-body','eu-ce-training'))
     OR m.url REGEXP '/certification/europe/eu-(technical-file|notified-body|ce-training)([/#?]|$)';

-- Kiem tra: 3 trang is_published = 0; cac muc menu is_visible = 0
SELECT id, slug, is_published FROM pages WHERE template = 'certification' AND slug IN ('eu-technical-file','eu-notified-body','eu-ce-training');
SELECT m.id, m.parent_id, m.url, p.slug, m.is_visible FROM menus m LEFT JOIN pages p ON p.id = m.page_id
  WHERE p.slug IN ('eu-technical-file','eu-notified-body','eu-ce-training') OR m.url REGEXP 'eu-(technical-file|notified-body|ce-training)';
