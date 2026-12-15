-- 0156: banner 4 trang Chung Nhan Uzbekistan / GOST UZ / Turkmenistan / TDS = anh LIBRARY/Hinh website (Brian duyet 15/12/2026), 7 ngon ngu.
--   uzbekistan = Registan dem, uzbekistan-gust-uz = Registan ngay, turkmenistan = lang Merv, turkmenistan-tds = Ashgabat.
--   Sao luu: bk_0156_page_translations. Hoan tac: 2026-12-15-banner-uz-tm-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0156_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('uzbekistan','uzbekistan-gust-uz','turkmenistan','turkmenistan-tds');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/uzbekistan-registan-dem.jpg' WHERE p.template = 'certification' AND p.slug = 'uzbekistan';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/uzbekistan-registan.jpg' WHERE p.template = 'certification' AND p.slug = 'uzbekistan-gust-uz';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/turkmenistan-merv.jpg' WHERE p.template = 'certification' AND p.slug = 'turkmenistan';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/turkmenistan-ashgabat.jpg' WHERE p.template = 'certification' AND p.slug = 'turkmenistan-tds';
SELECT p.slug, pt.locale, pt.hero_image FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('uzbekistan','uzbekistan-gust-uz','turkmenistan','turkmenistan-tds') ORDER BY p.slug, pt.locale;
