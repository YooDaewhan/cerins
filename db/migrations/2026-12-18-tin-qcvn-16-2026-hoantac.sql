-- Hoan tac 0164: xoa tin QCVN 16:2026/BXD (moi ngon ngu).
SET NAMES utf8mb4;
DELETE FROM posts WHERE board_code = 'news' AND slug = 'qcvn-16-2026-bxd-vat-lieu-xay-dung';
SELECT COUNT(*) AS con_lai FROM posts WHERE board_code = 'news' AND slug = 'qcvn-16-2026-bxd-vat-lieu-xay-dung';
