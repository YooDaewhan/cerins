-- Hoan tac 0176 (CSDL): tra noi dung 4 trang Viet Nam ve ban sao luu bk_0176_page_translations.
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0176_page_translations b ON b.id = t.id SET t.content = b.content;
SELECT 'ok' AS hoan_tac;
