-- Hoan tac 0168b
SET NAMES utf8mb4;
UPDATE menus m JOIN bk_0168b_menus b ON b.id = m.id SET m.parent_id = b.parent_id, m.sort_order = b.sort_order, m.is_visible = b.is_visible;
SELECT 'ok' AS hoan_tac;
