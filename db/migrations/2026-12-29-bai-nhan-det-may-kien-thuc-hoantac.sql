-- Hoan tac 0251a: tra bai nhan det may ve Tin Tuc.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0251a_posts b ON b.id = p.id SET p.category = b.category, p.kind = b.kind, p.topics = b.topics;
SELECT locale, category, kind FROM posts WHERE board_code = 'news' AND slug = 'nhan-det-may-xuat-khau-my-eu-anh-nhat-canada';
