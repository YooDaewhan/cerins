-- 0219c: nhu 0219b, nhung noi dung CSDL luu href=\"...\" (co dau  truoc dau nhay) -> tim theo ten trang, khong kem dau nhay.
--   tim link toi trang da an -> lui ve <div> gan nhat truoc link -> cat den </div> sau link. Moi lan bo 1 the; chay 3 vong.
--   Sao luu bk_0219_page_translations (da co tu 0219, la noi dung truoc khi sua). Hoan tac: 2026-12-22-chau-au-bo-3-the-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0219_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'europe';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
  SET pt.content = CONCAT(
    LEFT(pt.content, CHAR_LENGTH(LEFT(pt.content, LOCATE('/europe/eu-technical-file', pt.content))) - LOCATE('>vid<', REVERSE(LEFT(pt.content, LOCATE('/europe/eu-technical-file', pt.content)))) - 4),
    SUBSTRING(pt.content, LOCATE('</div>', pt.content, LOCATE('/europe/eu-technical-file', pt.content)) + 6))
  WHERE p.template = 'certification' AND p.slug = 'europe' AND p.parent_id IS NULL
    AND LOCATE('/europe/eu-technical-file', pt.content) > 0
    AND LOCATE('>vid<', REVERSE(LEFT(pt.content, LOCATE('/europe/eu-technical-file', pt.content)))) > 0
    AND LOCATE('</div>', pt.content, LOCATE('/europe/eu-technical-file', pt.content)) > 0;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
  SET pt.content = CONCAT(
    LEFT(pt.content, CHAR_LENGTH(LEFT(pt.content, LOCATE('/europe/eu-notified-body', pt.content))) - LOCATE('>vid<', REVERSE(LEFT(pt.content, LOCATE('/europe/eu-notified-body', pt.content)))) - 4),
    SUBSTRING(pt.content, LOCATE('</div>', pt.content, LOCATE('/europe/eu-notified-body', pt.content)) + 6))
  WHERE p.template = 'certification' AND p.slug = 'europe' AND p.parent_id IS NULL
    AND LOCATE('/europe/eu-notified-body', pt.content) > 0
    AND LOCATE('>vid<', REVERSE(LEFT(pt.content, LOCATE('/europe/eu-notified-body', pt.content)))) > 0
    AND LOCATE('</div>', pt.content, LOCATE('/europe/eu-notified-body', pt.content)) > 0;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
  SET pt.content = CONCAT(
    LEFT(pt.content, CHAR_LENGTH(LEFT(pt.content, LOCATE('/europe/eu-ce-training', pt.content))) - LOCATE('>vid<', REVERSE(LEFT(pt.content, LOCATE('/europe/eu-ce-training', pt.content)))) - 4),
    SUBSTRING(pt.content, LOCATE('</div>', pt.content, LOCATE('/europe/eu-ce-training', pt.content)) + 6))
  WHERE p.template = 'certification' AND p.slug = 'europe' AND p.parent_id IS NULL
    AND LOCATE('/europe/eu-ce-training', pt.content) > 0
    AND LOCATE('>vid<', REVERSE(LEFT(pt.content, LOCATE('/europe/eu-ce-training', pt.content)))) > 0
    AND LOCATE('</div>', pt.content, LOCATE('/europe/eu-ce-training', pt.content)) > 0;
SELECT pt.locale, CHAR_LENGTH(pt.content) AS dai, (SELECT CHAR_LENGTH(b.content) FROM bk_0219_page_translations b WHERE b.id = pt.id) AS dai_cu,
  (LOCATE('eu-technical-file', pt.content) + LOCATE('eu-notified-body', pt.content) + LOCATE('eu-ce-training', pt.content)) > 0 AS con_link,
  LOCATE('europe/cemark', pt.content) > 0 AS the_ce
  FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'europe' AND p.parent_id IS NULL;
