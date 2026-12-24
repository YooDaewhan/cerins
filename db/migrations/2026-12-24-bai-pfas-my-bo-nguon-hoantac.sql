-- Hoan tac 0234c: tra noi dung bai PFAS My ve ban co 9 nguon.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0234c_posts b ON b.id = p.id SET p.content = b.content;
