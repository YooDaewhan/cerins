-- Mỗi nước 1 ảnh nền (đổi lại trong admin > Hero Slides > Ảnh Nền Quốc Gia)
INSERT INTO site_assets (`key`, `value`) VALUES
  ('country_bg:russia', '/country-bg/russia-1.jpg'),
  ('country_bg:indiacerti', '/country-bg/india-1.jpg'),
  ('country_bg:uzbekistan', '/country-bg/uzbekistan-registan.jpg'),
  ('country_bg:china', '/country-bg/china-1.jpg'),
  ('country_bg:vietnam', '/country-bg/vietnam-1.jpg'),
  ('country_bg:europe', '/country-bg/europe-1.jpg'),
  ('country_bg:turkmenistan', '/country-bg/turkmenistan-1.jpg'),
  ('country_bg:kazakhstan', '/country-bg/kazakhstan-1.jpg')
ON DUPLICATE KEY UPDATE `value` = VALUES(`value`);
