-- 0127: trang Tu Van Dau CE (cemark): banner anh co EU (Brian duyet 07-08/12/2026), banner cao hon (code: TALL_HERO_ITEMS).
--   Sao luu: bk_0127_page_translations. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0127_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'cemark';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/ce-eu-flags.jpg' WHERE p.template = 'certification' AND p.slug = 'cemark';
SELECT pt.locale, pt.hero_image FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'cemark' ORDER BY pt.locale;
