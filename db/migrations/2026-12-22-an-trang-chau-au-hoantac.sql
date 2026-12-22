-- Hoan tac 0214: tra 3 trang Chau Au va muc menu ve nhu truoc (tu bk_0214_*).
SET NAMES utf8mb4;
UPDATE menus m JOIN bk_0214_menus b ON b.id = m.id SET m.is_visible = b.is_visible;
UPDATE pages p JOIN bk_0214_pages b ON b.id = p.id SET p.is_published = b.is_published;
SELECT slug, is_published FROM pages WHERE template = 'certification' AND slug IN ('eu-technical-file','eu-notified-body','eu-ce-training');
