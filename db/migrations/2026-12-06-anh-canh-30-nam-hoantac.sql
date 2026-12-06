-- Hoan tac 0091: tra anh truot trang chu ve ban sao luu.
SET NAMES utf8mb4;
UPDATE home_slides h JOIN bk_0091_home_slides b ON b.id = h.id SET h.image = b.image;
