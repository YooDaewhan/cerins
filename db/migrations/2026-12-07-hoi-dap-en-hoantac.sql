-- Hoan tac 0115: tra Hoi Dap tieng Anh ve truoc 0115.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0115_posts b ON b.id = p.id SET p.title = b.title, p.summary = b.summary, p.content = b.content, p.is_published = b.is_published, p.category = b.category;
DELETE FROM posts WHERE board_code = 'faq' AND locale = 'en' AND id NOT IN (SELECT id FROM bk_0115_posts);
