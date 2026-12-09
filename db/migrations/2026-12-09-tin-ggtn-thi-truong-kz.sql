-- 0139: bai GGTN Kazakhstan: thi truong ru -> kz (nhan nuoc truoc tieu de hien KAZAKHSTAN). Brian duyet 09/12/2026.
-- Sao luu: bk_0139_posts. Hoan tac: 2026-12-09-tin-ggtn-thi-truong-kz-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0139_posts AS SELECT id, board_code, locale, slug, market FROM posts WHERE board_code = 'news' AND slug = 'kazakhstan-ggtn-giay-phep-su-dung';
UPDATE posts SET market = 'kz' WHERE board_code = 'news' AND slug = 'kazakhstan-ggtn-giay-phep-su-dung';
SELECT locale, slug, market FROM posts WHERE board_code = 'news' AND slug = 'kazakhstan-ggtn-giay-phep-su-dung' ORDER BY locale;
