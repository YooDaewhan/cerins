-- 0084: Menu Chung Nhan chia 2 nhom: Theo Khu Vuc (CIS, Chau Au, Chau A - giu nguyen) va Theo Loai Dich Vu (moi):
--   Chung Nhan San Pham -> trang tong hop /certification/product-certification (+ 5 muc tro toi the #eac #gost #ce #ccc #bis)
--   He Thong Quan Ly - Tu Van -> chua co trang: link bat dau bang # = chu mo, khong bam duoc (ISO 9001, 14001, 45001, ISO/IEC 27001).
-- Chay lai nhieu lan khong sao (bo qua muc da co). Hoan tac: file -hoantac.sql xoa theo url.
SET NAMES utf8mb4;
SET @cert := (SELECT g.parent_id FROM menus c JOIN menus g ON g.id = c.parent_id LEFT JOIN pages p ON p.id = c.page_id
              WHERE g.parent_id IS NOT NULL AND (p.slug = 'russia' OR c.url LIKE '%/certification/russia') LIMIT 1);
SELECT @cert AS menu_chung_nhan;
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @cert, NULL, '/certification/product-certification', NULL, 900, 1 FROM DUAL
  WHERE @cert IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/certification/product-certification');
SET @m_prod := (SELECT id FROM menus WHERE url = '/certification/product-certification' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_prod, 'vi', 'Chứng Nhận Sản Phẩm' FROM DUAL
  WHERE @m_prod IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_prod AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_prod, 'en', 'Product Certification' FROM DUAL
  WHERE @m_prod IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_prod AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_prod, 'ko', '제품 인증' FROM DUAL
  WHERE @m_prod IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_prod AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_prod, 'zh', '产品认证' FROM DUAL
  WHERE @m_prod IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_prod AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_prod, 'ru', 'Сертификация продукции' FROM DUAL
  WHERE @m_prod IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_prod AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_prod, 'kk', 'Өнімді сертификаттау' FROM DUAL
  WHERE @m_prod IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_prod AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_prod, 'ja', '製品認証' FROM DUAL
  WHERE @m_prod IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_prod AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @m_prod, NULL, '/certification/product-certification#eac', NULL, 1, 1 FROM DUAL
  WHERE @m_prod IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/certification/product-certification#eac');
SET @m_p1 := (SELECT id FROM menus WHERE url = '/certification/product-certification#eac' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p1, 'vi', 'TR CU / EAC' FROM DUAL
  WHERE @m_p1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p1 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p1, 'en', 'TR CU / EAC' FROM DUAL
  WHERE @m_p1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p1 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p1, 'ko', 'TR CU / EAC' FROM DUAL
  WHERE @m_p1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p1 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p1, 'zh', 'TR CU / EAC' FROM DUAL
  WHERE @m_p1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p1 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p1, 'ru', 'TR CU / EAC' FROM DUAL
  WHERE @m_p1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p1 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p1, 'kk', 'TR CU / EAC' FROM DUAL
  WHERE @m_p1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p1 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p1, 'ja', 'TR CU / EAC' FROM DUAL
  WHERE @m_p1 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p1 AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @m_prod, NULL, '/certification/product-certification#gost', NULL, 2, 1 FROM DUAL
  WHERE @m_prod IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/certification/product-certification#gost');
SET @m_p2 := (SELECT id FROM menus WHERE url = '/certification/product-certification#gost' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p2, 'vi', 'GOST R · GOST K' FROM DUAL
  WHERE @m_p2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p2 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p2, 'en', 'GOST R · GOST K' FROM DUAL
  WHERE @m_p2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p2 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p2, 'ko', 'GOST R · GOST K' FROM DUAL
  WHERE @m_p2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p2 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p2, 'zh', 'GOST R · GOST K' FROM DUAL
  WHERE @m_p2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p2 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p2, 'ru', 'ГОСТ Р · ГОСТ К' FROM DUAL
  WHERE @m_p2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p2 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p2, 'kk', 'ГОСТ Р · ГОСТ К' FROM DUAL
  WHERE @m_p2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p2 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p2, 'ja', 'GOST R · GOST K' FROM DUAL
  WHERE @m_p2 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p2 AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @m_prod, NULL, '/certification/product-certification#ce', NULL, 3, 1 FROM DUAL
  WHERE @m_prod IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/certification/product-certification#ce');
SET @m_p3 := (SELECT id FROM menus WHERE url = '/certification/product-certification#ce' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p3, 'vi', 'CE' FROM DUAL
  WHERE @m_p3 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p3 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p3, 'en', 'CE' FROM DUAL
  WHERE @m_p3 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p3 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p3, 'ko', 'CE' FROM DUAL
  WHERE @m_p3 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p3 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p3, 'zh', 'CE' FROM DUAL
  WHERE @m_p3 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p3 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p3, 'ru', 'CE' FROM DUAL
  WHERE @m_p3 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p3 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p3, 'kk', 'CE' FROM DUAL
  WHERE @m_p3 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p3 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p3, 'ja', 'CE' FROM DUAL
  WHERE @m_p3 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p3 AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @m_prod, NULL, '/certification/product-certification#ccc', NULL, 4, 1 FROM DUAL
  WHERE @m_prod IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/certification/product-certification#ccc');
SET @m_p4 := (SELECT id FROM menus WHERE url = '/certification/product-certification#ccc' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p4, 'vi', 'CCC' FROM DUAL
  WHERE @m_p4 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p4 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p4, 'en', 'CCC' FROM DUAL
  WHERE @m_p4 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p4 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p4, 'ko', 'CCC' FROM DUAL
  WHERE @m_p4 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p4 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p4, 'zh', 'CCC' FROM DUAL
  WHERE @m_p4 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p4 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p4, 'ru', 'CCC' FROM DUAL
  WHERE @m_p4 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p4 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p4, 'kk', 'CCC' FROM DUAL
  WHERE @m_p4 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p4 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p4, 'ja', 'CCC' FROM DUAL
  WHERE @m_p4 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p4 AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @m_prod, NULL, '/certification/product-certification#bis', NULL, 5, 1 FROM DUAL
  WHERE @m_prod IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '/certification/product-certification#bis');
SET @m_p5 := (SELECT id FROM menus WHERE url = '/certification/product-certification#bis' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p5, 'vi', 'BIS' FROM DUAL
  WHERE @m_p5 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p5 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p5, 'en', 'BIS' FROM DUAL
  WHERE @m_p5 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p5 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p5, 'ko', 'BIS' FROM DUAL
  WHERE @m_p5 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p5 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p5, 'zh', 'BIS' FROM DUAL
  WHERE @m_p5 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p5 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p5, 'ru', 'BIS' FROM DUAL
  WHERE @m_p5 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p5 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p5, 'kk', 'BIS' FROM DUAL
  WHERE @m_p5 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p5 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_p5, 'ja', 'BIS' FROM DUAL
  WHERE @m_p5 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_p5 AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @cert, NULL, '#management-systems', NULL, 901, 1 FROM DUAL
  WHERE @cert IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '#management-systems');
SET @m_ms := (SELECT id FROM menus WHERE url = '#management-systems' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ms, 'vi', 'Hệ Thống Quản Lý – Tư Vấn' FROM DUAL
  WHERE @m_ms IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ms AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ms, 'en', 'Management Systems – Consulting' FROM DUAL
  WHERE @m_ms IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ms AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ms, 'ko', '경영시스템 – 컨설팅' FROM DUAL
  WHERE @m_ms IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ms AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ms, 'zh', '管理体系 – 咨询' FROM DUAL
  WHERE @m_ms IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ms AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ms, 'ru', 'Системы менеджмента – консалтинг' FROM DUAL
  WHERE @m_ms IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ms AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ms, 'kk', 'Менеджмент жүйелері – кеңес беру' FROM DUAL
  WHERE @m_ms IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ms AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_ms, 'ja', 'マネジメントシステム – コンサルティング' FROM DUAL
  WHERE @m_ms IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_ms AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @m_ms, NULL, '#iso-9001', NULL, 1, 1 FROM DUAL
  WHERE @m_ms IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '#iso-9001');
SET @m_i9001 := (SELECT id FROM menus WHERE url = '#iso-9001' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i9001, 'vi', 'ISO 9001 – Quản Lý Chất Lượng' FROM DUAL
  WHERE @m_i9001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i9001 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i9001, 'en', 'ISO 9001 – Quality Management' FROM DUAL
  WHERE @m_i9001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i9001 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i9001, 'ko', 'ISO 9001 – 품질경영' FROM DUAL
  WHERE @m_i9001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i9001 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i9001, 'zh', 'ISO 9001 – 质量管理' FROM DUAL
  WHERE @m_i9001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i9001 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i9001, 'ru', 'ISO 9001 – Менеджмент качества' FROM DUAL
  WHERE @m_i9001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i9001 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i9001, 'kk', 'ISO 9001 – Сапа менеджменті' FROM DUAL
  WHERE @m_i9001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i9001 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i9001, 'ja', 'ISO 9001 – 品質マネジメント' FROM DUAL
  WHERE @m_i9001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i9001 AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @m_ms, NULL, '#iso-14001', NULL, 2, 1 FROM DUAL
  WHERE @m_ms IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '#iso-14001');
SET @m_i14001 := (SELECT id FROM menus WHERE url = '#iso-14001' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i14001, 'vi', 'ISO 14001 – Quản Lý Môi Trường' FROM DUAL
  WHERE @m_i14001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i14001 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i14001, 'en', 'ISO 14001 – Environmental Management' FROM DUAL
  WHERE @m_i14001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i14001 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i14001, 'ko', 'ISO 14001 – 환경경영' FROM DUAL
  WHERE @m_i14001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i14001 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i14001, 'zh', 'ISO 14001 – 环境管理' FROM DUAL
  WHERE @m_i14001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i14001 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i14001, 'ru', 'ISO 14001 – Экологический менеджмент' FROM DUAL
  WHERE @m_i14001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i14001 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i14001, 'kk', 'ISO 14001 – Экологиялық менеджмент' FROM DUAL
  WHERE @m_i14001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i14001 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i14001, 'ja', 'ISO 14001 – 環境マネジメント' FROM DUAL
  WHERE @m_i14001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i14001 AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @m_ms, NULL, '#iso-45001', NULL, 3, 1 FROM DUAL
  WHERE @m_ms IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '#iso-45001');
SET @m_i45001 := (SELECT id FROM menus WHERE url = '#iso-45001' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i45001, 'vi', 'ISO 45001 – An Toàn Và Sức Khỏe Nghề Nghiệp' FROM DUAL
  WHERE @m_i45001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i45001 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i45001, 'en', 'ISO 45001 – Occupational Health And Safety' FROM DUAL
  WHERE @m_i45001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i45001 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i45001, 'ko', 'ISO 45001 – 안전보건경영' FROM DUAL
  WHERE @m_i45001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i45001 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i45001, 'zh', 'ISO 45001 – 职业健康安全' FROM DUAL
  WHERE @m_i45001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i45001 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i45001, 'ru', 'ISO 45001 – Охрана здоровья и безопасность труда' FROM DUAL
  WHERE @m_i45001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i45001 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i45001, 'kk', 'ISO 45001 – Еңбекті қорғау және қауіпсіздік' FROM DUAL
  WHERE @m_i45001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i45001 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i45001, 'ja', 'ISO 45001 – 労働安全衛生' FROM DUAL
  WHERE @m_i45001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i45001 AND locale = 'ja');
SET @id := (SELECT MAX(id) + 1 FROM menus);
INSERT INTO menus (id, parent_id, page_id, url, mega_image_url, sort_order, is_visible)
  SELECT @id, @m_ms, NULL, '#iso-27001', NULL, 4, 1 FROM DUAL
  WHERE @m_ms IS NOT NULL AND NOT EXISTS (SELECT 1 FROM menus WHERE url = '#iso-27001');
SET @m_i27001 := (SELECT id FROM menus WHERE url = '#iso-27001' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i27001, 'vi', 'ISO/IEC 27001 – An Toàn Thông Tin' FROM DUAL
  WHERE @m_i27001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'vi') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i27001 AND locale = 'vi');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i27001, 'en', 'ISO/IEC 27001 – Information Security' FROM DUAL
  WHERE @m_i27001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'en') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i27001 AND locale = 'en');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i27001, 'ko', 'ISO/IEC 27001 – 정보보호' FROM DUAL
  WHERE @m_i27001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ko') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i27001 AND locale = 'ko');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i27001, 'zh', 'ISO/IEC 27001 – 信息安全' FROM DUAL
  WHERE @m_i27001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'zh') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i27001 AND locale = 'zh');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i27001, 'ru', 'ISO/IEC 27001 – Информационная безопасность' FROM DUAL
  WHERE @m_i27001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ru') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i27001 AND locale = 'ru');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i27001, 'kk', 'ISO/IEC 27001 – Ақпараттық қауіпсіздік' FROM DUAL
  WHERE @m_i27001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'kk') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i27001 AND locale = 'kk');
SET @t := (SELECT MAX(id) + 1 FROM menu_translations);
INSERT INTO menu_translations (id, menu_id, locale, label) SELECT @t, @m_i27001, 'ja', 'ISO/IEC 27001 – 情報セキュリティ' FROM DUAL
  WHERE @m_i27001 IS NOT NULL AND EXISTS (SELECT 1 FROM locales WHERE code = 'ja') AND NOT EXISTS (SELECT 1 FROM menu_translations WHERE menu_id = @m_i27001 AND locale = 'ja');
SELECT m.id, m.parent_id, m.url, t.label FROM menus m JOIN menu_translations t ON t.menu_id = m.id AND t.locale = 'vi' WHERE m.parent_id = @cert OR m.parent_id IN (SELECT id FROM menus WHERE parent_id = @cert) ORDER BY m.parent_id, m.sort_order;
