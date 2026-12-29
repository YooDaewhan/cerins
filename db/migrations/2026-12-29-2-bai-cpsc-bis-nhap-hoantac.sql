-- Hoan tac 0250: xoa cac dong moi them, tra noi dung cu cho dong da co.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('cpsc-efiling-chung-nhan-dien-tu-hang-di-my-08-01-2027', 'an-do-bis-120-do-dien-gia-dung-qco-2026') AND p.id NOT IN (SELECT id FROM bk_0250_posts);
UPDATE posts p JOIN bk_0250_posts b ON b.id = p.id SET p.title = b.title, p.summary = b.summary, p.content = b.content, p.thumbnail = b.thumbnail, p.category = b.category, p.market = b.market, p.cta = b.cta;
DELETE FROM post_industries WHERE board_code = 'news' AND slug IN ('cpsc-efiling-chung-nhan-dien-tu-hang-di-my-08-01-2027', 'an-do-bis-120-do-dien-gia-dung-qco-2026') AND slug NOT IN (SELECT slug FROM bk_0250_ind);
SELECT slug, locale, id, is_published FROM posts WHERE board_code = 'news' AND slug IN ('cpsc-efiling-chung-nhan-dien-tu-hang-di-my-08-01-2027', 'an-do-bis-120-do-dien-gia-dung-qco-2026');
