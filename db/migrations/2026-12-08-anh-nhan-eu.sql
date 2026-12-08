-- 0142b: anh dai dien bai Nhan EU 2027 = anh thu vien Canva (do gia dung), Brian duyet 08/12.
SET NAMES utf8mb4;
UPDATE posts SET thumbnail = '/images/news/nhan-eu-2027-tv.jpg' WHERE board_code = 'news' AND slug = 'nhan-hang-xuat-khau-eu-2027';
SELECT locale, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'nhan-hang-xuat-khau-eu-2027' ORDER BY id;
