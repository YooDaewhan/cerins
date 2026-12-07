-- 0124: tieu de 3 bai Kien Thuc co ten nuoc/khu vuc o dau (7 ngon ngu). Chi doi cot title; slug, noi dung, tom tat giu nguyen.
--   Sao luu bk_0124_posts. Chay lai nhieu lan khong sao. Hoan tac: 2026-12-07-tieu-de-kien-thuc-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0124_posts AS SELECT id, locale, slug, title FROM posts WHERE board_code = 'news' AND slug IN ('hang-rui-ro-trung-binh-rui-ro-cao-2026','ce-eac-module-so-do-danh-gia-su-phu-hop','an-toan-do-choi-14-thi-truong');
UPDATE posts SET title = 'Việt Nam: Hàng rủi ro trung bình và rủi ro cao từ 01/07/2026' WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'vi';
UPDATE posts SET title = 'Vietnam: Medium-risk and high-risk goods from 01/07/2026' WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'en';
UPDATE posts SET title = '베트남: 2026년 7월 1일부터 중위험·고위험 상품' WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'ko';
UPDATE posts SET title = 'Вьетнам: товары среднего и высокого риска с 01.07.2026' WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'ru';
UPDATE posts SET title = 'Вьетнам: 01.07.2026 бастап орташа және жоғары тәуекелді тауарлар' WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'kk';
UPDATE posts SET title = '越南：2026年7月1日起的中等风险和高风险货物' WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'zh';
UPDATE posts SET title = 'ベトナム：2026年7月1日からの中リスク・高リスク商品' WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'ja';
UPDATE posts SET title = 'So sánh module đánh giá sự phù hợp CE và EAC' WHERE board_code = 'news' AND slug = 'ce-eac-module-so-do-danh-gia-su-phu-hop' AND locale = 'vi';
UPDATE posts SET title = 'Comparing CE and EAC conformity assessment modules' WHERE board_code = 'news' AND slug = 'ce-eac-module-so-do-danh-gia-su-phu-hop' AND locale = 'en';
UPDATE posts SET title = 'CE와 EAC 적합성 평가 모듈 비교' WHERE board_code = 'news' AND slug = 'ce-eac-module-so-do-danh-gia-su-phu-hop' AND locale = 'ko';
UPDATE posts SET title = 'Сравнение модулей оценки соответствия CE и EAC' WHERE board_code = 'news' AND slug = 'ce-eac-module-so-do-danh-gia-su-phu-hop' AND locale = 'ru';
UPDATE posts SET title = 'CE және EAC сәйкестікті бағалау модульдерін салыстыру' WHERE board_code = 'news' AND slug = 'ce-eac-module-so-do-danh-gia-su-phu-hop' AND locale = 'kk';
UPDATE posts SET title = 'CE与EAC合格评定模式对比' WHERE board_code = 'news' AND slug = 'ce-eac-module-so-do-danh-gia-su-phu-hop' AND locale = 'zh';
UPDATE posts SET title = 'CEとEACの適合性評価モジュールの比較' WHERE board_code = 'news' AND slug = 'ce-eac-module-so-do-danh-gia-su-phu-hop' AND locale = 'ja';
UPDATE posts SET title = 'An toàn đồ chơi: Tổng quan quy định toàn cầu' WHERE board_code = 'news' AND slug = 'an-toan-do-choi-14-thi-truong' AND locale = 'vi';
UPDATE posts SET title = 'Toy safety: Global regulation overview' WHERE board_code = 'news' AND slug = 'an-toan-do-choi-14-thi-truong' AND locale = 'en';
UPDATE posts SET title = '완구 안전: 전 세계 규정 개요' WHERE board_code = 'news' AND slug = 'an-toan-do-choi-14-thi-truong' AND locale = 'ko';
UPDATE posts SET title = 'Безопасность игрушек: обзор мировых требований' WHERE board_code = 'news' AND slug = 'an-toan-do-choi-14-thi-truong' AND locale = 'ru';
UPDATE posts SET title = 'Ойыншықтар қауіпсіздігі: әлемдік талаптарға шолу' WHERE board_code = 'news' AND slug = 'an-toan-do-choi-14-thi-truong' AND locale = 'kk';
UPDATE posts SET title = '玩具安全：全球法规概览' WHERE board_code = 'news' AND slug = 'an-toan-do-choi-14-thi-truong' AND locale = 'zh';
UPDATE posts SET title = '玩具の安全：世界の規制の概要' WHERE board_code = 'news' AND slug = 'an-toan-do-choi-14-thi-truong' AND locale = 'ja';
SELECT slug, locale, title FROM posts WHERE board_code = 'news' AND slug IN ('hang-rui-ro-trung-binh-rui-ro-cao-2026','ce-eac-module-so-do-danh-gia-su-phu-hop','an-toan-do-choi-14-thi-truong') ORDER BY slug, locale;
