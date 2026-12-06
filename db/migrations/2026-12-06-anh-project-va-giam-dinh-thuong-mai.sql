-- 0093: (1) Trang chu 1, canh "30+ nam" (anh truot thu 4 dang hien cua moi ngon ngu) -> anh Project.
--       (2) Anh banner moi cho 7 trang Giam Dinh Thuong Mai (thu muc Hinh2), moi ngon ngu.
-- Sao luu: bk_0093_home_slides, bk_0093_page_translations. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0093_home_slides AS SELECT * FROM home_slides;
CREATE TABLE IF NOT EXISTS bk_0093_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id
   WHERE p.template = 'inspection' AND p.slug IN ('sampling-and-testing','container-loading-supervision','quantity-weight-inspection','during-production-inspection','initial-production-check','production-expediting','gost-inspection');
UPDATE home_slides h JOIN (
  SELECT id, ROW_NUMBER() OVER (PARTITION BY locale ORDER BY sort_order, id) AS rn
    FROM home_slides WHERE is_visible = 1
) x ON x.id = h.id
   SET h.image = '/images/hero/home-project.jpg'
 WHERE x.rn = 4;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-sampling-1.jpg|/images/hero/inspection-sampling-2.jpg' WHERE p.template = 'inspection' AND p.slug = 'sampling-and-testing';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-container-1.jpg|/images/hero/inspection-container-2.jpg' WHERE p.template = 'inspection' AND p.slug = 'container-loading-supervision';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-quantity-1.jpg|/images/hero/inspection-quantity-2.jpg' WHERE p.template = 'inspection' AND p.slug = 'quantity-weight-inspection';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-dupro-1.jpg|/images/hero/inspection-dupro-2.jpg' WHERE p.template = 'inspection' AND p.slug = 'during-production-inspection';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-initial-check.jpg' WHERE p.template = 'inspection' AND p.slug = 'initial-production-check';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-expediting-1.jpg|/images/hero/inspection-expediting-2.jpg' WHERE p.template = 'inspection' AND p.slug = 'production-expediting';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.hero_image = '/images/hero/inspection-gost.jpg' WHERE p.template = 'inspection' AND p.slug = 'gost-inspection';
SELECT locale, sort_order, LEFT(image, 50) AS anh FROM home_slides WHERE is_visible = 1 ORDER BY locale, sort_order, id;
SELECT p.slug, COUNT(*) AS so_ngon_ngu, MIN(LEFT(pt.hero_image, 60)) AS anh FROM page_translations pt JOIN pages p ON p.id = pt.page_id
 WHERE p.template = 'inspection' AND p.slug IN ('sampling-and-testing','container-loading-supervision','quantity-weight-inspection','during-production-inspection','initial-production-check','production-expediting','gost-inspection') GROUP BY p.slug;
