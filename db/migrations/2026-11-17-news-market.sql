-- 뉴스 시장 태그: posts 에 market 컬럼 추가 (vn, ru, kz, uz, in, cn, kr, eu, global / NULL = 없음)
-- Thị trường của bài tin: thêm cột market (NULL = không gắn)
-- 실행 / Chạy: sudo mysql --default-character-set=utf8mb4 cerins < db/migrations/2026-11-17-news-market.sql

ALTER TABLE posts
  ADD COLUMN market VARCHAR(20) NULL DEFAULT NULL AFTER category;
