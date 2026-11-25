-- Ảnh nền khung "Quốc Gia Chứng Nhận" ở trang chủ (đổi lại trong admin > Hero Slides > Ảnh Nền Quốc Gia)
INSERT INTO site_assets (`key`, `value`) VALUES
  ('country_bg:russia', '/country-bg/russia-1.jpg\n/country-bg/russia-2.jpg\n/country-bg/russia-3.jpg'),
  ('country_bg:indiacerti', '/country-bg/india-1.jpg\n/country-bg/india-2.jpg'),
  ('country_bg:uzbekistan', '/country-bg/uzbekistan-1.jpg\n/country-bg/uzbekistan-2.jpg')
ON DUPLICATE KEY UPDATE `value` = VALUES(`value`);
