-- Hoan tac 0158a: xoa 6 ban dich, tra noi dung vi cu.
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-2027' AND locale <> 'vi';
UPDATE posts p JOIN bk_0158_posts b ON b.id = p.id SET p.content = b.content;
SELECT locale, id FROM posts WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-2027';
