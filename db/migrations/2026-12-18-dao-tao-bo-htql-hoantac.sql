-- Hoan tac 0169a
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0169a_page_translations b ON b.id = t.id SET t.subtitle = b.subtitle, t.content = b.content, t.meta_title = b.meta_title, t.meta_description = b.meta_description;
SELECT 'ok' AS hoan_tac;
