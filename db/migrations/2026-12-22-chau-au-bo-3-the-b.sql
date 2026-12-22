-- 0219a: lam lai 0219 (mau cu dung \s khong khop tren server). Mau moi khong co dau \ : the <div> khong long div, co link toi 1 trong 3 trang da an.
--   Sao luu van la bk_0219_page_translations (tao o 0219, truoc khi sua). Hoan tac: 2026-12-22-chau-au-bo-3-the-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0219_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'europe';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
  SET pt.content = REGEXP_REPLACE(pt.content,
    '(?s)<div>(?:(?!</?div).)*?/eu-(technical-file|notified-body|ce-training)["](?:(?!</?div).)*?</div>[[:space:]]*', '')
  WHERE p.template = 'certification' AND p.slug = 'europe';
SELECT pt.locale, LENGTH(pt.content) AS dai, (SELECT LENGTH(b.content) FROM bk_0219_page_translations b WHERE b.id = pt.id) AS dai_cu,
  pt.content REGEXP 'eu-(technical-file|notified-body|ce-training)' AS con_link, pt.content LIKE '%europe/cemark%' AS the_ce
  FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'europe';
