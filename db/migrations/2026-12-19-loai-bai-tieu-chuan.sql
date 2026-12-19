-- 0179: loai bai moi "Tim Hieu Tieu Chuan" (kind = standard). Brian 19/12.
--   11 bai 0177 + 5 bai cu (ISO 27000, ISO 14000, Nhan EU 2027, 2 bai Det may) -> standard; 2 bai 0177 (Pin lithium, Ghe van phong) -> compare.
--   Sao luu: bk_0179_posts_kind. Hoan tac: 2026-12-19-loai-bai-tieu-chuan-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0179_posts_kind AS SELECT id, board_code, locale, slug, kind FROM posts WHERE board_code = 'news' AND category = 'knowledge';
UPDATE posts SET kind = 'standard' WHERE board_code = 'news' AND category = 'knowledge' AND slug IN (
 'en-10204-chung-chi-vat-lieu','en-13445-2026-binh-ap-luc','en-13480-2024-duong-ong','lo-hoi-en-12952-en-12953','thep-thiet-bi-ap-luc-en-10028-10216-10217',
 'iec-62368-1-an-toan-thiet-bi-dien-tu','ma-ip-iec-60529','iec-60204-1-thiet-bi-dien-cua-may','iec-60335-ban-do-cac-phan','en-16139-2025-ghe-ngoai-gia-dinh','formaldehyde-van-go-en-717-1',
 'iso-iec-27000-tong-quan-ho-tieu-chuan','iso-14000-tong-quan-ho-tieu-chuan','nhan-hang-xuat-khau-eu-2027','det-may-xuat-khau-yeu-cau-thi-truong','det-may-ma-tran-phuong-phap-thu');
UPDATE posts SET kind = 'compare' WHERE board_code = 'news' AND category = 'knowledge' AND slug IN ('pin-lithium-iec-62133-62619-un-38-3','ghe-van-phong-en-1335-bifma-iso');
SELECT kind, COUNT(DISTINCT slug) AS so_bai, COUNT(*) AS so_dong FROM posts WHERE board_code = 'news' AND category = 'knowledge' GROUP BY kind ORDER BY kind;
