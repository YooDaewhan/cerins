-- 0220b: dang bai CBAM (Brian duyet 22/12). Hoan tac: 2026-12-22-bai-cbam-dang-hoantac.sql (tro lai nhap)
SET NAMES utf8mb4;
UPDATE posts SET is_published = 1 WHERE board_code = 'news' AND locale = 'vi' AND slug = 'cbam-mau-bao-cao-phat-thai-moi-2026';
SELECT id, locale, is_published, published_at, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'cbam-mau-bao-cao-phat-thai-moi-2026';
