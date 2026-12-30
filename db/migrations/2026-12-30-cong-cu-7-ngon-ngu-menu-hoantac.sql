-- Hoan tac 0264: xoa ten menu /tools cua ko, ru, kk, zh, ja them o 0264.
SET NAMES utf8mb4;
SET @m := (SELECT id FROM menus WHERE url = '/tools' LIMIT 1);
DELETE FROM menu_translations WHERE menu_id = @m AND locale IN ('ko', 'ru', 'kk', 'zh', 'ja') AND id NOT IN (SELECT id FROM bk_0264_menu_tr);
SELECT locale, label FROM menu_translations WHERE menu_id = @m ORDER BY locale;
