-- 0195: cau chuc Giang Sinh 7 ngon ngu cho video chuc mung trang chu (title cua posts board 'greeting', slug christmas-2026).
-- Them dong ru/kk/zh/ja (truoc chi co ko/vi/en). Sao luu bk_0195_posts. Hoan tac: file -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0195_posts AS SELECT * FROM posts WHERE board_code = 'greeting';
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, popup_start, popup_end, published_at)
  SELECT m.mx + 1, 'greeting', 'ru', 'christmas-2026', 'Merry Christmas', '', '', '/videos/greeting-christmas.mp4', NULL, 1, 0, 1, '2026-12-20', '2026-12-26', '2026-12-06'
    FROM (SELECT MAX(id) AS mx FROM posts) m
   WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'ru');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, popup_start, popup_end, published_at)
  SELECT m.mx + 1, 'greeting', 'kk', 'christmas-2026', 'Merry Christmas', '', '', '/videos/greeting-christmas.mp4', NULL, 1, 0, 1, '2026-12-20', '2026-12-26', '2026-12-06'
    FROM (SELECT MAX(id) AS mx FROM posts) m
   WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'kk');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, popup_start, popup_end, published_at)
  SELECT m.mx + 1, 'greeting', 'zh', 'christmas-2026', 'Merry Christmas', '', '', '/videos/greeting-christmas.mp4', NULL, 1, 0, 1, '2026-12-20', '2026-12-26', '2026-12-06'
    FROM (SELECT MAX(id) AS mx FROM posts) m
   WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'zh');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, popup_start, popup_end, published_at)
  SELECT m.mx + 1, 'greeting', 'ja', 'christmas-2026', 'Merry Christmas', '', '', '/videos/greeting-christmas.mp4', NULL, 1, 0, 1, '2026-12-20', '2026-12-26', '2026-12-06'
    FROM (SELECT MAX(id) AS mx FROM posts) m
   WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'ja');
UPDATE posts SET title = 'CERINS kính chúc Quý khách một mùa Giáng Sinh an lành và năm mới hạnh phúc, thành công!', summary = 'CERINS kính chúc Quý khách một mùa Giáng Sinh an lành và năm mới hạnh phúc, thành công!' WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'vi';
UPDATE posts SET title = 'CERINS wishes you a joyful Christmas and a happy, prosperous New Year.', summary = 'CERINS wishes you a joyful Christmas and a happy, prosperous New Year.' WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'en';
UPDATE posts SET title = '세린스는 고객 여러분께 즐거운 성탄절과 행복하고 번창하는 새해가 되시기를 기원합니다.', summary = '세린스는 고객 여러분께 즐거운 성탄절과 행복하고 번창하는 새해가 되시기를 기원합니다.' WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'ko';
UPDATE posts SET title = 'CERINS сердечно поздравляет Вас с Рождеством и Новым годом и желает счастья и процветания!', summary = 'CERINS сердечно поздравляет Вас с Рождеством и Новым годом и желает счастья и процветания!' WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'ru';
UPDATE posts SET title = 'CERINS Сізді Рождество мерекесімен және Жаңа жылмен шын жүректен құттықтап, бақыт пен табыс тілейді!', summary = 'CERINS Сізді Рождество мерекесімен және Жаңа жылмен шын жүректен құттықтап, бақыт пен табыс тілейді!' WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'kk';
UPDATE posts SET title = 'CERINS 恭祝您圣诞快乐，新年幸福、万事顺遂！', summary = 'CERINS 恭祝您圣诞快乐，新年幸福、万事顺遂！' WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'zh';
UPDATE posts SET title = 'CERINSは、皆様が素敵なクリスマスと幸多き新年をお迎えになりますよう、心よりお祈り申し上げます。', summary = 'CERINSは、皆様が素敵なクリスマスと幸多き新年をお迎えになりますよう、心よりお祈り申し上げます。' WHERE board_code = 'greeting' AND slug = 'christmas-2026' AND locale = 'ja';
SELECT locale, title, popup_start, popup_end FROM posts WHERE board_code = 'greeting' ORDER BY locale;
