-- Hoan tac 0193: tra noi dung 2 trang ISE ve bk_0193_page_translations.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0193_page_translations b ON b.id = pt.id SET pt.content = b.content;
SELECT p.slug, pt.locale, (JSON_UNQUOTE(pt.content) LIKE '%cert-photo%') AS con_hinh FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('russia-ise','kazakhstan-ise-k') ORDER BY p.slug, pt.locale;
