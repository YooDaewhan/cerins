-- 0082: Giam Dinh - anh banner cua 6 ngon ngu (en ko zh ru kk ja) lay giong ban tieng Viet (cang Cat Lai; may moc + Cat Lai).
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0082_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'inspection' AND pt.locale <> 'vi';
UPDATE page_translations pt
  JOIN pages p ON p.id = pt.page_id
  JOIN page_translations v ON v.page_id = pt.page_id AND v.locale = 'vi'
   SET pt.hero_image = v.hero_image
 WHERE p.template = 'inspection' AND pt.locale <> 'vi' AND v.hero_image IS NOT NULL AND v.hero_image <> '';
SELECT p.slug, pt.locale, pt.hero_image FROM page_translations pt JOIN pages p ON p.id = pt.page_id
 WHERE p.template = 'inspection' AND pt.locale IN ('vi','en') ORDER BY p.slug, pt.locale;
