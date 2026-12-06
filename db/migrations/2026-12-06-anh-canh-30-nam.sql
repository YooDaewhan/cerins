-- 0091: trang chu 1, canh "30+ nam" (anh truot thu 4 dang hien cua moi ngon ngu) -> anh ky su trong nha may.
-- (EN dang la anh thung rac, cac ngon ngu khac la anh cang container.) Sao luu: bk_0091_home_slides. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0091_home_slides AS SELECT * FROM home_slides;
UPDATE home_slides h JOIN (
  SELECT id, ROW_NUMBER() OVER (PARTITION BY locale ORDER BY sort_order, id) AS rn
    FROM home_slides WHERE is_visible = 1
) x ON x.id = h.id
   SET h.image = '/images/hero/inspection-supplier-audit.jpg'
 WHERE x.rn = 4;
SELECT locale, sort_order, LEFT(image, 60) AS anh FROM home_slides WHERE is_visible = 1 ORDER BY locale, sort_order, id;
