-- Hoan tac 0275: xoa 4 bai Dot 2 (28 dong) va nganh vua them.
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug IN ('ban-may-vao-thuy-si-tu-20-01-2027', 'pin-thao-duoc-ho-chieu-pin-eu-18-02-2027', 'an-do-bis-nhom-qco-so-6559-2026', 'fcc-phong-thu-nghiem-nuoc-co-di-co-lai-2028') AND id NOT IN (SELECT id FROM bk_0275_co_truoc);
DELETE FROM post_industries WHERE board_code = 'news' AND slug IN ('ban-may-vao-thuy-si-tu-20-01-2027', 'pin-thao-duoc-ho-chieu-pin-eu-18-02-2027', 'an-do-bis-nhom-qco-so-6559-2026', 'fcc-phong-thu-nghiem-nuoc-co-di-co-lai-2028') AND (board_code, slug, industry) NOT IN (SELECT board_code, slug, industry FROM bk_0275_nganh);
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug IN ('ban-may-vao-thuy-si-tu-20-01-2027', 'pin-thao-duoc-ho-chieu-pin-eu-18-02-2027', 'an-do-bis-nhom-qco-so-6559-2026', 'fcc-phong-thu-nghiem-nuoc-co-di-co-lai-2028');
