-- Hoan tac 0244: tra noi dung cac bai ve ban truoc khi bo ghi chu (tu bk_0244_posts).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0244_posts b ON b.id = p.id SET p.content = b.content;
SELECT COUNT(*) AS so_bai_da_tra_ve FROM posts p JOIN bk_0244_posts b ON b.id = p.id WHERE p.content = b.content;
