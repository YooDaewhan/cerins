-- 0090: (1) Video chuc mung Giang Sinh tren trang chu 1 (admin > Video chuc mung, board 'greeting'), hien 20/12 - 26/12/2026.
--       (2) Trang Danh Gia Nha Cung Cap Va FAT: anh 3 giu phan tren anh (#top) de khong mat dau nguoi tren man hinh rong.
-- Sao luu bang bk_0090_page_translations. Hoan tac: file -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0090_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id
   WHERE p.template = 'inspection' AND p.slug = 'supplier-audit-fat';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = REPLACE(pt.hero_image, '/images/hero/inspection-fat-2.jpg|', '/images/hero/inspection-fat-2.jpg#top|')
 WHERE p.template = 'inspection' AND p.slug = 'supplier-audit-fat' AND pt.hero_image NOT LIKE '%fat-2.jpg#top%';

INSERT IGNORE INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, popup_start, popup_end, published_at)
  SELECT COALESCE(MAX(id),0)+1, 'greeting', 'ko', 'christmas-2026', 'Merry Christmas', 'Merry Christmas', '', '/videos/greeting-christmas.mp4', NULL, 1, 0, 1, '2026-12-20', '2026-12-26', '2026-12-06' FROM posts;
INSERT IGNORE INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, popup_start, popup_end, published_at)
  SELECT COALESCE(MAX(id),0)+1, 'greeting', 'vi', 'christmas-2026', 'Merry Christmas', 'Merry Christmas', '', '/videos/greeting-christmas.mp4', NULL, 1, 0, 1, '2026-12-20', '2026-12-26', '2026-12-06' FROM posts;
INSERT IGNORE INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, popup_start, popup_end, published_at)
  SELECT COALESCE(MAX(id),0)+1, 'greeting', 'en', 'christmas-2026', 'Merry Christmas', 'Merry Christmas', '', '/videos/greeting-christmas.mp4', NULL, 1, 0, 1, '2026-12-20', '2026-12-26', '2026-12-06' FROM posts;

SELECT locale, title, thumbnail, popup_start, popup_end FROM posts WHERE board_code = 'greeting';
SELECT pt.locale, RIGHT(pt.hero_image, 90) AS anh FROM page_translations pt JOIN pages p ON p.id = pt.page_id
 WHERE p.template = 'inspection' AND p.slug = 'supplier-audit-fat' LIMIT 2;
