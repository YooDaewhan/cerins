-- Hoan tac 0101: tra noi dung + phu de trang Tu Van ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0101_page_translations b ON b.id = pt.id SET pt.content = b.content, pt.subtitle = b.subtitle;
SELECT pt.locale, pt.subtitle, LEFT(JSON_UNQUOTE(pt.content), 40) AS dau FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'simple' AND p.slug = 'consulting' ORDER BY pt.locale;
