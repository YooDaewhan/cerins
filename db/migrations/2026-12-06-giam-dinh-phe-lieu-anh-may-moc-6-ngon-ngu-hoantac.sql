-- Hoan tac 0083: tra anh banner trang Phe Lieu va noi dung 2 trang may moc / day chuyen cu (6 ngon ngu) ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0083_page_translations b ON b.id = pt.id SET pt.content = b.content, pt.hero_image = b.hero_image;
SELECT COUNT(*) AS so_dong_hoan_tac FROM bk_0083_page_translations;
