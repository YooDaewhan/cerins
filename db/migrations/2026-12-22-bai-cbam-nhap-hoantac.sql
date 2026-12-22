-- Hoan tac 0220: xoa bai nhap CBAM.
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'cbam-mau-bao-cao-phat-thai-moi-2026';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'cbam-mau-bao-cao-phat-thai-moi-2026';
