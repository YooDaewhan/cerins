-- Hoan tac 0116 sua: xoa dong page_translations moi tao (khong co trong sao luu bk_0116).
SET NAMES utf8mb4;
DELETE pt FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug IN ('faq', 'certificate-verification') AND pt.id NOT IN (SELECT id FROM bk_0116_page_translations);
