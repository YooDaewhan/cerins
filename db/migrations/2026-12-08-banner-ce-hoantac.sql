-- Hoan tac 0127: tra anh banner trang CE ve bk_0127_page_translations.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0127_page_translations b ON b.id = pt.id SET pt.hero_image = b.hero_image;
SELECT pt.locale, pt.hero_image FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'cemark' ORDER BY pt.locale;
