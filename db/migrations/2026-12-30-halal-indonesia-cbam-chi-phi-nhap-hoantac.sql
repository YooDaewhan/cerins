-- Hoan tac 0257: xoa 2 bai moi + nganh, tra noi dung bai CBAM cu.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('indonesia-halal-quan-ao-giay-dep-do-gia-dung-2028', 'cbam-tinh-chi-phi-gia-tri-mac-dinh') AND p.id NOT IN (SELECT id FROM bk_0257_posts);
DELETE FROM post_industries WHERE board_code = 'news' AND slug IN ('indonesia-halal-quan-ao-giay-dep-do-gia-dung-2028', 'cbam-tinh-chi-phi-gia-tri-mac-dinh') AND slug NOT IN (SELECT slug FROM bk_0257_ind);
UPDATE posts p JOIN bk_0257_cu b ON b.id = p.id SET p.content = b.content;
SELECT slug, locale, id, is_published FROM posts WHERE board_code = 'news' AND (slug IN ('indonesia-halal-quan-ao-giay-dep-do-gia-dung-2028', 'cbam-tinh-chi-phi-gia-tri-mac-dinh') OR slug = 'cbam-mau-bao-cao-phat-thai-moi-2026') ORDER BY slug, locale;
