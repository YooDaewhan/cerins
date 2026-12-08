-- Hoan tac 0133: hien lai trang Phuong Thuc, tra noi dung trang Viet Nam va 6 bai tin ve ban sao luu bk_0133_*.
SET NAMES utf8mb4;
UPDATE pages p JOIN bk_0133_pages b ON b.id = p.id SET p.is_published = b.is_published;
UPDATE page_translations pt JOIN bk_0133_page_translations b ON b.id = pt.id SET pt.content = b.content;
UPDATE posts t JOIN bk_0133_posts b ON b.board_code = t.board_code AND b.locale = t.locale AND b.slug = t.slug SET t.content = b.content;
