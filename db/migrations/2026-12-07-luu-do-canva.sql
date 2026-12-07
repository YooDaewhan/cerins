-- 0107: luu do theo mau Canva. Chau Au (Quy Trinh Tu Van): the mau so lon (cl-flow tiles).
--   Quan Ly Du An (Scrum): vong tron chu trinh (cl-flow cycle). Ra Soat Ho So (Tu Van) chi doi CSS.
--   Chi doi ten lop CSS trong noi dung, khong doi chu. Sao luu: bk_0107_page_translations. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0107_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id
  WHERE (p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL) OR (p.slug = 'project-management-custom-brokerage' AND p.template = 'services');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = REPLACE(pt.content, 'cl-flow wave', 'cl-flow tiles')
  WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = REPLACE(pt.content, 'cl-flow wave', 'cl-flow cycle')
  WHERE p.slug = 'project-management-custom-brokerage' AND p.template = 'services';
SELECT p.slug, pt.locale, (pt.content LIKE '%cl-flow tiles%' OR pt.content LIKE '%cl-flow cycle%') AS moi FROM page_translations pt JOIN pages p ON p.id = pt.page_id
  WHERE (p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL) OR (p.slug = 'project-management-custom-brokerage' AND p.template = 'services') ORDER BY p.slug, pt.locale;
