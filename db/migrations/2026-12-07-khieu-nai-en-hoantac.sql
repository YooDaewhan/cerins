-- Hoan tac 0114: tra noi dung Khieu Nai EN, banner Tra Cuu, linh vuc Hoi Dap ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0114_page_translations b ON b.id = pt.id SET pt.content = b.content, pt.hero_image = b.hero_image;
UPDATE posts p JOIN bk_0114_posts b ON b.id = p.id SET p.category = b.category;
DELETE FROM posts WHERE board_code = 'faq' AND ((locale = 'en' AND (slug IN ('3', '4', '5', '6', '7') OR slug LIKE 'hop-quy-%')) OR (locale = 'vi' AND slug = '3')) AND id NOT IN (SELECT id FROM bk_0114_posts);
