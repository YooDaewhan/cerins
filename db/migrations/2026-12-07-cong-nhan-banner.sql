-- 0122: banner trang Cong Nhan Va Chi Dinh (certificate-status) = anh Canva /images/pages/cong-nhan-chi-dinh.jpg (moi ngon ngu).
--   Sao luu bk_0122_page_translations. Hoan tac: 2026-12-07-cong-nhan-banner-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0122_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'certificate-status';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/pages/cong-nhan-chi-dinh.jpg' WHERE p.slug = 'certificate-status';
SELECT pt.locale, pt.hero_image FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'certificate-status' ORDER BY pt.locale;
