-- 0089: anh banner moi cho 4 trang Giam Dinh (moi ngon ngu), anh trong public/images/hero/:
--   psic: phe lieu + cang Chennai | ce: CEC 1-2 + may cu An Do | supplier-audit-fat: 6 anh | pre-shipment-inspection: 3 anh.
-- Sao luu bang bk_0089_page_translations. Hoan tac: file -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0089_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id
   WHERE p.template = 'inspection' AND p.slug IN ('psic','ce','supplier-audit-fat','pre-shipment-inspection');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/inspection-scrap-india.jpg|/images/hero/inspection-chennai-port.jpg'
 WHERE p.template = 'inspection' AND p.slug = 'psic';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/inspection-cec-1.jpg|/images/hero/inspection-cec-2.jpg|/images/hero/inspection-used-machines-india.jpg'
 WHERE p.template = 'inspection' AND p.slug = 'ce';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/inspection-supplier-audit.jpg|/images/hero/inspection-fat-1.jpg|/images/hero/inspection-fat-2.jpg|/images/hero/inspection-factory-audit-1.jpg|/images/hero/inspection-factory-audit-2.jpg|/images/hero/inspection-factory-audit-3.jpg'
 WHERE p.template = 'inspection' AND p.slug = 'supplier-audit-fat';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/inspection-pre-shipment-1.jpg|/images/hero/inspection-pre-shipment-2.jpg|/images/hero/inspection-pre-shipment-3.jpg'
 WHERE p.template = 'inspection' AND p.slug = 'pre-shipment-inspection';
SELECT p.slug, pt.locale, LEFT(pt.hero_image, 70) AS anh FROM page_translations pt JOIN pages p ON p.id = pt.page_id
 WHERE p.template = 'inspection' AND p.slug IN ('psic','ce','supplier-audit-fat','pre-shipment-inspection') ORDER BY p.slug, pt.locale;
