-- 0186 (Brian duyet 19/12/2026): Kien Thuc – cot posts.industry (nganh), thay o Chu de o bo loc; 22 bai gan nganh (theo slug, moi ngon ngu).
--   Chay lai nhieu lan khong sao. Hoan tac: 2026-12-19-kien-thuc-nganh-hoantac.sql (xoa cot).
SET NAMES utf8mb4;
ALTER TABLE posts ADD COLUMN IF NOT EXISTS industry VARCHAR(20) NULL AFTER kind;
UPDATE posts SET industry = 'electrical' WHERE board_code = 'news' AND slug IN ('iec-62368-1-an-toan-thiet-bi-dien-tu', 'pin-lithium-iec-62133-62619-un-38-3', 'ma-ip-iec-60529', 'iec-60335-ban-do-cac-phan', 'iec-60204-1-thiet-bi-dien-cua-may');
UPDATE posts SET industry = 'machinery' WHERE board_code = 'news' AND slug IN ('en-13445-2026-binh-ap-luc', 'en-13480-2024-duong-ong', 'lo-hoi-en-12952-en-12953', 'thep-thiet-bi-ap-luc-en-10028-10216-10217', 'en-10204-chung-chi-vat-lieu');
UPDATE posts SET industry = 'furniture' WHERE board_code = 'news' AND slug IN ('en-16139-2025-ghe-ngoai-gia-dinh', 'formaldehyde-van-go-en-717-1', 'ghe-van-phong-en-1335-bifma-iso');
UPDATE posts SET industry = 'textile' WHERE board_code = 'news' AND slug IN ('det-may-xuat-khau-yeu-cau-thi-truong', 'det-may-ma-tran-phuong-phap-thu');
UPDATE posts SET industry = 'toys' WHERE board_code = 'news' AND slug IN ('an-toan-do-choi-14-thi-truong');
UPDATE posts SET industry = 'management' WHERE board_code = 'news' AND slug IN ('iso-iec-27000-tong-quan-ho-tieu-chuan', 'iso-14000-tong-quan-ho-tieu-chuan');
UPDATE posts SET industry = 'regulation' WHERE board_code = 'news' AND slug IN ('ce-eac-module-so-do-danh-gia-su-phu-hop', 'hang-rui-ro-trung-binh-rui-ro-cao-2026', 'nhan-hang-xuat-khau-eu-2027', 'eaeu-dinh-chi-chung-nhan-eac-huong-dan');
-- Kiem tra: moi nganh / so dong; dong cuoi = bai Kien Thuc chua co nganh (phai rong)
SELECT industry, COUNT(DISTINCT slug) AS so_bai, COUNT(*) AS so_dong FROM posts WHERE board_code = 'news' AND category = 'knowledge' GROUP BY industry;
SELECT DISTINCT slug AS chua_co_nganh FROM posts WHERE board_code = 'news' AND category = 'knowledge' AND industry IS NULL;
