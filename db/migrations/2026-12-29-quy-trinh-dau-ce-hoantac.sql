-- Hoan tac 0256.
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0256_page_translations b ON b.page_id = t.page_id AND b.locale = t.locale SET t.content = b.content, t.title = b.title, t.subtitle = b.subtitle;
SELECT COUNT(*) AS so_dong_tra_ve FROM bk_0256_page_translations;
