-- Hoan tac 0084: xoa cac muc menu Chung Nhan theo loai dich vu (nhan ngon ngu tu xoa theo khoa ngoai).
SET NAMES utf8mb4;
DELETE FROM menus WHERE url LIKE '#iso-%';
DELETE FROM menus WHERE url LIKE '/certification/product-certification#%';
DELETE FROM menus WHERE url IN ('/certification/product-certification', '#management-systems');
SELECT COUNT(*) AS con_lai FROM menus WHERE url LIKE '%product-certification%' OR url LIKE '#iso-%' OR url = '#management-systems';
