-- 0131: Lap Ho So Ky Thuat, muc Ho So Theo Thi Truong: dau that trong khung tron (EAC, GOST R, CE; GOST-K tam bieu tuong ho so – truoc la nham dau CR). Brian duyet 08/12/2026.
--   Sao luu: bk_0131_page_translations. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0131_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'services' AND p.slug = 'documentation';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
SET pt.content = JSON_QUOTE(REPLACE(REPLACE(REPLACE(REPLACE(JSON_UNQUOTE(pt.content), '<div class="cl-svc-grid n4"><div><span class="cl-ico cl-ico-eac"></span>', '<div class="cl-svc-grid n4"><div><span class="cl-ico cl-mk cl-mk-eac"></span>'), '</a></div><div><span class="cl-ico cl-ico-doc"></span>', '</a></div><div><span class="cl-ico cl-mk cl-mk-gostr"></span>'), '<span class="cl-ico cl-ico-mark"></span>', '<span class="cl-ico cl-mk cl-mk-doc"></span>'), '<span class="cl-ico cl-ico-ce"></span>', '<span class="cl-ico cl-mk cl-mk-ce"></span>'))
WHERE p.template = 'services' AND p.slug = 'documentation' AND JSON_UNQUOTE(pt.content) LIKE '%cl-ico cl-ico-mark%';
-- Kiem tra: cot moi phai la 4 o ca 7 dong
SELECT pt.locale, (CHAR_LENGTH(JSON_UNQUOTE(pt.content)) - CHAR_LENGTH(REPLACE(JSON_UNQUOTE(pt.content), 'cl-ico cl-mk ', ''))) / CHAR_LENGTH('cl-ico cl-mk ') AS moi FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'services' AND p.slug = 'documentation' ORDER BY pt.locale;
