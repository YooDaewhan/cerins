-- Hoan tac 0179: tra cot kind ve nhu truoc (tu bk_0179_posts_kind).
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0179_posts_kind b ON b.id = p.id SET p.kind = b.kind;
SELECT kind, COUNT(DISTINCT slug) AS so_bai FROM posts WHERE board_code = 'news' AND category = 'knowledge' GROUP BY kind ORDER BY kind;
