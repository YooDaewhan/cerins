-- Hoàn tác 0136: trả nội dung 11 trang Giám Định về bản sao lưu.
SET NAMES utf8mb4;
UPDATE page_translations pt JOIN bk_0136_page_translations b ON b.id = pt.id SET pt.content = b.content;
