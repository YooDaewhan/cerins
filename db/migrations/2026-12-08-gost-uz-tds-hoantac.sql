-- Hoan tac 0129: tra noi dung 2 trang GOST UZ / TDS ve bk_0129_page_translations; xoa dong ngon ngu da them moi.
SET NAMES utf8mb4;
DELETE pt FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('uzbekistan-gust-uz','turkmenistan-tds') AND NOT EXISTS (SELECT 1 FROM bk_0129_page_translations b WHERE b.id = pt.id);
UPDATE page_translations pt JOIN bk_0129_page_translations b ON b.id = pt.id SET pt.content = b.content;
SELECT p.slug, pt.locale, LEFT(JSON_UNQUOTE(pt.content), 60) AS dau FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('uzbekistan-gust-uz','turkmenistan-tds') ORDER BY p.slug, pt.locale;
