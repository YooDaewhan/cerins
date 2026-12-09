-- 0145a: anh dai dien moi cho bai Ma tran phuong phap thu det may (Brian 09/12, anh ShareX). Sao luu thumbnail cu: bk_0145a_posts.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0145a_posts AS SELECT id, locale, slug, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'det-may-ma-tran-phuong-phap-thu';
UPDATE posts SET thumbnail = '/images/news/det-may-pp-tv.jpg' WHERE board_code = 'news' AND slug = 'det-may-ma-tran-phuong-phap-thu';
SELECT locale, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'det-may-ma-tran-phuong-phap-thu';
