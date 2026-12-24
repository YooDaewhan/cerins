-- Hoan tac 0234e: tra lai y 4 New Mexico.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0234e_posts b ON b.id = p.id SET p.content = b.content;
