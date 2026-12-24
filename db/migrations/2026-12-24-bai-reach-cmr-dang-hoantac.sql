-- Hoan tac 0227: tra noi dung cu va trang thai nhap cho bai REACH CMR.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0227_posts_reach b ON b.id = p.id SET p.content = b.content, p.is_published = b.is_published;
SELECT id, is_published, LOCATE('rc-chem', content) > 0 AS kieu_moi FROM posts WHERE board_code = 'news' AND slug = 'reach-cmr-quy-dinh-2026-2754-muc-28-29-30';
