-- 0220a: anh dai dien bai nhap CBAM (anh Lumo, Brian gui 22/12). Hoan tac: 2026-12-22-bai-cbam-anh-hoantac.sql
SET NAMES utf8mb4;
UPDATE posts SET thumbnail = '/images/news/cbam-mau-bao-cao-tv.jpg' WHERE board_code = 'news' AND slug = 'cbam-mau-bao-cao-phat-thai-moi-2026';
SELECT locale, id, is_published, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'cbam-mau-bao-cao-phat-thai-moi-2026';
