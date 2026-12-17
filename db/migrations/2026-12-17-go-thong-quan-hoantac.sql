-- Hoan tac 0162 muc 7 (go thong quan): tra lai pages, menus, page_translations, posts tu bk_0162b_*.
SET NAMES utf8mb4;
UPDATE pages p JOIN bk_0162b_pages b ON b.id = p.id SET p.slug = b.slug, p.is_published = b.is_published;
UPDATE menus m JOIN bk_0162b_menus b ON b.id = m.id SET m.url = b.url, m.is_visible = b.is_visible;
UPDATE page_translations pt JOIN bk_0162b_page_translations b ON b.id = pt.id SET pt.content = b.content;
UPDATE posts t JOIN bk_0162b_posts b ON b.id = t.id SET t.content = b.content;
SELECT id, slug, is_published FROM pages WHERE slug IN ('logistics-customs-brokerage','project-management-custom-brokerage','project-management');
