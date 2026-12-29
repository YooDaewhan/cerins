-- 0251a (Brian 29/12 "bai insight, khong phai tin tuc"): bai nhan det may chuyen sang Kien Thuc (category knowledge),
--   loai bai So Sanh Ky Thuat (compare), chu de de tim kiem. Van NHAP, thi truong giu us. Sao luu: bk_0251a_posts. Hoan tac: -hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0251a_posts AS SELECT id, locale, slug, category, kind, topics FROM posts WHERE board_code = 'news' AND slug = 'nhan-det-may-xuat-khau-my-eu-anh-nhat-canada';
UPDATE posts SET category = 'knowledge', kind = 'compare', topics = 'Dệt may, Nhãn, FTC, CPSC, Nhãn truy xuất, Quy định 1007/2011, JIS L 0001, Canada, ESPR' WHERE board_code = 'news' AND slug = 'nhan-det-may-xuat-khau-my-eu-anh-nhat-canada';
SELECT locale, category, kind, market, is_published, topics FROM posts WHERE board_code = 'news' AND slug = 'nhan-det-may-xuat-khau-my-eu-anh-nhat-canada';
