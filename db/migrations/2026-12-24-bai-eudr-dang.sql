-- 0229d: dang bai EUDR (Brian duyet 24/12). Hoan tac: -hoantac.sql (tro lai nhap)
SET NAMES utf8mb4;
UPDATE posts SET is_published = 1 WHERE board_code = 'news' AND locale = 'vi' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026';
SELECT id, locale, is_published, published_at, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026';
