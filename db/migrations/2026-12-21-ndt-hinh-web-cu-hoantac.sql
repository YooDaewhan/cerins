-- Hoan tac 0192: tra noi dung trang NDT ve bk_0192_page_translations.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0192_page_translations b ON b.id = pt.id SET pt.content = b.content;
SELECT pt.locale, (JSON_UNQUOTE(pt.content) LIKE '%ndt-ut-dai%') AS con_hinh FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'inspection' AND p.slug = 'ndt' ORDER BY pt.locale;
