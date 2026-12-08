-- 0132: banner 2 trang Giam Dinh phe lieu (Viet Nam, An Do PSIC): hien anh cang truoc, anh phe lieu sau va lam mo nhe (*-mo.jpg). Brian duyet 08/12/2026.
--   Sao luu: bk_0132_page_translations. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0132_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'inspection' AND p.slug IN ('vietnam-scrap-import','psic');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/inspection-haiphong-port.jpg|/images/hero/inspection-scrap-mo.jpg'
 WHERE p.template = 'inspection' AND p.slug = 'vietnam-scrap-import';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/inspection-chennai-port.jpg|/images/hero/inspection-scrap-india-mo.jpg'
 WHERE p.template = 'inspection' AND p.slug = 'psic';
-- Kiem tra: moi trang 7 dong, anh dau la cang
SELECT p.slug, pt.locale, pt.hero_image FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'inspection' AND p.slug IN ('vietnam-scrap-import','psic') ORDER BY p.slug, pt.locale;
