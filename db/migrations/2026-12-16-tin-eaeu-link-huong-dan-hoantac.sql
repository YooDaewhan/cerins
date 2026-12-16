-- Hoan tac 0159a: tra noi dung tin truoc khi them link.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0159a_posts b ON b.id = p.id SET p.content = b.content;
SELECT locale, (content LIKE '%eac-huong-dan%') AS co_link FROM posts WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-2027';
