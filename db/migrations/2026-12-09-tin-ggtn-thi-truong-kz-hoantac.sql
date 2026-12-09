-- Hoan tac 0139: tra lai thi truong cu tu bk_0139_posts.
SET NAMES utf8mb4;
UPDATE posts p JOIN bk_0139_posts b ON b.id = p.id SET p.market = b.market;
SELECT locale, slug, market FROM posts WHERE board_code = 'news' AND slug = 'kazakhstan-ggtn-giay-phep-su-dung' ORDER BY locale;
