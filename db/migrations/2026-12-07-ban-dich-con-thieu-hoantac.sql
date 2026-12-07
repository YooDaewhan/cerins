-- Hoan tac 0116: tra trang va Hoi Dap EN/RU ve truoc 0116.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0116_page_translations b ON b.id = pt.id SET pt.title = b.title, pt.subtitle = b.subtitle, pt.content = b.content, pt.meta_title = b.meta_title, pt.meta_description = b.meta_description;
UPDATE posts p JOIN bk_0116_posts b ON b.id = p.id SET p.title = b.title, p.summary = b.summary, p.content = b.content, p.is_published = b.is_published, p.category = b.category;
DELETE FROM posts WHERE board_code = 'faq' AND locale IN ('en', 'ru') AND id NOT IN (SELECT id FROM bk_0116_posts);
