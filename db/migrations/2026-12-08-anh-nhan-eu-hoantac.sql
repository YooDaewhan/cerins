-- Hoan tac 0142b: tra lai anh cu.
SET NAMES utf8mb4;
UPDATE posts SET thumbnail = '/images/news/eu-may-moc.jpg' WHERE board_code = 'news' AND slug = 'nhan-hang-xuat-khau-eu-2027';
SELECT locale, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'nhan-hang-xuat-khau-eu-2027' ORDER BY id;
