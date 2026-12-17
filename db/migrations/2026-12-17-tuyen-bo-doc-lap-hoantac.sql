-- Hoan tac 0162: tra lai noi dung tu bk_0162_page_translations.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0162_page_translations b ON b.id = pt.id SET pt.content = b.content, pt.meta_description = b.meta_description;
