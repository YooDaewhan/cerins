-- 0245a: anh dai dien bai TR CU 032 sua doi (anh Brian gui 28/12, da xoa chu tren bien) cho 7 ngon ngu. Sao luu: bk_0245a_posts.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0245a_posts AS SELECT id, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'tr-cu-032-2013-sua-doi-quyet-dinh-124-2026-thiet-bi-ap-luc';
UPDATE posts SET thumbnail = '/images/news/tr-cu-032.jpg' WHERE board_code = 'news' AND slug = 'tr-cu-032-2013-sua-doi-quyet-dinh-124-2026-thiet-bi-ap-luc';
SELECT locale, is_published, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'tr-cu-032-2013-sua-doi-quyet-dinh-124-2026-thiet-bi-ap-luc' ORDER BY id;
