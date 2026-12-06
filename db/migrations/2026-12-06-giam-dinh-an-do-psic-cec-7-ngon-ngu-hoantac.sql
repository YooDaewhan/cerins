-- Hoan tac 0085: tra noi dung 2 trang Giam Dinh An Do (psic, ce) ve ban sao luu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0085_page_translations b ON b.id = pt.id SET pt.content = b.content;
SELECT COUNT(*) AS so_dong_hoan_tac FROM bk_0085_page_translations;
