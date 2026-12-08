-- Hoan tac 0132: tra banner 2 trang phe lieu ve bk_0132_page_translations.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0132_page_translations b ON b.id = pt.id SET pt.hero_image = b.hero_image;
