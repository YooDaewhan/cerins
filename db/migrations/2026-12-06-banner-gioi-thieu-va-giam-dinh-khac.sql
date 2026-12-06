-- 0097: anh banner trang Gioi Thieu (Gioi Thieu CERINS, Tam Nhin - Su Menh, Mang Luoi Van Phong, Dao Duc Kinh Doanh)
--       va 3 trang Giam Dinh Khac (NDT, Hang Hai, Ton That), moi ngon ngu.
-- Sao luu: bk_0097_page_translations, bk_0097_menu_translations, bk_0097_pt_title. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0097_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id
   WHERE (p.template = 'about' AND p.slug IN ('about-cerins','vision','location','business-ethics-and-compliance'))
      OR (p.template = 'inspection' AND p.slug IN ('ndt','marine','damage-survey'));
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/about-cerins.jpg' WHERE p.template = 'about' AND p.slug = 'about-cerins';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/about-vision.jpg' WHERE p.template = 'about' AND p.slug = 'vision';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/about-network.jpg' WHERE p.template = 'about' AND p.slug = 'location';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/about-ethics.jpg' WHERE p.template = 'about' AND p.slug = 'business-ethics-and-compliance';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-ndt-1.jpg|/images/hero/inspection-ndt-2.jpg|/images/hero/inspection-ndt-3.jpg' WHERE p.template = 'inspection' AND p.slug = 'ndt';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-marine-1.jpg|/images/hero/inspection-marine-2.jpg' WHERE p.template = 'inspection' AND p.slug = 'marine';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-damage-1.jpg|/images/hero/inspection-damage-2.jpg' WHERE p.template = 'inspection' AND p.slug = 'damage-survey';
SELECT p.template, p.slug, COUNT(*) AS so_ngon_ngu, MIN(LEFT(pt.hero_image, 60)) AS anh FROM page_translations pt JOIN pages p ON p.id = pt.page_id
 WHERE (p.template = 'about' AND p.slug IN ('about-cerins','vision','location','business-ethics-and-compliance'))
    OR (p.template = 'inspection' AND p.slug IN ('ndt','marine','damage-survey')) GROUP BY p.template, p.slug;
-- (3) Doi ten trang certificate-status thanh Cong Nhan Va Chi Dinh (tieu de trang + menu), 7 ngon ngu.
CREATE TABLE IF NOT EXISTS bk_0097_menu_translations AS SELECT * FROM menu_translations;
CREATE TABLE IF NOT EXISTS bk_0097_pt_title AS SELECT pt.id, pt.title FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'about' AND p.slug = 'certificate-status';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.title = 'Công Nhận Và Chỉ Định' WHERE p.template = 'about' AND p.slug = 'certificate-status' AND pt.locale = 'vi';
UPDATE menu_translations mt JOIN menus m ON m.id = mt.menu_id LEFT JOIN pages p ON p.id = m.page_id SET mt.label = 'Công Nhận Và Chỉ Định' WHERE (m.url LIKE '%about/certificate-status%' OR (p.template = 'about' AND p.slug = 'certificate-status')) AND mt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.title = 'Accreditation and Designation' WHERE p.template = 'about' AND p.slug = 'certificate-status' AND pt.locale = 'en';
UPDATE menu_translations mt JOIN menus m ON m.id = mt.menu_id LEFT JOIN pages p ON p.id = m.page_id SET mt.label = 'Accreditation and Designation' WHERE (m.url LIKE '%about/certificate-status%' OR (p.template = 'about' AND p.slug = 'certificate-status')) AND mt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.title = '인정 및 지정' WHERE p.template = 'about' AND p.slug = 'certificate-status' AND pt.locale = 'ko';
UPDATE menu_translations mt JOIN menus m ON m.id = mt.menu_id LEFT JOIN pages p ON p.id = m.page_id SET mt.label = '인정 및 지정' WHERE (m.url LIKE '%about/certificate-status%' OR (p.template = 'about' AND p.slug = 'certificate-status')) AND mt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.title = 'Аккредитация и назначение' WHERE p.template = 'about' AND p.slug = 'certificate-status' AND pt.locale = 'ru';
UPDATE menu_translations mt JOIN menus m ON m.id = mt.menu_id LEFT JOIN pages p ON p.id = m.page_id SET mt.label = 'Аккредитация и назначение' WHERE (m.url LIKE '%about/certificate-status%' OR (p.template = 'about' AND p.slug = 'certificate-status')) AND mt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.title = 'Аккредиттеу және тағайындау' WHERE p.template = 'about' AND p.slug = 'certificate-status' AND pt.locale = 'kk';
UPDATE menu_translations mt JOIN menus m ON m.id = mt.menu_id LEFT JOIN pages p ON p.id = m.page_id SET mt.label = 'Аккредиттеу және тағайындау' WHERE (m.url LIKE '%about/certificate-status%' OR (p.template = 'about' AND p.slug = 'certificate-status')) AND mt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.title = '认可与指定' WHERE p.template = 'about' AND p.slug = 'certificate-status' AND pt.locale = 'zh';
UPDATE menu_translations mt JOIN menus m ON m.id = mt.menu_id LEFT JOIN pages p ON p.id = m.page_id SET mt.label = '认可与指定' WHERE (m.url LIKE '%about/certificate-status%' OR (p.template = 'about' AND p.slug = 'certificate-status')) AND mt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.title = '認定・指定' WHERE p.template = 'about' AND p.slug = 'certificate-status' AND pt.locale = 'ja';
UPDATE menu_translations mt JOIN menus m ON m.id = mt.menu_id LEFT JOIN pages p ON p.id = m.page_id SET mt.label = '認定・指定' WHERE (m.url LIKE '%about/certificate-status%' OR (p.template = 'about' AND p.slug = 'certificate-status')) AND mt.locale = 'ja';
SELECT pt.locale, pt.title FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'about' AND p.slug = 'certificate-status';
SELECT mt.locale, mt.label FROM menu_translations mt JOIN menus m ON m.id = mt.menu_id LEFT JOIN pages p ON p.id = m.page_id WHERE m.url LIKE '%about/certificate-status%' OR (p.template = 'about' AND p.slug = 'certificate-status');
