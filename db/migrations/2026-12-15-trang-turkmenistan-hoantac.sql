-- Hoan tac 0154: tra trang Turkmenistan ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0154_page_translations b ON b.page_id = t.page_id AND b.locale = t.locale SET t.content = b.content;
SELECT t.locale, JSON_TYPE(t.content) AS kieu, CHAR_LENGTH(t.content) AS do_dai FROM page_translations t JOIN bk_0154_page_translations b ON b.page_id = t.page_id AND b.locale = t.locale ORDER BY t.locale;
