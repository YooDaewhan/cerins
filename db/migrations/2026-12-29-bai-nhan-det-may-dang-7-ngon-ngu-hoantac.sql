-- Hoan tac 0251b: xoa 6 ngon ngu moi, tra bai VI ve nhap.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('nhan-det-may-xuat-khau-my-eu-anh-nhat-canada') AND p.id NOT IN (SELECT id FROM bk_0251b_posts);
UPDATE posts p JOIN bk_0251b_posts b ON b.id = p.id SET p.is_published = b.is_published;
SELECT slug, locale, is_published FROM posts WHERE board_code = 'news' AND slug IN ('nhan-det-may-xuat-khau-my-eu-anh-nhat-canada') ORDER BY slug, locale;
