-- Hoan tac 0246b: 3 bai tro lai nhap.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0246b_posts b ON b.id = p.id SET p.is_published = b.is_published, p.published_at = b.published_at;
