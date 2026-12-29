-- 0249d (Brian 29/12): anh dai dien that (Pexels) cho 3 bai: bao bi phan huy sinh hoc, IEC 62920 bien tan, IEC 60704-2-7 quat. 7 ngon ngu.
--   Sao luu: bk_0249d_posts. Hoan tac: -hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0249d_posts AS SELECT id, locale, slug, thumbnail FROM posts WHERE board_code = 'news' AND slug IN ('bao-bi-nhua-phan-huy-sinh-hoc-cen-ts-18382-ppwr', 'iec-62920-2026-emc-bien-tan-dien-mat-troi', 'iec-60704-2-7-2026-do-on-quat-dien');
UPDATE posts SET thumbnail = '/images/news/bao-bi-phan-huy-anh.jpg' WHERE board_code = 'news' AND slug = 'bao-bi-nhua-phan-huy-sinh-hoc-cen-ts-18382-ppwr';
UPDATE posts SET thumbnail = '/images/news/inverter-emc-anh.jpg' WHERE board_code = 'news' AND slug = 'iec-62920-2026-emc-bien-tan-dien-mat-troi';
UPDATE posts SET thumbnail = '/images/news/quat-do-on-anh.jpg' WHERE board_code = 'news' AND slug = 'iec-60704-2-7-2026-do-on-quat-dien';
SELECT slug, COUNT(*) AS so_dong, MIN(thumbnail) AS anh, MAX(thumbnail) AS anh2 FROM posts WHERE board_code = 'news' AND slug IN ('bao-bi-nhua-phan-huy-sinh-hoc-cen-ts-18382-ppwr', 'iec-62920-2026-emc-bien-tan-dien-mat-troi', 'iec-60704-2-7-2026-do-on-quat-dien') GROUP BY slug;
