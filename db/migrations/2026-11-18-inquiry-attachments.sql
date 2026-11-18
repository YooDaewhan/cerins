-- Contact popup: list of attached files (JSON array of {name, path, size, mime}).
ALTER TABLE inquiries ADD COLUMN attachments JSON NULL AFTER message;
