-- 0229c: anh dai dien bai EUDR (Lumo 24/12, cat bo phan nen trang co chu). Bai van la ban nhap. Hoan tac: -hoantac.sql
SET NAMES utf8mb4;
UPDATE posts SET thumbnail = '/images/news/eudr-lumo.jpg' WHERE board_code = 'news' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026';
SELECT id, locale, is_published, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'eudr-chong-pha-rung-go-ca-phe-cao-su-30-12-2026';
