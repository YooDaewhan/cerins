-- 0249c (Brian 29/12): bai IEC 60034-14 – anh dai dien = anh dong co that (pump.jpg cua Brian, da bo dai chu), 7 ngon ngu.
--   Sao luu: bk_0249c_posts. Hoan tac: -hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0249c_posts AS SELECT id, locale, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'iec-60034-14-2026-do-rung-dong-co-dien';
UPDATE posts SET thumbnail = '/images/news/dong-co-do-rung-anh.jpg' WHERE board_code = 'news' AND slug = 'iec-60034-14-2026-do-rung-dong-co-dien';
SELECT locale, is_published, thumbnail FROM posts WHERE board_code = 'news' AND slug = 'iec-60034-14-2026-do-rung-dong-co-dien' ORDER BY locale;
