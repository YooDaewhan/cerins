-- 0246a: 4 bai nhap 0246 – bo ghi chu trong Tai Lieu Tham Khao (chi giu ten van ban) + anh dai dien (vi: hinh Facebook, en: hinh LinkedIn). Khong doi trang thai nhap.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0246a_posts AS SELECT id, locale, slug, content, thumbnail FROM posts WHERE board_code = 'news' AND slug IN ('may-ce-ban-vao-anh-tu-20-01-2027', 'han-quoc-sua-7-tieu-chuan-kc-2026-166', 'indonesia-sni-bat-buoc-kinh-an-toan-2027', 'saso-2663-2874-2025-may-lanh-a-rap-xe-ut');
UPDATE posts SET content = REPLACE(content, ', gồm 7 bản sửa ngày 20/07/2026 (tiếng Hàn)</a>', '</a>') WHERE board_code = 'news' AND locale = 'vi' AND slug = 'han-quoc-sua-7-tieu-chuan-kc-2026-166';
UPDATE posts SET content = REPLACE(content, 'máy hút ẩm (tiếng Hàn)</a>', 'máy hút ẩm</a>') WHERE board_code = 'news' AND locale = 'vi' AND slug = 'han-quoc-sua-7-tieu-chuan-kc-2026-166';
UPDATE posts SET content = REPLACE(content, ', including the 7 amendments of 20/07/2026 (in Korean)</a>', '</a>') WHERE board_code = 'news' AND locale = 'en' AND slug = 'han-quoc-sua-7-tieu-chuan-kc-2026-166';
UPDATE posts SET content = REPLACE(content, 'dehumidifiers (in Korean)</a>', 'dehumidifiers</a>') WHERE board_code = 'news' AND locale = 'en' AND slug = 'han-quoc-sua-7-tieu-chuan-kc-2026-166';
UPDATE posts SET content = REPLACE(content, 'Công nghiệp, bản đầy đủ (tiếng Indonesia)</a>', 'Công nghiệp</a>') WHERE board_code = 'news' AND locale = 'vi' AND slug = 'indonesia-sni-bat-buoc-kinh-an-toan-2027';
UPDATE posts SET content = REPLACE(content, 'No. 22/2026, full text (in Indonesian)</a>', 'No. 22/2026</a>') WHERE board_code = 'news' AND locale = 'en' AND slug = 'indonesia-sni-bat-buoc-kinh-an-toan-2027';
UPDATE posts SET thumbnail = '/images/news/may-ce-anh-vi.jpg' WHERE board_code = 'news' AND locale = 'vi' AND slug = 'may-ce-ban-vao-anh-tu-20-01-2027';
UPDATE posts SET thumbnail = '/images/news/may-ce-anh-en.jpg' WHERE board_code = 'news' AND locale = 'en' AND slug = 'may-ce-ban-vao-anh-tu-20-01-2027';
UPDATE posts SET thumbnail = '/images/news/han-quoc-kc-vi.jpg' WHERE board_code = 'news' AND locale = 'vi' AND slug = 'han-quoc-sua-7-tieu-chuan-kc-2026-166';
UPDATE posts SET thumbnail = '/images/news/han-quoc-kc-en.jpg' WHERE board_code = 'news' AND locale = 'en' AND slug = 'han-quoc-sua-7-tieu-chuan-kc-2026-166';
UPDATE posts SET thumbnail = '/images/news/indonesia-sni-kinh-vi.jpg' WHERE board_code = 'news' AND locale = 'vi' AND slug = 'indonesia-sni-bat-buoc-kinh-an-toan-2027';
UPDATE posts SET thumbnail = '/images/news/indonesia-sni-kinh-en.jpg' WHERE board_code = 'news' AND locale = 'en' AND slug = 'indonesia-sni-bat-buoc-kinh-an-toan-2027';
UPDATE posts SET thumbnail = '/images/news/saudi-may-lanh-vi.jpg' WHERE board_code = 'news' AND locale = 'vi' AND slug = 'saso-2663-2874-2025-may-lanh-a-rap-xe-ut';
UPDATE posts SET thumbnail = '/images/news/saudi-may-lanh-en.jpg' WHERE board_code = 'news' AND locale = 'en' AND slug = 'saso-2663-2874-2025-may-lanh-a-rap-xe-ut';
SELECT slug, locale, is_published, thumbnail, (content LIKE '%(tiếng %' OR content LIKE '%(in Korean)%' OR content LIKE '%(in Indonesian)%') AS con_ghi_chu FROM posts WHERE board_code = 'news' AND slug IN ('may-ce-ban-vao-anh-tu-20-01-2027', 'han-quoc-sua-7-tieu-chuan-kc-2026-166', 'indonesia-sni-bat-buoc-kinh-an-toan-2027', 'saso-2663-2874-2025-may-lanh-a-rap-xe-ut') ORDER BY slug, locale;
