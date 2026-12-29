-- Hoan tac 0251: xoa cac dong moi them, tra noi dung cu cho dong da co.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('nhan-det-may-xuat-khau-my-eu-anh-nhat-canada') AND p.id NOT IN (SELECT id FROM bk_0251_posts);
UPDATE posts p JOIN bk_0251_posts b ON b.id = p.id SET p.title = b.title, p.summary = b.summary, p.content = b.content, p.thumbnail = b.thumbnail, p.category = b.category, p.market = b.market, p.cta = b.cta;
DELETE FROM post_industries WHERE board_code = 'news' AND slug IN ('nhan-det-may-xuat-khau-my-eu-anh-nhat-canada') AND slug NOT IN (SELECT slug FROM bk_0251_ind);
SELECT slug, locale, id, is_published FROM posts WHERE board_code = 'news' AND slug IN ('nhan-det-may-xuat-khau-my-eu-anh-nhat-canada');
