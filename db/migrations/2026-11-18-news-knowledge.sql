-- "Kiến Thức" articles (category = 'knowledge'): article type and topics.
-- kind: compare | guide | experience ; topics: comma separated, e.g. "TR CU, CE"
ALTER TABLE posts
  ADD COLUMN kind VARCHAR(20) NULL DEFAULT NULL AFTER market,
  ADD COLUMN topics VARCHAR(255) NULL DEFAULT NULL AFTER kind;
