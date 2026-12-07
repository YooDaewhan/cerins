-- Hoan tac 0100: tra noi dung 3 trang Dich Vu (Lap Ho So, Quan Ly Du An, Logistics) ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0100_page_translations b ON b.id = pt.id SET pt.content = b.content;
SELECT p.slug, pt.locale, LEFT(JSON_UNQUOTE(pt.content), 40) AS dau FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'services' AND p.slug IN ('documentation','project-management-custom-brokerage','logistics-customs-brokerage') ORDER BY p.slug, pt.locale;
