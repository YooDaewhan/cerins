-- Hoan tac 0170 (CSDL): tra trang Kazakhstan + 2 bai tin ve ban sao luu bk_0170_*.
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0170_page_translations b ON b.id = t.id SET t.content = b.content;
UPDATE posts t JOIN bk_0170_posts b ON b.id = t.id SET t.cta = b.cta, t.content = b.content;
SELECT 'ok' AS hoan_tac;
