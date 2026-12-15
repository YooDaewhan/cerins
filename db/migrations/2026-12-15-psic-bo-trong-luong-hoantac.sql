-- Hoan tac 0152: tra noi dung trang PSIC ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0152_page_translations b ON b.page_id = t.page_id AND b.locale = t.locale SET t.content = b.content;
SELECT t.locale, LENGTH(t.content) FROM page_translations t JOIN bk_0152_page_translations b ON b.page_id = t.page_id AND b.locale = t.locale ORDER BY t.locale;
