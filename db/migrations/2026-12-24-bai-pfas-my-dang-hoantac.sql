-- Hoan tac 0234b: bai PFAS My tro lai nhap, bai det may tra noi dung cu.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0234b_posts b ON b.id = p.id SET p.content = b.content, p.is_published = b.is_published;
SELECT slug, is_published FROM posts WHERE board_code = 'news' AND locale = 'vi' AND slug IN ('det-may-xuat-khau-yeu-cau-thi-truong', 'pfas-my-6-bang-siet-tu-01-01-2027');
