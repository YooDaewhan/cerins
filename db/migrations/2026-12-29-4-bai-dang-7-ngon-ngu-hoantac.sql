-- Hoan tac 0249b: xoa 6 ngon ngu moi, tra 4 bai VI ve nhap, bo link nguoc o bai ISO 20816.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('bao-bi-nhua-phan-huy-sinh-hoc-cen-ts-18382-ppwr', 'iec-62920-2026-emc-bien-tan-dien-mat-troi', 'iec-60704-2-7-2026-do-on-quat-dien', 'iec-60034-14-2026-do-rung-dong-co-dien') AND p.id NOT IN (SELECT id FROM bk_0249b_posts);
UPDATE posts p JOIN bk_0249b_posts b ON b.id = p.id SET p.content = b.content, p.is_published = b.is_published;
SELECT slug, locale, is_published FROM posts WHERE board_code = 'news' AND slug IN ('bao-bi-nhua-phan-huy-sinh-hoc-cen-ts-18382-ppwr', 'iec-62920-2026-emc-bien-tan-dien-mat-troi', 'iec-60704-2-7-2026-do-on-quat-dien', 'iec-60034-14-2026-do-rung-dong-co-dien') ORDER BY slug, locale;
