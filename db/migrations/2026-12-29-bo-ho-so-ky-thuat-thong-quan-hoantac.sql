-- Hoan tac 0254: tra noi dung 4 trang ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations t JOIN bk_0254_page_translations b ON b.page_id = t.page_id AND b.locale = t.locale SET t.content = b.content, t.meta_description = b.meta_description;
SELECT COUNT(*) AS so_dong_tra_ve FROM bk_0254_page_translations;
