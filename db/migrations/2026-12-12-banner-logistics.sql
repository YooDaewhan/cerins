-- 0150: banner trang Logistics Va Dai Ly Hai Quan (services/logistics-customs-brokerage) = hinh 9 thu muc Logistics
--   -> /images/services/logistics-banner.jpg (moi ngon ngu). Sao luu bk_0150_page_translations.
--   Hoan tac: 2026-12-12-banner-logistics-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0150_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'logistics-customs-brokerage';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/services/logistics-banner.jpg' WHERE p.slug = 'logistics-customs-brokerage';
SELECT pt.locale, pt.hero_image FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'logistics-customs-brokerage' ORDER BY pt.locale;
