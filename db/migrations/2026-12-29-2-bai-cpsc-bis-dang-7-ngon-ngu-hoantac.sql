-- Hoan tac 0250b: xoa 6 ngon ngu moi, tra 2 bai VI ve nhap.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('cpsc-efiling-chung-nhan-dien-tu-hang-di-my-08-01-2027', 'an-do-bis-120-do-dien-gia-dung-qco-2026') AND p.id NOT IN (SELECT id FROM bk_0250b_posts);
UPDATE posts p JOIN bk_0250b_posts b ON b.id = p.id SET p.is_published = b.is_published;
SELECT slug, locale, is_published FROM posts WHERE board_code = 'news' AND slug IN ('cpsc-efiling-chung-nhan-dien-tu-hang-di-my-08-01-2027', 'an-do-bis-120-do-dien-gia-dung-qco-2026') ORDER BY slug, locale;
