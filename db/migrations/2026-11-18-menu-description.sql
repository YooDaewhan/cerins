-- Mega menu: one short description line per menu item and language (shown under group captions).
ALTER TABLE menu_translations ADD COLUMN description VARCHAR(300) NULL AFTER label;
