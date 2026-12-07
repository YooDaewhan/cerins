-- Hoan tac 0113: tra noi dung + banner 3 trang ve ban sao luu; xoa 11 cau hoi moi; hien lai bai FAQ cu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0113_page_translations b ON b.id = pt.id SET pt.content = b.content, pt.hero_image = b.hero_image;
DELETE FROM posts WHERE board_code = 'faq' AND locale = 'vi' AND slug LIKE 'hop-quy-%';
UPDATE posts p JOIN bk_0113_posts b ON b.id = p.id SET p.is_published = b.is_published;
SELECT slug, is_published, LEFT(title, 50) AS tieu_de FROM posts WHERE board_code = 'faq' AND locale = 'vi';
