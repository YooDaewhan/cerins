-- Hoan tac 0124: tra tieu de 3 bai Kien Thuc ve ban sao luu bk_0124_posts.
SET NAMES utf8mb4;
UPDATE posts t JOIN bk_0124_posts b ON b.id = t.id SET t.title = b.title;
SELECT slug, locale, title FROM posts WHERE board_code = 'news' AND slug IN ('hang-rui-ro-trung-binh-rui-ro-cao-2026','ce-eac-module-so-do-danh-gia-su-phu-hop','an-toan-do-choi-14-thi-truong') ORDER BY slug, locale;
