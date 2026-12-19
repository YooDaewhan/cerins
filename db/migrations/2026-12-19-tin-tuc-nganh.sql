-- 0186a (Brian duyet 19/12/2026): nganh cho Tin Tuc + Kien Thuc, luu o bang rieng post_industries (tai khoan CSDL cua web khong co quyen ALTER bang posts).
--   Chay lai nhieu lan khong sao. Hoan tac: 2026-12-19-tin-tuc-nganh-hoantac.sql (xoa bang).
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS post_industries (
  board_code VARCHAR(30) NOT NULL,
  slug VARCHAR(191) NOT NULL,
  industry VARCHAR(20) NOT NULL,
  PRIMARY KEY (board_code, slug)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO post_industries (board_code, slug, industry) VALUES
-- Kien Thuc
('news','iec-62368-1-an-toan-thiet-bi-dien-tu','electrical'),('news','pin-lithium-iec-62133-62619-un-38-3','electrical'),('news','ma-ip-iec-60529','electrical'),('news','iec-60335-ban-do-cac-phan','electrical'),('news','iec-60204-1-thiet-bi-dien-cua-may','electrical'),
('news','en-13445-2026-binh-ap-luc','machinery'),('news','en-13480-2024-duong-ong','machinery'),('news','lo-hoi-en-12952-en-12953','machinery'),('news','thep-thiet-bi-ap-luc-en-10028-10216-10217','machinery'),('news','en-10204-chung-chi-vat-lieu','machinery'),
('news','en-16139-2025-ghe-ngoai-gia-dinh','furniture'),('news','formaldehyde-van-go-en-717-1','furniture'),('news','ghe-van-phong-en-1335-bifma-iso','furniture'),
('news','det-may-xuat-khau-yeu-cau-thi-truong','textile'),('news','det-may-ma-tran-phuong-phap-thu','textile'),
('news','an-toan-do-choi-14-thi-truong','toys'),
('news','iso-iec-27000-tong-quan-ho-tieu-chuan','management'),('news','iso-14000-tong-quan-ho-tieu-chuan','management'),
('news','ce-eac-module-so-do-danh-gia-su-phu-hop','regulation'),('news','hang-rui-ro-trung-binh-rui-ro-cao-2026','regulation'),('news','nhan-hang-xuat-khau-eu-2027','regulation'),('news','eaeu-dinh-chi-chung-nhan-eac-huong-dan','regulation'),
-- Tin Tuc
('news','eaeu-gost-31610-11-2025-ex-i','electrical'),('news','nhan-nang-luong-bat-buoc-2027','electrical'),('news','cpsc-button-coin-battery-ul-4200a-2026','electrical'),('news','13','electrical'),('news','12','electrical'),
('news','eu-ped-harmonised-standards-2026','machinery'),('news','iso-20816-1-3-2026-machine-vibration','machinery'),('news','tr-cu-010-2011-sua-doi-quyet-dinh-36-2026','machinery'),('news','quy-dinh-may-eu-2023-1230-ap-dung-20-01-2027','machinery'),('news','thong-tu-56-2026-nhap-khau-may-moc-thiet-bi-da-qua-su-dung','machinery'),('news','kazakhstan-ggtn-giay-phep-su-dung','machinery'),('news','9','machinery'),
('news','eu-mdr-9-tieu-chuan-hai-hoa-2026','medical'),('news','14','medical'),('news','15','medical'),('news','16','medical'),('news','6','medical'),('news','7','medical'),('news','8','medical'),('news','5','medical'),('news','25','medical'),
('news','dgft-psic-phai-cap-trong-2-ngay','scrap'),('news','dgft-rut-cong-nhan-15-to-chuc-psia','scrap'),('news','public-notice-35-2026-27-mien-psic-phe-lieu','scrap'),('news','17','scrap'),('news','18','scrap'),
('news','qcvn-16-2026-bxd-vat-lieu-xay-dung','materials'),('news','chi-trong-son-90-ppm-2027','materials'),
('news','iso-14001-2026-published-transition','management'),
('news','eaeu-dinh-chi-chung-nhan-2027','regulation'),('news','trung-quoc-ccc-16-san-pham-2027','regulation'),('news','iso-iec-17067-2026-conformity-assessment-schemes','regulation'),('news','amazon-cpsc-thu-hoi-hang-nguy-hiem-2026','regulation'),('news','eu-ai-sandbox-2026-2487','regulation'),('news','10','regulation')
ON DUPLICATE KEY UPDATE industry = VALUES(industry);
-- Kiem tra: so bai moi nganh; dong cuoi = slug trong bang nhung khong co bai (phai rong)
SELECT industry, COUNT(*) AS so_bai FROM post_industries WHERE board_code = 'news' GROUP BY industry;
SELECT pi.slug AS khong_co_bai FROM post_industries pi WHERE NOT EXISTS (SELECT 1 FROM posts p WHERE p.board_code = pi.board_code AND p.slug = pi.slug);
