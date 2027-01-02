-- Hoan tac 0274: xoa 6 ngon ngu moi, ban VI ve nhap (ngay, anh cu), bo cau link o bai quy-dinh-may-eu-2023-1230-ap-dung-20-01-2027, bo nganh neu truoc do chua co.
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = '800-tieu-chuan-hai-hoa-quy-dinh-may-eu-2023-1230' AND id NOT IN (SELECT id FROM bk_0274_posts);
UPDATE posts p JOIN bk_0274_posts b ON b.id = p.id SET p.content = b.content, p.thumbnail = b.thumbnail, p.is_published = b.is_published, p.published_at = b.published_at;
DELETE FROM post_industries WHERE board_code = 'news' AND slug = '800-tieu-chuan-hai-hoa-quy-dinh-may-eu-2023-1230' AND NOT EXISTS (SELECT 1 FROM bk_0274_nganh);
SELECT locale, id, is_published, published_at FROM posts WHERE board_code = 'news' AND slug IN ('800-tieu-chuan-hai-hoa-quy-dinh-may-eu-2023-1230', 'quy-dinh-may-eu-2023-1230-ap-dung-20-01-2027') ORDER BY slug, id;
