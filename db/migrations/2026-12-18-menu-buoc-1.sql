-- 0166 (Brian 18/12/2026): sap xep menu buoc 1 + bo CCC/BIS + the Viet Nam = ho tro chung nhan hop quy.
--   (1) an 5 trang chung nhan Trung Quoc / An Do (china, ccc, indiacerti, india-bis-isi, india-bis-crs) + muc menu Trung Quoc, An Do, #ccc, #bis;
--       proxy.ts chuyen 301: Trung Quoc -> /inspection, An Do -> /inspection/mandatory-inspection.
--   (2) menu Giam Dinh: Giam Dinh Thuong Mai them Giam Sat Dong Container (bo muc FAT khoi nhom nay);
--       nhom moi Danh Gia Nha May (giua Bat Buoc va Khac): Danh Gia Nha Cung Cap / Nha May (#phan-1), Chung Kien Nghiem Thu Tai Xuong (FAT) (#phan-2).
--   (3) meta_description trang Chung Nhan > Viet Nam (chu tren the o trang Chung Nhan) = ho tro, 7 ngon ngu.
--   Chay lai nhieu lan khong sao. Sao luu: bk_0166_menus, bk_0166_pages, bk_0166_page_translations. Hoan tac: -hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0166_menus AS SELECT * FROM menus;
CREATE TABLE IF NOT EXISTS bk_0166_pages AS SELECT * FROM pages WHERE template = 'certification' AND slug IN ('china','ccc','indiacerti','india-bis-isi','india-bis-crs');
CREATE TABLE IF NOT EXISTS bk_0166_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'vietnam';

-- (1) an trang + menu
UPDATE pages SET is_published = 0 WHERE template = 'certification' AND slug IN ('china','ccc','indiacerti','india-bis-isi','india-bis-crs');
UPDATE menus m LEFT JOIN pages p ON p.id = m.page_id SET m.is_visible = 0
  WHERE (p.template = 'certification' AND p.slug IN ('china','ccc','indiacerti','india-bis-isi','india-bis-crs'))
     OR m.url REGEXP '/certification/(china|indiacerti)([/#]|$)' OR m.url LIKE '%product-certification#ccc' OR m.url LIKE '%product-certification#bis';

-- (2) menu Giam Dinh
SET @g_tm := (SELECT m.parent_id FROM menus m LEFT JOIN pages p ON p.id = m.page_id
              WHERE (p.slug = 'pre-shipment-inspection' OR m.url LIKE '%/pre-shipment-inspection') AND m.parent_id IS NOT NULL LIMIT 1);
SET @gd := (SELECT parent_id FROM menus WHERE id = @g_tm);
SELECT @g_tm AS nhom_thuong_mai, @gd AS menu_giam_dinh;
-- bo FAT khoi nhom Thuong Mai (chuyen sang nhom Danh Gia Nha May)
UPDATE menus m LEFT JOIN pages p ON p.id = m.page_id SET m.is_visible = 0
  WHERE m.parent_id = @g_tm AND (p.slug = 'supplier-audit-fat' OR m.url LIKE '%/supplier-audit-fat');
-- thu tu trong nhom Thuong Mai: Truoc Khi Xep Hang 1, Giam Sat Dong Container 2, GOST 3, Xem Them 99
UPDATE menus m LEFT JOIN pages p ON p.id = m.page_id SET m.sort_order = 1 WHERE m.parent_id = @g_tm AND (p.slug = 'pre-shipment-inspection' OR m.url LIKE '%/pre-shipment-inspection');
UPDATE menus m LEFT JOIN pages p ON p.id = m.page_id SET m.sort_order = 3 WHERE m.parent_id = @g_tm AND (p.slug = 'gost-inspection' OR m.url LIKE '%/gost-inspection');
UPDATE menus m LEFT JOIN pages p ON p.id = m.page_id SET m.sort_order = 99 WHERE m.parent_id = @g_tm AND (m.url = '/inspection/general-inspection' OR p.slug = 'general-inspection');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @g_tm, NULL, '/inspection/general-inspection/container-loading-supervision', NULL, 2, 1 FROM DUAL
  WHERE @g_tm IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/inspection/general-inspection/container-loading-supervision' AND parent_id = @g_tm);
SET @m_ct := (SELECT id FROM menus WHERE url = '/inspection/general-inspection/container-loading-supervision' AND parent_id = @g_tm LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ct, 'vi', 'Giám Sát Đóng Container' FROM DUAL
  WHERE @m_ct IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ct AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ct, 'en', 'Container Loading Supervision' FROM DUAL
  WHERE @m_ct IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ct AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ct, 'ko', '컨테이너 적입 감독' FROM DUAL
  WHERE @m_ct IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ct AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ct, 'ru', 'Надзор за загрузкой контейнеров' FROM DUAL
  WHERE @m_ct IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ct AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ct, 'kk', 'Контейнерге тиеуді қадағалау' FROM DUAL
  WHERE @m_ct IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ct AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ct, 'zh', '监装' FROM DUAL
  WHERE @m_ct IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ct AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ct, 'ja', 'コンテナ積付け監督' FROM DUAL
  WHERE @m_ct IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ct AND locale = 'ja');
-- thu tu 4 nhom: Thuong Mai 10, Bat Buoc 20, Danh Gia Nha May 30, Khac 40
UPDATE menus SET sort_order = 10 WHERE id = @g_tm;
UPDATE menus m LEFT JOIN pages p ON p.id = m.page_id SET m.sort_order = 20 WHERE m.parent_id = @gd AND (m.url = '/inspection/mandatory-inspection' OR p.slug = 'mandatory-inspection');
UPDATE menus m LEFT JOIN pages p ON p.id = m.page_id SET m.sort_order = 40 WHERE m.parent_id = @gd AND (m.url = '/inspection/other-inspection' OR p.slug = 'other-inspection');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @gd, NULL, '/inspection/general-inspection/supplier-audit-fat', NULL, 30, 1 FROM DUAL
  WHERE @gd IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/inspection/general-inspection/supplier-audit-fat' AND parent_id = @gd);
SET @g_dg := (SELECT id FROM menus WHERE url = '/inspection/general-inspection/supplier-audit-fat' AND parent_id = @gd LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @g_dg, 'vi', 'Đánh Giá Nhà Máy' FROM DUAL
  WHERE @g_dg IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @g_dg AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @g_dg, 'en', 'Factory Assessment' FROM DUAL
  WHERE @g_dg IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @g_dg AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @g_dg, 'ko', '공장 평가' FROM DUAL
  WHERE @g_dg IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @g_dg AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @g_dg, 'ru', 'Оценка производства' FROM DUAL
  WHERE @g_dg IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @g_dg AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @g_dg, 'kk', 'Өндірісті бағалау' FROM DUAL
  WHERE @g_dg IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @g_dg AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @g_dg, 'zh', '工厂评估' FROM DUAL
  WHERE @g_dg IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @g_dg AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @g_dg, 'ja', '工場評価' FROM DUAL
  WHERE @g_dg IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @g_dg AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @g_dg, NULL, '/inspection/general-inspection/supplier-audit-fat#phan-1', NULL, 1, 1 FROM DUAL
  WHERE @g_dg IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/inspection/general-inspection/supplier-audit-fat#phan-1' AND parent_id = @g_dg);
SET @m_d1 := (SELECT id FROM menus WHERE url = '/inspection/general-inspection/supplier-audit-fat#phan-1' AND parent_id = @g_dg LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d1, 'vi', 'Đánh Giá Nhà Cung Cấp / Nhà Máy' FROM DUAL
  WHERE @m_d1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d1 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d1, 'en', 'Supplier / Factory Audit' FROM DUAL
  WHERE @m_d1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d1 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d1, 'ko', '공급업체·공장 평가' FROM DUAL
  WHERE @m_d1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d1 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d1, 'ru', 'Аудит поставщика / завода' FROM DUAL
  WHERE @m_d1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d1 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d1, 'kk', 'Жеткізушіні / зауытты бағалау' FROM DUAL
  WHERE @m_d1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d1 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d1, 'zh', '供应商/工厂评估' FROM DUAL
  WHERE @m_d1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d1 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d1, 'ja', 'サプライヤー・工場監査' FROM DUAL
  WHERE @m_d1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d1 AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @g_dg, NULL, '/inspection/general-inspection/supplier-audit-fat#phan-2', NULL, 2, 1 FROM DUAL
  WHERE @g_dg IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/inspection/general-inspection/supplier-audit-fat#phan-2' AND parent_id = @g_dg);
SET @m_d2 := (SELECT id FROM menus WHERE url = '/inspection/general-inspection/supplier-audit-fat#phan-2' AND parent_id = @g_dg LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d2, 'vi', 'Chứng Kiến Nghiệm Thu Tại Xưởng (FAT)' FROM DUAL
  WHERE @m_d2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d2 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d2, 'en', 'Factory Acceptance Test (FAT) Witnessing' FROM DUAL
  WHERE @m_d2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d2 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d2, 'ko', '공장 인수 시험(FAT) 입회' FROM DUAL
  WHERE @m_d2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d2 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d2, 'ru', 'Присутствие на заводских приёмочных испытаниях (FAT)' FROM DUAL
  WHERE @m_d2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d2 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d2, 'kk', 'Зауыттық қабылдау сынақтарына (FAT) қатысу' FROM DUAL
  WHERE @m_d2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d2 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d2, 'zh', '工厂验收测试（FAT）见证' FROM DUAL
  WHERE @m_d2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d2 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_d2, 'ja', '工場立会検査（FAT）' FROM DUAL
  WHERE @m_d2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_d2 AND locale = 'ja');

-- (3) the Viet Nam o trang Chung Nhan = ho tro
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.meta_description = 'Hỗ trợ chứng nhận hợp quy, hợp chuẩn tại Việt Nam: chuẩn bị hồ sơ và phối hợp với tổ chức chứng nhận được chỉ định, do văn phòng CERINS tại TP. Hồ Chí Minh thực hiện.'
  WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.meta_description = 'Support for Vietnam CR and CB conformity certification: dossier preparation and coordination with designated certification bodies, by our Ho Chi Minh City office.'
  WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.meta_description = '베트남 CR·CB 적합성 인증 지원: 서류 준비 및 지정 인증기관과의 협력을 호찌민 사무소에서 수행합니다.'
  WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.meta_description = 'Поддержка при сертификации CR и CB во Вьетнаме: подготовка документов и взаимодействие с назначенными органами по сертификации, офис в Хошимине.'
  WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.meta_description = 'Вьетнамдағы CR және CB сертификаттауына қолдау: құжаттарды дайындау және тағайындалған сертификаттау органдарымен өзара іс-қимыл, Хошимин кеңсесі.'
  WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.meta_description = '越南CR及CB合规认证支持：准备文件并与指定认证机构协调，由胡志明市办事处提供。'
  WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.meta_description = 'ベトナムCR・CB適合性認証の支援：書類準備と指定認証機関との調整を、ホーチミン事務所が行います。'
  WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'ja';

-- Kiem tra
SELECT slug, is_published FROM pages WHERE template = 'certification' AND slug IN ('china','ccc','indiacerti','india-bis-isi','india-bis-crs');
SELECT m.id, m.parent_id, m.url, m.sort_order, m.is_visible, mt.label FROM menus m LEFT JOIN menu_translations mt ON mt.menu_id = m.id AND mt.locale = 'vi'
  WHERE m.parent_id IN (@gd, @g_tm, @g_dg) OR m.id = @g_dg ORDER BY m.parent_id, m.sort_order;
SELECT pt.locale, LEFT(pt.meta_description, 60) AS mo_ta FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL;
