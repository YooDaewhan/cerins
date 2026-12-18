-- Hoan tac 0173 (CSDL): tra noi dung + ten RU ve ban sao luu bk_0173_page_translations.
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0173_page_translations b ON b.id = t.id SET t.content = b.content, t.title = b.title;
SELECT 'ok' AS hoan_tac;
