-- Hoan tac 0090: xoa video Giang Sinh, tra anh trang FAT ve ban sao luu.
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'greeting' AND slug = 'christmas-2026';
UPDATE page_translations pt JOIN bk_0090_page_translations b ON b.id = pt.id SET pt.hero_image = b.hero_image;
