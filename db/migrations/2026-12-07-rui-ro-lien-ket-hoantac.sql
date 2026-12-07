-- Hoan tac 0119: tra noi dung bai hang rui ro (content, cta) va trang Viet Nam, Dau CR ve ban sao luu bk_0119_*.
SET NAMES utf8mb4;
UPDATE posts t JOIN bk_0119_posts b ON b.id = t.id SET t.content = b.content, t.cta = b.cta;
UPDATE page_translations t JOIN bk_0119_page_translations b ON b.page_id = t.page_id AND b.locale = t.locale SET t.content = b.content;
SELECT p.slug, pt.locale, INSTR(JSON_UNQUOTE(pt.content), '/news/hang-rui-ro-trung-binh-rui-ro-cao-2026') > 0 AS con_lien_ket FROM page_translations pt JOIN pages p ON p.id = pt.page_id
 WHERE p.template = 'certification' AND p.slug IN ('vietnam', 'vietnam-cr') ORDER BY p.slug, pt.locale;
