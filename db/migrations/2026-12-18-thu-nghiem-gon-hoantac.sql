-- Hoan tac 0171 (CSDL)
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0171_page_translations b ON b.id = t.id SET t.content = b.content;
SELECT 'ok' AS hoan_tac;
