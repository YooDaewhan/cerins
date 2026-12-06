-- Hoan tac 0097: tra anh banner 7 trang, ten trang va menu certificate-status ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0097_page_translations b ON b.id = pt.id SET pt.hero_image = b.hero_image;
UPDATE page_translations pt JOIN bk_0097_pt_title b ON b.id = pt.id SET pt.title = b.title;
UPDATE menu_translations mt JOIN bk_0097_menu_translations b ON b.id = mt.id SET mt.label = b.label;
