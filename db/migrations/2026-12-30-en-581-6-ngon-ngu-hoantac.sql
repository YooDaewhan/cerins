-- Hoan tac 0263: xoa 6 ngon ngu moi cua bai en-581-2026-ban-ghe-ngoai-troi (giu ban VI).
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug = 'en-581-2026-ban-ghe-ngoai-troi' AND p.id NOT IN (SELECT id FROM bk_0263_posts);
SELECT locale, id, is_published FROM posts WHERE board_code = 'news' AND slug = 'en-581-2026-ban-ghe-ngoai-troi' ORDER BY locale;
