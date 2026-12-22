-- Hoan tac 0222: tra 2 trang Kazakhstan TR CU / TR CU Ex ve ban sao luu (dong ngon ngu moi them thi xoa).
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0222_page_translations b ON b.id = t.id SET t.content = b.content;
DELETE t FROM page_translations t JOIN pages p ON p.id = t.page_id WHERE p.template = 'certification' AND p.slug IN ('kazakhstan-trcu','kazakhstan-trcu-ex') AND t.id NOT IN (SELECT id FROM bk_0222_page_translations);
SELECT p.slug, t.locale, CHAR_LENGTH(t.content) AS do_dai FROM page_translations t JOIN pages p ON p.id = t.page_id WHERE p.template = 'certification' AND p.slug IN ('kazakhstan-trcu','kazakhstan-trcu-ex') ORDER BY p.slug, t.locale;
