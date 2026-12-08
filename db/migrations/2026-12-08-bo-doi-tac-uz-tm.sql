-- 0130: trang tong quan Uzbekistan / Turkmenistan: bo doan cuoi "3-6 tuan ... doi tac tai Tashkent" va "dai ly tai Ashgabat" (Brian 08/12/2026), 7 ngon ngu.
--   Chi xoa khi doan cuoi co ten Tashkent/Ashgabat (moi ngon ngu). Noi dung luu dang mang JSON hoac chuoi HTML -> xu ly ca hai.
--   Sao luu: bk_0130_page_translations. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0130_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('uzbekistan','turkmenistan') AND p.parent_id IS NULL;
-- Dang mang JSON [{heading, body}]: bo phan tu cuoi
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
SET pt.content = JSON_REMOVE(pt.content, CONCAT('$[', JSON_LENGTH(pt.content) - 1, ']'))
WHERE p.template = 'certification' AND p.slug IN ('uzbekistan','turkmenistan') AND p.parent_id IS NULL
  AND JSON_TYPE(pt.content) = 'ARRAY'
  AND JSON_EXTRACT(pt.content, CONCAT('$[', JSON_LENGTH(pt.content) - 1, '].body')) REGEXP 'Tashkent|Ташкент|타슈켄트|塔什干|タシケント|Ashgabat|Ашхабад|아시가바트|阿什哈巴德|アシガバート';
-- Dang chuoi HTML: cat tu the <h2 cuoi cung den het
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
SET pt.content = JSON_QUOTE(LEFT(JSON_UNQUOTE(pt.content), CHAR_LENGTH(JSON_UNQUOTE(pt.content)) - CHAR_LENGTH(SUBSTRING_INDEX(JSON_UNQUOTE(pt.content), '<h2', -1)) - 3))
WHERE p.template = 'certification' AND p.slug IN ('uzbekistan','turkmenistan') AND p.parent_id IS NULL
  AND JSON_TYPE(pt.content) = 'STRING'
  AND SUBSTRING_INDEX(JSON_UNQUOTE(pt.content), '<h2', -1) REGEXP 'Tashkent|Ташкент|타슈켄트|塔什干|タシケント|Ashgabat|Ашхабад|아시가바트|阿什哈巴德|アシガバート';
-- Kiem tra: cot con_ten phai la 0 o ca 14 dong
SELECT p.slug, pt.locale, JSON_TYPE(pt.content) AS kieu, (pt.content REGEXP 'Tashkent|Ташкент|타슈켄트|塔什干|タシケント|Ashgabat|Ашхабад|아시가바트|阿什哈巴德|アシガバート') AS con_ten FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('uzbekistan','turkmenistan') AND p.parent_id IS NULL ORDER BY p.slug, pt.locale;
