-- 0135: ghi nhận sự đồng ý xử lý dữ liệu cá nhân của ứng viên (Luật 91/2025/QH15, NĐ 356/2025/NĐ-CP Đ6).
-- Không lưu IP / tên / liên hệ: chỉ mã đồng ý, lựa chọn, kênh, phiên bản thông báo, thời điểm.
CREATE TABLE IF NOT EXISTS candidate_consents (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  code VARCHAR(16) NOT NULL,
  locale VARCHAR(5) NOT NULL,
  channel VARCHAR(10) NOT NULL,
  agree_review TINYINT(1) NOT NULL DEFAULT 0,
  agree_keep TINYINT(1) NOT NULL DEFAULT 0,
  agree_transfer TINYINT(1) NOT NULL DEFAULT 0,
  notice_version VARCHAR(20) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_candidate_consents_code (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SELECT COUNT(*) AS so_dong_candidate_consents FROM candidate_consents;
