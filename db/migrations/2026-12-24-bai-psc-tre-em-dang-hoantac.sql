-- Hoan tac 0233b: bai PSC tro lai nhap, bai do choi 14 thi truong tra noi dung cu.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0233b_posts b ON b.id = p.id SET p.content = b.content, p.is_published = b.is_published;
SELECT slug, is_published FROM posts WHERE board_code = 'news' AND locale = 'vi' AND slug IN ('an-toan-do-choi-14-thi-truong', 'do-choi-xuat-nhat-dau-psc-tre-em-duoi-3-tuoi');
