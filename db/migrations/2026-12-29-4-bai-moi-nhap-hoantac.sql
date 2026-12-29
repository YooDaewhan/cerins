-- Hoan tac 0249: xoa cac dong moi them, tra noi dung cu cho dong da co.
SET NAMES utf8mb4;
DELETE p FROM posts p WHERE p.board_code = 'news' AND p.slug IN ('bao-bi-nhua-phan-huy-sinh-hoc-cen-ts-18382-ppwr', 'iec-62920-2026-emc-bien-tan-dien-mat-troi', 'iec-60704-2-7-2026-do-on-quat-dien', 'iec-60034-14-2026-do-rung-dong-co-dien') AND p.id NOT IN (SELECT id FROM bk_0249_posts);
UPDATE posts p JOIN bk_0249_posts b ON b.id = p.id SET p.title = b.title, p.summary = b.summary, p.content = b.content, p.thumbnail = b.thumbnail, p.category = b.category, p.market = b.market, p.cta = b.cta;
DELETE FROM post_industries WHERE board_code = 'news' AND slug IN ('bao-bi-nhua-phan-huy-sinh-hoc-cen-ts-18382-ppwr', 'iec-62920-2026-emc-bien-tan-dien-mat-troi', 'iec-60704-2-7-2026-do-on-quat-dien', 'iec-60034-14-2026-do-rung-dong-co-dien') AND slug NOT IN (SELECT slug FROM bk_0249_ind);
SELECT slug, locale, id, is_published FROM posts WHERE board_code = 'news' AND slug IN ('bao-bi-nhua-phan-huy-sinh-hoc-cen-ts-18382-ppwr', 'iec-62920-2026-emc-bien-tan-dien-mat-troi', 'iec-60704-2-7-2026-do-on-quat-dien', 'iec-60034-14-2026-do-rung-dong-co-dien');
