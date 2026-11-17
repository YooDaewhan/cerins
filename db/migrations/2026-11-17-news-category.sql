-- 뉴스 분류: posts 에 category 컬럼 추가 (company=회사 소식 / regulation=규정 업데이트)
-- Phân loại tin tức: thêm cột category (company = Tin Công Ty, regulation = Cập Nhật Quy Định)
-- 실행 / Chạy: mysql --default-character-set=utf8mb4 -u root -p cerins < db/migrations/2026-11-17-news-category.sql

ALTER TABLE posts
  ADD COLUMN category VARCHAR(20) NOT NULL DEFAULT 'company' AFTER popup_end;
