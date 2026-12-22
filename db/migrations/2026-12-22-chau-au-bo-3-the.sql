-- 0219 (Brian 22/12): trang Chung Nhan > Chau Au, muc "Dich Vu Cua CERINS": bo 3 the tro toi 3 trang da an o 0214
--   (Ho So Ky Thuat & EU DoC, Phoi Hop Notified Body, Dao Tao CE); giu the Dau CE. Moi ngon ngu.
--   Sao luu: bk_0219_page_translations. Hoan tac: -hoantac.sql. Chay lai khong sao.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0219_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'europe';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
  SET pt.content = REGEXP_REPLACE(pt.content,
    '<div>\s*<span class="cl-ico cl-ico-[a-z]+"></span>\s*<b>[^<]*</b>\s*<p>[^<]*</p>\s*<a class="cl-more" href="[^"]*/eu-(technical-file|notified-body|ce-training)"[^>]*>[^<]*</a>\s*</div>\s*', '')
  WHERE p.template = 'certification' AND p.slug = 'europe';
-- Kiem tra: con_link phai = 0 o moi dong; the_ce = 1 (the Dau CE con lai)
SELECT pt.locale, LENGTH(pt.content) AS dai, (SELECT LENGTH(b.content) FROM bk_0219_page_translations b WHERE b.id = pt.id) AS dai_cu,
  pt.content REGEXP '/eu-(technical-file|notified-body|ce-training)' AS con_link, pt.content LIKE '%/europe/cemark%' AS the_ce
  FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'europe';
