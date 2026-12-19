-- Hoan tac 0186: xoa cot posts.industry (chay SAU khi revert code).
SET NAMES utf8mb4;
ALTER TABLE posts DROP COLUMN IF EXISTS industry;
