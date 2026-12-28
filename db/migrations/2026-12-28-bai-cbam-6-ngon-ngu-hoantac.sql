-- Hoan tac 0248: xoa 6 ngon ngu moi them (giu ban VI).
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug = 'cbam-mau-bao-cao-phat-thai-moi-2026' AND p.id NOT IN (SELECT id FROM bk_0248_posts);
