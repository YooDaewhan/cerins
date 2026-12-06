-- Hoan tac 0087: xoa muc Thu Vien khoi menu.
SET NAMES utf8mb4;
DELETE t FROM menu_translations t JOIN menus m ON m.id = t.menu_id WHERE m.url = '/library';
DELETE FROM menus WHERE url = '/library';
