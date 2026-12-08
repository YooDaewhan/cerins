-- Hoan tac 0130: tra noi dung 2 trang tong quan Uzbekistan / Turkmenistan ve bk_0130_page_translations.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0130_page_translations b ON b.id = pt.id SET pt.content = b.content;
SELECT p.slug, pt.locale, LEFT(pt.content, 60) AS dau FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('uzbekistan','turkmenistan') AND p.parent_id IS NULL ORDER BY p.slug, pt.locale;
