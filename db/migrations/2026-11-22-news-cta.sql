-- Tin tức: nội dung "CERINS đồng hành" riêng cho từng bài (mỗi ngôn ngữ),
-- hiện ở thanh xanh cuối trang chi tiết tin. NULL = dùng câu chung.
ALTER TABLE posts ADD COLUMN cta TEXT NULL DEFAULT NULL AFTER topics;
