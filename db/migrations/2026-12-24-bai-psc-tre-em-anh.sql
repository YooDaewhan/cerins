-- 0233c: anh dai dien bai PSC tre em (anh that Brian chup, cat ngang lay hang thu bong, bo chu FOX va nhan giay). Hoan tac: -hoantac.sql
SET NAMES utf8mb4;
UPDATE posts SET thumbnail = '/images/news/psc-toys.jpg' WHERE board_code = 'news' AND slug = 'do-choi-xuat-nhat-dau-psc-tre-em-duoi-3-tuoi';
SELECT locale, is_published, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'do-choi-xuat-nhat-dau-psc-tre-em-duoi-3-tuoi';
