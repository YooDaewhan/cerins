-- Hoan tac 0183: xoa 2 trang Chinh Sach Bao Mat, Dieu Khoan Su Dung.
SET NAMES utf8mb4;
DELETE pt FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug IN ('privacy-policy', 'terms-of-use');
DELETE FROM pages WHERE slug IN ('privacy-policy', 'terms-of-use');
SELECT COUNT(*) AS con_lai FROM pages WHERE slug IN ('privacy-policy', 'terms-of-use');
