# CERINS website – Bàn giao cho Claude Code

Cập nhật: 22/12/2026 · Người phụ trách: Brian (Van Phuc), Operation Manager, CERINS Vietnam

**Tình trạng:** web gần hoàn thành. Bản mới nhất **0275** (đã cài, đã kiểm tra 02/01/2027). Brian 21/12: không sửa chữ/bố cục nữa, chỉ thay/thêm hình và làm những việc Brian giao cụ thể. Việc lớn còn lại: chuyển tên miền sang cerins.net (mục 6).

Nhật ký chi tiết từng bản đã cài (nguồn bài, công cụ, tag, migration): **`docs/nhat-ky-ban-cai.md`**. Lịch sử code: `git log`, tag `truoc-XXXX`.

---

## 1. Dự án

| Mục | Thông tin |
|---|---|
| Web đang chạy | https://new.cerins.net (sẽ chuyển sang **cerins.net**, không giữ new.cerins.net). Web cũ www.cerins.net = Apache 2.4.25 sau Caddy |
| Repo | `YooDaewhan/cerins` (GitHub), nhánh trên server: **`v3`** |
| Stack | Next.js 16 (App Router), React 19, Tailwind CSS v4, **MySQL 8.4**, CMS admin tự viết |
| Server | `cerins@115.178.66.69`, SSH port **2222**, thư mục `/home/cerins/cerins`, chạy bằng **pm2** (app `cerins`). Chỉ đăng nhập được từ mạng công ty |
| Ngôn ngữ web | vi, en, ko (mặc định, không có tiền tố URL), ru, kk, zh, ja |
| Admin | `/[locale]/admin` – trang, tin tức, menu, đối tác, hero slides, site assets, video chúc mừng |

### Cấu trúc chính cần biết
- `app/[locale]/page.tsx` – trang chủ: Hero → Dịch vụ (`ServiceBento`) → Bản đồ tự chạy (`ServiceFlatMap`, 6 nước) → Vì sao chọn CERINS (`ServiceValues`, dải "Khách Hàng Và Dự Án") → Tin Tức Mới Nhất (`NewsRoom`, thẻ ảnh chạy).
- `src/lib/siteText.ts` – chữ giao diện. ko/en/vi đầy đủ; ru/kk/zh/ja dùng EN rồi ghi đè từng phần. Menu xổ: `src/lib/megaMenu.ts` + `components/Header.tsx`.
- `src/lib/seoTitle.ts` – tiêu đề "<tên> | CERINS". `proxy.ts` – `MOVED_PAGES` (301 trang đã ẩn), `x-locale`, `x-pathname`.
- `components/PageHero.tsx` + `HeroSlides.tsx` – banner trang con; `hero_image` nhiều link cách nhau bằng `|` → ảnh trượt.
- `src/lib/sanitizeHtml.ts` – `sanitizePostHtml`; mọi nội dung bài/trang phải qua hàm này trước khi ghi DB. Bộ lọc **bỏ thuộc tính `data-*`** (trừ iframe công cụ `/tools/…` có `data-cerins-tool`).
- Trang dạng landing: nội dung có `cl-sec` → `app/[locale]/[slug]`, `certification/[country]/[item]`… hiển thị không menu trái.
- Lưu đồ: `<ol class="steps …">` nhiều kiểu (arrow, decide, timeline, zigzag, stair, orbit, ribbon, frame, g-* cho Giám Định); bước cuối `class="hl"`. Bảng `table.tbl` / `table.tbl-nb`; đoạn mở đầu `p.lead`. Mỗi bài tin/Kiến Thức có bộ class riêng cuối `app/globals.css` – **đổi kiểu giữa các bài**.
- Tin tức `app/[locale]/news/[id]`: Tin Tức (ảnh gom lên đầu – `splitNewsMedia`) và Kiến Thức (`knowledgeBody`, mục lục trái). Nhãn nước `src/lib/markets.ts`, loại bài/ngành `src/lib/knowledge.ts`.

### Dữ liệu
- `posts` (khóa board_code, locale, slug; category, market, cta, is_published…). Ngành ở bảng riêng `post_industries`.
- `pages` + `page_translations` – **cột content lưu dạng JSON_QUOTE** (trong DB là `href=\"…\"`); ghi bằng `JSON_QUOTE('…')`, sửa chuỗi bằng LOCATE, không dùng REGEXP_REPLACE.
- `partners` = danh sách khách hàng trang chủ (23 tên, thứ tự 101–123). `site_assets` `country_bg:<slug>` = ảnh nền bản đồ.
- Tài khoản DB của web **không ALTER được bảng** → thêm cột thì làm bảng phụ. Không có sudo mysql: script dùng thông tin DB trong `.env` (hàm `chay_sql` trong các file `cai-*.sh`).
- Nội dung trang viết bằng file `db/content/<trang>-<ngôn ngữ>.html`, sinh migration bằng script TS gọi `sanitizePostHtml` (mẫu: `D:\Claude\cong-cu\tao-sql.ts`). Mỗi migration có bảng sao lưu `bk_XXXX_*` + file `-hoantac.sql`.
- Thêm dòng ngôn ngữ thiếu: `SET @t := MAX(id)+1` rồi INSERT … WHERE NOT EXISTS, sau đó UPDATE (không dựa vào UPDATE khi dòng chưa có).

### Triển khai
1. Làm việc trong worktree `D:\Claude\wt-0202` hoặc thư mục chính `D:\cerins-website` (đã đồng bộ 22/12; thay đổi cũ "gỡ tư vấn đợt 1" ngày 16/12 cất ở `git stash` "cu-16-12-go-tu-van-dot-1", 2 file SQL ở `D:\Claude\cerins-patches\cu-16-12\` – không dùng nữa). Trước khi làm luôn `git pull --ff-only`.
2. `git fetch` + `git pull --ff-only` → tag `truoc-XXXX` → commit (chỉ `git add` file của mình; người commit `cerinsvn`; cuối thư `Co-Authored-By`) → `git push origin HEAD:v3` + push tag. **Push xong mới đưa lệnh cho Brian.**
3. Script `cai-XXXX.sh` / `hoantac-XXXX.sh` (xuống dòng LF) ở `D:\Claude\cerins-patches\`: `git merge --ff-only origin/v3`, chạy migration, `npm run build`, `pm2 restart cerins`. Brian chạy:
   `scp -P 2222 D:\Claude\cerins-patches\<file>.sh cerins@115.178.66.69:~/cerins-patches/; if ($?) { ssh -t -p 2222 cerins@115.178.66.69 "bash -lic 'bash ~/cerins-patches/<file>.sh'" }`
4. Kiểm tra web thật: `node D:\Claude\cong-cu\cdp.mjs <url> <out.png> <w> <h> "<js|@file>" <ms>` (JS trả `JSON.stringify(...)`), 7 ngôn ngữ, 1280 và 390.
5. Mockup: `D:\cerins-web-mockup\<bản>-<tên>\`. Video/file lớn chép thẳng lên server, không vào git.

---

## 2. Quy tắc làm việc (Brian đã yêu cầu – bắt buộc)

1. **Mockup trước, chờ duyệt, rồi mới làm.** Gửi ảnh chụp bản chạy thử; không tự làm khi chưa được đồng ý.
2. **Mỗi thay đổi có đường lùi:** tag `truoc-XXXX` + bản hoàn tác; mỗi thay đổi 1 commit rõ ràng.
3. **Kiểm tra trên web thật trước khi báo xong** – các phần liên quan, 7 ngôn ngữ, máy tính (cả 1280×720) và điện thoại.
4. **Không tự thêm hay đổi chữ hiển thị trên web.** Không bịa số liệu.
5. **Nguồn chỉ lấy từ văn bản chính thống** (luật, cơ quan nhà nước, bản tiêu chuẩn). Không dùng bài báo/công ty khác. Văn bản quy chuẩn có sẵn trong Dropbox `~Cerins VN\11. GLOBAL STANDARDS AND REGULATIONS` (bản trên máy: `D:\Dropbox\GLOBAL STANDARDS AND REGULATIONS`, nhiều file chỉ online → đọc qua Dropbox) – tìm ở đó trước. Bài Kiến Thức tiêu chuẩn chỉ dùng phần công khai.
6. Chỗ trình bày được bằng lưu đồ thì dùng lưu đồ, đổi kiểu giữa các bài.
7. **Tiếng Việt:** Title Case cho tiêu đề/menu/nút; không kèm tiếng Anh trong ngoặc; không lưu chữ IN HOA trong admin.
8. **Lệnh PowerShell cho Brian:** không lồng dấu ngoặc kép; gom bước vào file `.sh`.
9. **Không gõ mật khẩu thay Brian.** Brian tự đăng nhập (admin, sudo, SSH). Claude không tự SSH.
10. **Không đụng vào QMS** `qms.cerins-vn.com`.
11. Brian trao đổi bằng tiếng Việt; báo cáo ngắn gọn: kết quả và việc anh cần làm.
12. Ảnh: ưu tiên ảnh thật của Brian / ảnh có bản quyền rõ; ảnh đại diện tin không chữ, không quốc huy; ảnh có nhân viên chỉ dùng trong tin tức. Banner Brian tự thiết kế, Claude chỉ cắt + cài.
13. **Mỗi bài làm xong gửi Brian 1 file HTML tiếng Việt để xem lại** (Brian 29/12): `node D:\Claude\cong-cu\tao-file-xem-lai.mjs <spec.json>` → `D:\cerins-web-mockup\<bản>-<tên>\xem-lai-*.html` (mẫu spec: `D:\cerins-web-tintuc\bai-29-12\xem-lai-spec.json`).

---

## 3. Quyết định nội dung đã chốt

- **Kinh nghiệm 30+ năm, từ 1994**; Giới Thiệu: "thành lập năm 2006, kế thừa kinh nghiệm chứng nhận tại Nga từ năm 1994".
- **7 văn phòng tại 7 quốc gia:** Seoul (trụ sở), Moscow, Almaty, Tashkent, Shanghai, Gujarat, TP. Hồ Chí Minh.
- **CERINS là tổ chức chứng nhận (ISO/IEC 17065) – không tư vấn.** Không dùng CTA "CERINS tư vấn…"; bài Tin Tức/Kiến Thức không có thanh CTA. Đã gỡ: thông quan/Logistics, Lập Hồ Sơ Kỹ Thuật (→ Đào Tạo), Trung Quốc/Ấn Độ chứng nhận (CCC/BIS), các trang dịch vụ CE (Châu Âu chỉ còn Hướng Dẫn Dấu CE).
- **Phạm vi công nhận:**
  - Nga **RA.RU.11НК31** – chỉ TR CU 010/2011 và 032/2013.
  - Kazakhstan: CB **KZ.O.02.E1097** (15/06/2022–15/06/2027) – TR CU 004, 010, 016, 020, 032, TR EAEU 037 + hệ quốc gia; phòng thử nghiệm **KZ.T.04.E1118** (22/06/2022–22/06/2027). Số 0329/1865 trong brochure là cũ.
  - TR CU 012/2011 (Ex) ngoài phạm vi → trang Ex không nhắc vai trò CERINS.
  - **CERINS VN chưa được chỉ định** → chỉ "hỗ trợ chuẩn bị hồ sơ, phối hợp tổ chức được chỉ định". Không chứng nhận EAC cho đồ chơi.
- **Liên hệ:** inquiry@cerins.net cho mọi văn phòng/ngôn ngữ (Tra Cứu VN giữ vncerins@cerins.net). VN +84 28 3620 2526, TQ +86 21 5039 0399. Mạng xã hội: Facebook, LinkedIn. Nút chat: VI Zalo + WhatsApp +84 976 355 425, EN WhatsApp +91 90337 90007, ZH WeChat (`src/lib/social.ts`).
- **Trang chủ "Vì Sao Chọn CERINS":** không đưa số chưa có căn cứ (1,000+ dự án, 0 lô bị từ chối…).
- Pháp lý: Chính Sách Bảo Mật + Điều Khoản Sử Dụng – người vận hành CERINS Co., Ltd. (Seoul), liên hệ compliance@cerins.net.

---

## 4. Cần nhớ khi sửa

- MySQL 8.4 + content JSON_QUOTE: xem mục 1 Dữ liệu (bài học 0219).
- Bộ lọc HTML bỏ `data-*` → bảng điện thoại dùng `span` làm nhãn.
- Chunk CSS đổi tên sau mỗi build → mockup chèn nội dung vào trang thật bằng `cdp.mjs` thay vì lưu HTML tĩnh.
- Canva hay lỗi/chèn chữ vào ảnh, hết lượt AI → luôn xem ảnh trước khi dùng.
- EUR-Lex chặn bot: lấy văn bản EU qua publications.europa.eu (CELEX).
- Bài Brian gửi kèm câu "Cần tư vấn…" → bỏ (Brian chốt 24/12 với REACH, EUDR). Ảnh Lumo hay có chữ → xóa chữ hoặc cắt trước khi dùng.
- Tài khoản MySQL của web không tạo được database (ERROR 1044) → muốn chạy thử migration trên database riêng thì tải file mysqldump bảng về máy, dựng MySQL 8.4 bản nén (cổng 3399, 127.0.0.1), thử, rồi script thật đối chiếu sha256 migration + md5 các dòng cần sửa (mẫu `cai-0273b.sh`, `thu-0273-tren-may.sh`). Bash `set -o pipefail` + `diff` (mã 1 khi khác) làm script dừng im lặng; mysql.exe Windows in CRLF.
- Bảng `.ctb` bản RU/KK dễ tràn ở 390px → CSS riêng cho bài (`:has(...)`, `hyphens:auto`, `table-layout:fixed`).

---

## 5. Nhật ký gần nhất

| Bản | Nội dung | Trạng thái |
|---|---|---|
| 0275 | **Đợt 2 – 4 bài 7 ngôn ngữ** ngày 02/01/2027 (Brian duyệt, nguồn `D:/cerins-web-mockup/dot-2-noi-dung-5-bai.md`, dòng [KIỂM] đối chiếu văn bản gốc): `ban-may-vao-thuy-si-tu-20-01-2027` (ch, machinery), `pin-thao-duoc-ho-chieu-pin-eu-18-02-2027` (eu, electrical), `an-do-bis-nhom-qco-so-6559-2026` (in, không ngành), `fcc-phong-thu-nghiem-nuoc-co-di-co-lai-2028` (us, electrical). Bài Thái Lan bỏ (thiếu văn bản TIS 2753/2981/3059). Thị trường mới `th`, `ch` trong `markets.ts`. CSS bảng 390px riêng 4 bài cuối globals.css. **Ảnh đại diện tạm** (Pexels có sẵn, Canva hết lượt AI) – Brian sẽ gửi ảnh thay: chỉ cần thay 4 file `public/images/news/{thuy-si-may-anh,pin-thao-duoc-anh,nhom-an-do-anh,fcc-phong-thu-nghiem-anh}.jpg`. Công cụ + bản dịch `D:/cerins-web-tintuc/dot2-2027-01/`, xem lại `D:/cerins-web-mockup/dot2-5-bai-vi/`, ảnh `D:/cerins-web-mockup/dot2-4-bai-7-ngon-ngu/` | Đã cài, kiểm tra 02/01 (28 trang × 1280/390, không tràn, nhãn thị trường, link nội bộ đúng ngôn ngữ) |
| 0274 | **Đăng bài A** `800-tieu-chuan-hai-hoa-quy-dinh-may-eu-2023-1230` 7 ngôn ngữ, ngày 02/01/2027 (Brian duyệt): bản VI đã sửa ở 0273 + 6 bản dịch `D:/cerins-web-tintuc/dot1-2027-01/bai-a/`; ảnh thư viện "used machines.jpg" → `may-eu-tieu-chuan-hai-hoa-anh.jpg` (Canva hết lượt AI); ngành machinery. Bài `quy-dinh-may-eu-2023-1230-ap-dung-20-01-2027` 7 ngôn ngữ: câu "Xem thêm bài …" cuối ý 4 "Theo dõi tiêu chuẩn hài hòa". Migration tự kiểm tra, tự trả về `bk_0274_posts`. Công cụ `D:/cerins-web-tintuc/dot1-2027-01/dang-a/`, xem lại `D:/cerins-web-mockup/0274-dang-bai-may-eu/` | Đã cài, kiểm tra 02/01 (bài A + link 7 ngôn ngữ × 1280/390, không tràn, danh sách tin) |
| 0273 | Đợt 1 sửa 2 bài theo EUR-Lex (Brian 02/01/2027). **Bài B** `nhan-hang-xuat-khau-eu-2027` 7 ngôn ngữ, phần CLP theo Quy định (EU) 2026/2655 (Công báo 29/12/2026, hiệu lực 18/01/2027; định dạng nhãn 19/07/2028; điều khoản nhãn khác 19/01/2030; đổi nhãn 6 → 15 tháng), dòng thời gian CLP 19/07/2028 đặt trước PPWR, tài liệu tham khảo, "cập nhật đến 01/2027". **Bài A** nháp `800-tieu-chuan-…` VI đối chiếu QĐ (EU) 2026/2813 (Công báo 31/12/2026): số đúng (793; 1/93/699; 553; 59; 388; 236 – đếm bằng `D:/cerins-web-tintuc/tr-cu-032-may-eu/dem-oj-2026-2813.py`), thêm 4 chỗ chữ (Brian duyệt), link EUR-Lex; **vẫn nháp**, 6 bản dịch đã sửa ở `D:/cerins-web-tintuc/dot1-2027-01/bai-a/` (dùng khi đăng). Migration tự kiểm tra 8 dòng, sai thì tự trả về `bk_0273_posts`. Tài khoản DB `cerins` **không CREATE DATABASE** → đã thử trên máy (MySQL 8.4.11 bản nén, file sao lưu posts tải từ server), cài bằng `cai-0273b.sh` (đối chiếu sha256 migration + md5 8 dòng). Sao lưu posts: `~/cerins-patches/sao-luu/` | Đã cài, kiểm tra 02/01 (bài B 7 ngôn ngữ × 1280/390, không tràn; bài A 404, không có trong danh sách) |
| 0272 | **Bỏ đăng nhập khỏi giao diện khách** (Brian 31/12: khách không cần đăng nhập): popup Liên Hệ bỏ dòng "Đã có tài khoản? Gửi yêu cầu chi tiết" (7 ngôn ngữ, chỉ còn nút Gửi); chân trang bỏ link Đăng Nhập. Trang /login, /requests, /mypage vẫn còn, chỉ không có link; nhân viên/admin vào `/<l>/admin`. Mockup bản gọn trang Yêu Cầu Dịch Vụ (không dùng) `D:/cerins-web-mockup/0272-dang-nhap-yeu-cau-dich-vu/` | Đã cài, kiểm tra 31/12 (popup + chân trang 7 ngôn ngữ × 1280/390, không còn link, không tràn) |
| 0271 | **Mọi nút Liên Hệ mở popup** (Brian 31/12 – trước đó nút trang công cụ, nút trong công cụ rủi ro VN, link trang Tìm Kiếm dẫn sang /contact): `ContactButton`; công cụ trong iframe gửi `postMessage({type:"cerins-open-contact"})` → `ContactModal` mở. Trang /contact vẫn giữ (mở thẳng). Cuối popup: "Văn phòng khu vực" – email, số chat theo ngôn ngữ (`CHAT_CONTACTS`), 7 văn phòng + điện thoại (`src/lib/contactDirectory.ts`, dùng chung với trang Liên Hệ). Ô Dịch Vụ trong popup: bỏ Tư Vấn, Logistics → Thử Nghiệm, Đào Tạo (7 ngôn ngữ). Mockup `D:/cerins-web-mockup/0271-lien-he-popup/` | Đã cài, kiểm tra 31/12 (popup 7 ngôn ngữ × 1280/390, không tràn; nút trang công cụ, công cụ rủi ro, Tìm Kiếm mở popup, không rời trang) |
| 0270 | (a) Công cụ **Tra Cứu Mức Rủi Ro VN** đủ 7 ngôn ngữ: giao diện ko/ru/kk/zh/ja (thuật ngữ theo bài rủi ro), tên sản phẩm hiện EN (dữ liệu QMS chỉ VI/EN), khách gõ tên EN/VI hoặc mã HS; "Cách Dùng" ghi ngôn ngữ nhập, ru/kk "HS". (b) Bài `hang-rui-ro-trung-binh-rui-ro-cao-2026` 7 ngôn ngữ, mục 07: dòng link → `/<l>/tools/rui-ro-vn` trước hình minh họa (`bk_0270_posts`). Brian 31/12 duyệt mockup `D:/cerins-web-mockup/0270-rui-ro-7-ngon-ngu/` | Đã cài (lần 2 – lần 1 chưa chạy), kiểm tra 31/12 (công cụ + bài + danh sách, 7 ngôn ngữ × 1280/390, không tràn, khung tự co; danh sách hết câu "giao diện tiếng Anh") |
| 0269 | Công cụ mới **Tra Cứu Mức Rủi Ro Hàng Hóa Việt Nam** `/vi|en/tools/rui-ro-vn` (Brian 31/12 duyệt mockup `D:/cerins-web-mockup/0269-tra-cuu-rui-ro-vn/`): tên/mã HS (4–10 số, có/không dấu) → chỉ rủi ro cao/trung bình; chi tiết → nút "Liên Hệ CERINS" trong công cụ (Brian muốn, ngoại lệ so với 0261). Dữ liệu tĩnh `public/tools/rui-ro-vn/du-lieu-rui-ro.json` (1.056 dòng, gzip ~96 KB) từ Excel QMS bản rà soát song ngữ 24/12 (`D:/QMS revise/Tra cuu hang hoa/`), chạy lại `D:/cerins-web-tintuc/cong-cu-rui-ro-vn/tao-du-lieu.py` khi QMS cập nhật; web không kết nối QMS. Không tìm thấy → "Chưa có trong dữ liệu tra cứu" (BCT 33 còn thiếu nhiều). Thị trường `vn`, biểu tượng `risk`. Công cụ VI/EN; trang 7 ngôn ngữ (ko/ru/kk/zh/ja nhúng EN + câu "giao diện tiếng Anh", cả trang danh sách). Bài hang-rui-ro… chưa link sang công cụ | Đã cài, kiểm tra 31/12 (7 ngôn ngữ × 1280/390, không tràn, khung tự co, sitemap) |
| 0268 | Công cụ **Kiểm Tra Nhanh CBAM** đủ 7 ngôn ngữ (Brian 31/12 duyệt mockup `D:/cerins-web-mockup/0268-cbam-7-ngon-ngu/`; thuật ngữ theo bài CBAM đã dịch). Bài `cbam-mau-bao-cao-phat-thai-moi-2026` ko/ru/kk/zh/ja: nhúng `?lang=<l>`, link "mở trang riêng" → `/<l>/tools/cbam` (`bk_0268_posts`). Trang danh sách /tools: câu "giao diện tiếng Anh" chỉ hiện khi còn công cụ đang hiện chưa có ngôn ngữ đó (hiện: không còn) | Đã cài, kiểm tra 31/12 (trang công cụ + bài + danh sách, 7 ngôn ngữ × 1280/390, khung tự co, không tràn) |
| 0267 | Công cụ **EUDR** đủ 7 ngôn ngữ (Brian 31/12 duyệt mockup `D:/cerins-web-mockup/0267-eudr-7-ngon-ngu/`): giao diện, kết quả mã HS (`hIn/hLate` dạng hàm cho trật tự câu), kiểm tra từng lô, bản đồ, GeoJSON/phiếu kiểm tra; ru/kk dấu phẩy + "га" (`t.ha`). File Excel mẫu giữ song ngữ VI/EN. Bài EUDR ko/ru/kk/zh/ja: nhúng `?lang=<l>`, link "mở trang riêng" → `/<l>/tools/eudr` (`bk_0267_posts`) | Đã cài, kiểm tra 31/12 (trang công cụ + bài, 7 ngôn ngữ × 1280/390, khung tự co, không tràn) |
| 0266 | Công cụ **EN 581** đủ 7 ngôn ngữ (Brian 31/12 duyệt mockup `D:/cerins-web-mockup/0266-en581-7-ngon-ngu/`): chữ giao diện + tên phép thử/ghi chú ko/ru/kk/zh/ja (bảng `X` khóa = chữ EN trong `tests()`; thuật ngữ theo bài EN 581 đã dịch). Bài EN 581 ko/ru/kk/zh/ja: nhúng `?lang=<l>`, link "Mở công cụ ở trang riêng" → trang công cụ cùng ngôn ngữ (`bk_0266_posts`) | Đã cài, kiểm tra 31/12 (trang công cụ + bài, 7 ngôn ngữ × 1280/390, khung tự co, không tràn) |
| 0265 | Công cụ **Kiểm Tra Số Container** đủ 7 ngôn ngữ (Brian 31/12 duyệt mockup `D:/cerins-web-mockup/0265-container-7-ngon-ngu/`): bảng chữ ko/ru/kk/zh/ja trong file công cụ, `langs` trong `tools.ts` → `?lang=` theo ngôn ngữ trang, bỏ câu "giao diện tiếng Anh" ở trang công cụ đã dịch (trang danh sách vẫn giữ đến khi dịch hết); "Cách Dùng" đổi tên nút theo chữ đã dịch; bảng tính vừa 390px. Bản dịch Claude làm, nên nhờ văn phòng đọc lại | Đã cài, kiểm tra 31/12 (7 ngôn ngữ × 1280/390, khung tự co, không tràn; công cụ khác vẫn nhúng EN) |
| 0264 | **Công Cụ Tra Cứu 7 ngôn ngữ** (Brian 30/12 duyệt mockup `D:/cerins-web-mockup/0264-cong-cu-7-ngon-ngu/`): chữ trang ko/ru/kk/zh/ja, tên menu Tin Tức 5 ngôn ngữ; khung công cụ ko/ru/kk/zh/ja = bản EN (`?lang=en`) + câu "giao diện tiếng Anh"; noindex chỉ `/tools/*.html` (trang /tools tiếng Hàn được lập chỉ mục khi lên tên miền chính; new.cerins.net vẫn noindex toàn bộ vì không phải tên miền chính). Ảnh `that/` | Đã cài, kiểm tra 31/12 (/tools + en581 7 ngôn ngữ × 1280/390, không tràn, menu có mục; 4 công cụ 200 × 7 ngôn ngữ, cbam-chi-phi 404 vì bài chưa đăng; sitemap 7 dòng /tools) |
| 0261–0263 | **0261** bỏ nút email trong công cụ CBAM, EUDR, EN 581 (Brian 30/12) + bài `en-581-2026-ban-ghe-ngoai-troi` VI (knowledge, standard, eu, furniture; ảnh Pexels `en-581-ban-ghe-anh.jpg`; bỏ câu liên hệ, nguồn CATAS, ghi chú TLTK). **0262** trang công cụ: câu lưu ý dưới tiêu đề, **không hiện ngày cập nhật** (cả danh sách), bỏ ô Nguồn Dữ Liệu; nút VI/EN trong 5 công cụ ẩn khi nằm trong khung (`.emb`); đăng bài EN 581 VI. **0263** bài EN 581 thêm 6 ngôn ngữ (nhúng `?lang=en`, link `/en/tools/en581`). Công cụ `D:/cerins-web-tintuc/bai-30-12-en581/` | Đã cài, kiểm tra 30/12 (bài 7 ngôn ngữ × 390/1280, không tràn; trang công cụ VI/EN) |
| 0260 | Công cụ **EN 581** (bàn ghế ngoài trời, `public/tools/en581/cong-cu-en581.html` từ `D:/bai website/en-581/`) vào trang Công Cụ Tra Cứu: `/vi|en/tools/en581`, biểu tượng `furniture`. Brian 30/12 "đưa lên luôn" – không chờ bài; bài `en-581-2026-ban-ghe-ngoai-troi` **chưa cài** (link bài tự hiện khi đăng). Tên/mô tả/nguồn Claude soạn theo chữ trong công cụ. Ảnh `D:/cerins-web-mockup/0260-cong-cu-en581/that/` | Đã cài, kiểm tra 30/12 (VI/EN 1280/390, bộ thử 4/4 trên web, khung tự co; ko/ru/kk/zh/ja 404 + menu không có như 0259; sitemap, canonical, noindex file gốc) |
| 0259 | Trang **Công Cụ Tra Cứu** `/vi/tools`, `/en/tools` (Brian 30/12 duyệt mockup + kiểu Thẻ/Bảng, tìm kiếm, lọc thị trường; nhớ kiểu xem localStorage) + trang riêng `/[vi|en]/tools/<slug>` (cbam, cbam-chi-phi, eudr, container). Danh sách công cụ: `src/lib/tools.ts` (thêm công cụ = thêm 1 mục); `requiresPost` → Tính Chi Phí CBAM chỉ hiện khi bài đã đăng. Công cụ mới `public/tools/container/cong-cu-container.html` (0259a). Menu Tin Tức: `/tools` sau Thư Viện (vi/en; `LOCALE_ONLY_PAGES.tools`). Sitemap + X-Robots-Tag noindex cho `/tools/*`. Link "Mở công cụ ở trang riêng" trong bài CBAM, EUDR (vi, en) + bài CBAM chi phí (vi) → trang công cụ. Mặc định (Brian chưa trả lời): chưa có EN 581, giữ nút Liên Hệ, giữ tiêu đề trong khung. Mockup `D:/cerins-web-mockup/0259-cong-cu-tra-cuu/` | Đã cài, kiểm tra 30/12 (VI/EN 1366/1920/375, bộ thử container 8/8 trên web, khung tự co, menu vi/en có – ko/ru không, ngôn ngữ khác 404, bài CBAM/EUDR link mới vi/en) |
| 0258 | Brian 30/12 "bỏ hẳn mấy cái liên hệ trong bài viết": bỏ câu liên hệ inquiry@cerins.net khỏi thân bài, 12 bài đã đăng × 7 ngôn ngữ (TR CU 010 bản kk vốn không có) + 2 bài nháp 0257. Bài KC/SNI/SABER giữ câu "làm việc với tổ chức chứng nhận được … chỉ định", chỉ cắt phần CERINS + liên hệ. Email chân trang, nút email trong công cụ CBAM/EUDR không đổi. **Từ nay bài mới không có câu liên hệ.** `bk_0258_posts` | Đã cài, kiểm tra 30/12 (84 trang: hết câu liên hệ, không đoạn rỗng, 3 bài KC/SNI/SABER còn câu tổ chức chỉ định) |
| 0257 | 2 bài mới (Brian 30/12, nguồn `D:/bai website/{indonesia-halal,cbam-chi-phi}`), **chỉ VI, nháp, chưa ảnh đại diện** (Brian gửi sau; không dùng hinh-*.png): Halal Indonesia hàng tiêu dùng 18/10/2028 (regulation, id, textile – chưa có ngành da giày/gia dụng, đã hỏi), CBAM tính chi phí (knowledge, kind guide, eu) + công cụ `public/tools/cbam/cong-cu-chi-phi-cbam.html`. **Bài CBAM chưa đăng trước 05/01/2027** (chờ giá quý 4/2026 Brian gửi). Cùng lượt: bài `cbam-mau-bao-cao-phat-thai-moi-2026` 7 ngôn ngữ câu "Cần tư vấn…" → câu liên hệ chuẩn; `cong-cu-cbam.html` đổi chữ nút/thư (không tư vấn). Còn chờ: link từ bài CBAM cũ sang bài mới (thêm khi bài mới đăng, dưới công cụ kiểm tra nhanh). Công cụ `D:/cerins-web-tintuc/bai-30-12/`, xem lại `D:/cerins-web-mockup/0257-halal-indonesia-cbam-chi-phi/` | Đã cài, kiểm tra 30/12 (bài cũ 7 ngôn ngữ, công cụ cũ + mới 390/1280, khung tự co, 2 bài nháp ẩn với khách); chờ Brian trả lời 4 câu hỏi + giá Q4 |
| 0255 | Chứng Nhận Việt Nam bước 04: biểu tượng tàu → khiên (`cl-ico-shield`); khối "Đánh Giá Rủi Ro & Hồ Sơ Kỹ Thuật" (europe 7 ngôn ngữ, cemark vi/en/ko/zh) → "Đào tạo các tiêu chuẩn đánh giá rủi ro và yêu cầu về hồ sơ kỹ thuật" (Brian 29/12). Brian: đoạn 3 Giới Thiệu "tư vấn đúng loại chứng nhận" giữ nguyên. **0256**: tiêu đề europe "Quy Trình Tư Vấn" → "Quy Trình Dấu CE" (7 ngôn ngữ; thanh menu trên trang tự theo h2). + phụ đề europe, thẻ dịch vụ, tên trang con cemark, dòng "Tư vấn dấu CE" → "Hướng Dẫn Dấu CE" (Brian: gom một lượt, đừng nhỏ giọt) | Đã cài 0255 + 0256, kiểm tra 29/12 (7 ngôn ngữ) |
| 0254 | Bỏ "hồ sơ kỹ thuật / thông quan" khỏi câu dịch vụ CERINS, 7 ngôn ngữ (Brian 29/12 duyệt danh sách): Giới Thiệu đoạn 2 (code), Chứng Nhận Việt Nam bước 04 → "Duy Trì", Quản Lý Dự Án 5 chỗ (bước 7 Gantt → "Thu thập hồ sơ", giữ 4 tuần), Bảo Mật mục 01, thẻ Châu Âu (meta_description europe → "Hướng dẫn dấu CE…"). `bk_0254_page_translations`.  Mockup `D:/cerins-web-mockup/0254-bo-ho-so-ky-thuat-thong-quan/` | Đã cài, kiểm tra 29/12 (5 trang × 7 ngôn ngữ) |
| 0253 | Giới Thiệu CERINS đoạn 2: bỏ "cơ quan hải quan" khỏi "làm việc trực tiếp với cơ quan hải quan và các đối tác", 7 ngôn ngữ (Brian 29/12). Còn chờ Brian: "hồ sơ kỹ thuật đến thông quan", "tư vấn đúng loại chứng nhận" (đoạn 3), ô trang chủ "thông quan suôn sẻ". Mockup `D:/cerins-web-mockup/0253-bo-co-quan-hai-quan/` | Đã cài, kiểm tra 29/12 |
| 0252 | Tầm Nhìn (Giới Thiệu) bỏ "hỗ trợ thủ tục hải quan", 7 ngôn ngữ, câu VI theo Brian 29/12 (`aboutContent.ts`). Mockup `D:/cerins-web-mockup/0252-tam-nhin/`. Cùng script: **0251b** đăng bài nhãn dệt may 7 ngôn ngữ (dịch `bai-29-12-c/dich/`, chủ đề dịch theo ngôn ngữ) + CSS bảng điện thoại (khóa link govinfo part423) | Đã cài, kiểm tra 29/12 (bài 7 ngôn ngữ × 390/1280) |
| 0251 | Bài mới nhãn dệt may xuất khẩu (Mỹ, EU, Anh, Nhật, Canada), Brian 29/12, nguồn `D:/bai website/nhan-det-may` (không đưa 2 file PowerPoint + chữ mạng xã hội lên web), **chỉ VI, nháp**, us/textile (Brian đổi từ global). Soát xét (Brian duyệt sửa): ISO "nên" → "phải ghi kèm chữ" (16 CFR 423 chỉ ASTM D5489-96c); "Dự kiến từ cuối 2027" → "trong năm 2027" (EU Have your say 16116). Ảnh thật Pexels nhãn cổ áo (đã xóa chữ cỡ) `nhan-det-may-anh.jpg`. Link: thêm dòng "Xem thêm bài yêu cầu của từng thị trường dệt may" sau đoạn mở đầu (chữ link không có trong bài), CPSC eFiling, hộ chiếu sản phẩm số → nhan-hang-xuat-khau-eu-2027. Xem lại `D:/cerins-web-mockup/0251-nhan-det-may/`. Công cụ `D:/cerins-web-tintuc/bai-29-12-c/`  **0251a** (Brian 29/12: bài insight, không phải tin tức): chuyển sang Kiến Thức (category knowledge, kind compare, topics), vẫn nháp | Đã cài 0251 + 0251a 29/12 (nháp, ẩn với khách); chờ Brian duyệt đăng + dịch 6 ngôn ngữ |
| 0250–0250b | 2 bài mới (Brian 29/12, nguồn `D:/bai website/{cpsc-efiling,an-do-bis}`), **chỉ VI, nháp**: CPSC eFiling hàng đi Mỹ (us, toys), Ấn Độ BIS S.O. 6560(E) 120 nhóm (in, electrical; thân bài theo file Brian sửa 13:18, đã đối chiếu công báo). Ảnh thật Pexels (`cpsc-efiling-anh.jpg`, `an-do-bis-anh.jpg`, đã xóa logo hãng). Link: đồ chơi → an-toan-do-choi-14-thi-truong, pin cúc áo → cpsc-button-coin-battery-ul-4200a-2026, "Xem thêm bài IEC 60335". Xem lại `D:/cerins-web-mockup/0250-2-bai-cpsc-bis/`. Công cụ `D:/cerins-web-tintuc/bai-29-12-b/` **0250b** (Brian 29/12 duyệt): đăng + 6 ngôn ngữ (dịch `bai-29-12-b/dich/`), ru/kk/ja bài CPSC không link pin cúc áo (bài đó thiếu 3 ngôn ngữ); CSS bảng điện thoại riêng 2 bài; Brian 29/12: giữ câu "CERINS hỗ trợ…" ở các bài này (đã bỏ ở 0258); link CPSC FAQ (403 với máy) Brian bấm thử đạt; chữ LinkedIn + hình: `D:/cerins-web-mockup/0250-2-bai-cpsc-bis/linkedin-2-bai.md` Hình LinkedIn kiểu trang báo bài BIS (EN, theo mẫu ShareX của Brian): `0250-2-bai-cpsc-bis/bao-bis/bao.html` → `hinh-linkedin-bao-an-do-bis.png`; bài CPSC kiểu tạp chí (mẫu ShareX 13:46, không mã vạch): `bao-cpsc/bao.html` → `hinh-linkedin-bao-cpsc-efiling.png` | Đã cài, 14 trang 200, kiểm tra 29/12 |
| 0249–0249d | 4 bài mới (Brian 29/12, nguồn `D:/bai website/<thư mục>/HUONG-DAN-CODE-*.md`), 0249 = VI nháp: bao bì phân hủy sinh học PPWR (eu, materials), IEC 62920 biến tần (global, electrical), IEC 60704-2-7 quạt (global, electrical), IEC 60034-14 động cơ (global, machinery). Ảnh = hình Facebook giữa khung 16:9 (`<thư mục>-vi.jpg`); 3 link nội bộ; link IEC 60034-14 đổi sang trang 117863 (115358 đã 404). IEC ghi 60034-14 công bố 10/11, bài ghi 09/11 – Brian 29/12: giữ 09/11. Công cụ `D:/cerins-web-tintuc/bai-29-12/`. **0249a** (Brian 29/12) bài bao bì: timeline ngang `.steps.tl-ngang` (điện thoại dọc), bỏ câu "CERINS hỗ trợ…", hình mới nền bản đồ EU (`hinh-bb/tao-hinh.mjs`, ảnh `bao-bi-phan-huy-v2-vi.jpg`). File xem lại `D:\cerins-web-mockup\0249-4-bai-nhap\xem-lai-0249-4-bai-v2.html` **0249b** (Brian 29/12 duyệt): đăng 4 bài + 6 ngôn ngữ (dịch `D:/cerins-web-tintuc/bai-29-12/dich/`), ảnh ngôn ngữ khác = bản EN (bao bì: hình mới EN; 3 bài: LinkedIn); bài động cơ ru/kk/ja không link ISO 20816 (bài đó thiếu 3 ngôn ngữ này); link ngược từ ISO 20816 (vi, en, ko, zh); CSS bảng điện thoại riêng 4 bài. Xem lại: `xem-lai-0249b-6-ngon-ngu.html` **0249c**: ảnh bài động cơ = `pump.jpg` của Brian (đã bỏ dải chữ ghi sai "2025") → `dong-co-do-rung-anh.jpg`. **0249d**: Brian không muốn nhiều hình hoạt hình liền nhau; Canva hết lượt AI → ảnh Pexels cho 3 bài còn lại (`*-anh.jpg`, gốc ở `D:/cerins-web-tintuc/bai-29-12/pexels/`), 7 ngôn ngữ | Đã cài, đã đăng 7 ngôn ngữ, kiểm tra 29/12 (28 trang × 390/1280) |
| 0246–0246d | 4 bài mới (Brian 28/12, nguồn `D:/bai website/<thư mục>`): máy CE bán vào Anh, Hàn Quốc sửa 7 KC, Indonesia SNI kính, SASO máy lạnh Ả Rập Xê Út – **cả 4 bài đã đăng 7 ngôn ngữ** (0246b/c/d). Thị trường mới `uk`, `id`; ảnh = hình Facebook (vi) / LinkedIn (en, và 5 ngôn ngữ khác) giữa khung 16:9; bỏ ghi chú TLTK; CSS bảng điện thoại riêng các bài này. Công cụ `D:/cerins-web-tintuc/bai-28-12/` | Đã cài, kiểm tra 28/12 |
| 0245–0245a | Đăng bài TR CU 032/2013 sửa đổi (QĐ 124), 7 ngôn ngữ (6 bản dịch mới), ngày đăng 28/12; ảnh `tr-cu-032.jpg` (ảnh Brian, đã xóa chữ trên biển). Bài Máy EU: đã dịch 6 ngôn ngữ (`D:\cerins-web-tintuc	r-cu-032-may-eu\dich\may-*.html`), vẫn nháp chờ Công báo 31/12 | Đã cài, kiểm tra 28/12 |
| 0244 | Bỏ ghi chú trong Tài Liệu Tham Khảo / Nguồn (chỉ giữ số hiệu + tên văn bản), 7 ngôn ngữ, 199 bài-ngôn ngữ, 554 chỗ (gồm 2 bài nháp 0240); `bk_0244_posts`; công cụ `D:\cerins-web-mockup4-bo-ghi-chu-tltk\` | Đã cài, kiểm tra 28/12 |
| 0243–0243a | Trang đọc **Kiến Thức kiểu báo** (mẫu News 2): tên mục to Playfair Display, tiêu đề lớn giữa 2 đường kẻ, cột tóm tắt + ảnh lớn, chữ cái đầu to, tiêu đề mục "08 \| TÊN MỤC" số đỏ; 0243a: đầu trang mẫu B (loại bài + tác giả đỏ, tên mục navy), bỏ dòng tác giả dưới hashtag; CSS `.n2-*` cuối globals.css | Đã cài, kiểm tra 28/12 |
| 0242–0242a | Trang đọc **Tin Tức kiểu bản tin** (mẫu News 1): dòng đầu = loại tin + thị trường (đỏ, không ngày), tiêu đề Lora giữa 2 đường kẻ, ảnh viền navy, ô mở đầu xanh nhạt có ngoặc kép, nền trắng; CSS `.n1-*`. (Brian lỡ chạy hoantac-0242 → sửa bằng `sua-0242.sh`) | Đã cài, kiểm tra 28/12 |
| 0241 | Video quy trình e-PSIC và CEC (bản EN cho 7 ngôn ngữ) dưới tiêu đề mục 06 Quy Trình của 2 trang Giám Định Bắt Buộc Ấn Độ; 720p, preload none, ảnh bìa | Đã cài, kiểm tra 26/12 |
| 0240–0240b | Bài TR CU 032 sửa đổi + bài 800 tiêu chuẩn Máy EU: nháp (TR CU 032 đăng ở 0245; máy EU chỉ đăng khi Brian báo, sau 31/12) | Đã cài |
| 0237–0238 | Bài PFAS Mỹ và PSC trẻ em thêm 6 ngôn ngữ (en, ko, ru, kk, zh, ja), đã đăng; CSS bảng riêng bài PSC (`:has(a[href*="kodomoPSCbedguardstroller"])`) | Đã cài, kiểm tra 24/12 |
| 0236 | Trang chủ điện thoại: tiêu đề Tin Tức được xuống dòng (bản KK/RU làm trang rộng hơn màn hình 6–10px) | Đã cài, kiểm tra 24/12 |
| 0235 | Chân trang: cột dịch vụ đổi thành "Dịch Vụ Của Chúng Tôi" (7 ngôn ngữ, `Footer.tsx`, menu trên giữ nguyên); ô tìm kiếm header bỏ viền focus vuông | Đã cài, kiểm tra 24/12 |
| 0234–0234e | Bài PFAS Mỹ (6 bang từ 01/01/2027), chỉ VI; thị trường `us` (Mỹ); CSS bảng riêng bài; bỏ 4 nguồn không chính thống + ý New Mexico tạm dừng nhãn (mục còn "Ba chỗ dễ hiểu nhầm"); ảnh `pfas-my-lumo.jpg`; link "Xem thêm" thẻ Hoa Kỳ bài dệt may (VI) | Đã cài, đã đăng, kiểm tra 24/12 |
| 0233–0233c | Bài PSC trẻ em (đồ chơi xuất Nhật dưới 3 tuổi), chỉ VI; thêm thị trường `jp` (Nhật Bản) trong `markets.ts`; ảnh `psc-toys.jpg` (ảnh Brian chụp); link "Xem thêm" ở thẻ Nhật Bản bài `an-toan-do-choi-14-thi-truong` (VI) | Đã cài, đã đăng, kiểm tra 24/12 |
| 0231–0232 | Bài MCCP (EU 2026/2035, POPs), 7 ngôn ngữ, ảnh `mccp-lumo.jpg` | Đã cài, đã đăng, kiểm tra 24/12 |
| 0229–0230 | Bài EUDR + công cụ tọa độ `public/tools/eudr/` (VI/EN; 6 bản dịch nhúng `?lang=en`), 7 ngôn ngữ, ảnh `eudr-lumo.jpg`; nút email "Hỏi về EUDR" | Đã cài, đã đăng, kiểm tra 24/12 |
| 0226–0228 | Bài REACH CMR (EU 2026/2754): kiểu `rc-*` cuối globals.css, 7 ngôn ngữ, ảnh `reach-cmr-lumo.jpg` | Đã cài, đã đăng, kiểm tra 24/12 |
| 0222 | Kazakhstan TR CU / TR CU Ex viết lại 7 ngôn ngữ | Đã cài, kiểm tra 22/12 |
| 0221 | Thẻ Châu Âu đặt giữa; mô tả mặc định web; mô tả /careers | Đã cài, kiểm tra 22/12 |
| 0220 | Bài CBAM + công cụ tra mã CN (chỉ VI) | Đã cài, đã đăng 22/12 |
| 0212–0219c | Đợt 2: form Liên Hệ, email/điện thoại văn phòng, ẩn 3 trang CE, tiêu đề "| CERINS", trang Đăng Nhập, mô tả 4 bài EN, "Xem Thêm", bỏ 3 thẻ Châu Âu | Đã cài, kiểm tra 22/12 |
| 0203–0211 | Đợt 1 kỹ thuật: nén ảnh, canonical, hreflang, sitemap, JSON-LD, alt, menu 1024–1279, nút chat gộp | Đã cài, kiểm tra 22/12 |
| 0200, 0202 | Ảnh Quản Lý Dự Án; tin SABER Ả Rập Xê Út | Đã cài 22/12 |
| ≤ 0198 | Xem `docs/nhat-ky-ban-cai.md` | Đã cài |

---

## 6. Việc còn mở

**Đang làm / sắp làm**
- [ ] Thay 4 ảnh đại diện tạm bài Đợt 2 (0275) khi Brian gửi ảnh.
- [ ] Chữ "tư vấn"/thanh CTA còn trong vài bài tin: Brian 02/01/2027 tự rà soát, không đề xuất lại.
- [ ] Công cụ 7 ngôn ngữ: xong 5/6 (0265–0268, 0270 rủi ro VN). Còn **Tính Chi Phí CBAM** – dịch cùng lúc đăng bài CBAM chi phí (khi có giá Q4): thêm bảng chữ ko/ru/kk/zh/ja trong file + `langs` trong `src/lib/tools.ts`; trang danh sách tự hiện lại câu "giao diện tiếng Anh" khi bài đăng mà công cụ chưa dịch.
- [ ] Bài CBAM tính chi phí (0257): Brian 31/12 – giá quý 4/2026 chưa có, đang chờ; vẫn nháp.
- [ ] **Đợt 3 – chuyển tên miền www.cerins.net: BÊN HÀN QUỐC LÀM** (Brian 22/12). Không cần đổi DNS, chỉ sửa cấu hình Caddy trên server. Hướng dẫn tiếng Hàn gửi HQ + kế hoạch + kết quả kiểm tra server: trong `D:ai website
eview-website\` và `D:\Claude\cerins-patches\kiemtra-dot3.txt` (chỉ lưu trên máy, không đưa lên git). Phía mình: bảng 301 web cũ (`dot3-bang-chuyen-huong-301-ban-nhap.tsv`, chờ Brian duyệt) đưa vào `next.config.ts` trước ngày chuyển; sau chuyển kiểm tra 7 ngôn ngữ, og:image, Search Console.
- [ ] 27/12: kiểm tra khung video Giáng Sinh trang chủ đã tự tắt.
- [ ] Team Kazakhstan xác nhận số công nhận + phạm vi trên trang TR CU (0222) và trang Công Nhận; gửi hình dấu GOST-K.

**Tạm dừng (Brian bảo để sau)**
- [ ] 0135 đồng ý dữ liệu cá nhân ứng viên – code ở nhánh `cho-0135` (`git cherry-pick 600ba02 5bf17f7`), `cai-0135.sh` có sẵn. Lưu ý pháp lý chuyển CV sang HQ (Luật 91 Đ20) – xem nhật ký.
- [ ] 0147 tin CBAM EA-6/06 (cần hình 11 nhóm sản phẩm) – `D:\cerins-web-mockup\0147-tin-cbam-ea-6-06\`.
- [ ] 0144 bài RSL dệt may – `D:\cerins-web-mockup\0144-det-may-ma-tran-rsl\`.
- [ ] PFAS training deck (`D:\bai website\PFAS training\`) – mẫu 4 slide chờ duyệt.
- [ ] Ảnh bìa video Thư Viện (`D:\cerins-web-mockup\0201-hinh-bia-video\`).
- [ ] Ảnh còn dùng ảnh thư viện (Quản Lý Dự Án, NDT, chứng kiến thử nghiệm…): danh sách `D:\LIBRARY\Photos for website\anh-can-tai-them.html`. Logo GOST UZ / LAB / ISE trang Công Nhận đang là biểu tượng tạm.

**Câu hỏi nhỏ chưa trả lời (chỉ làm khi Brian nhắc)**
- Tin SABER 0202: phần cửa/khóa SASO chưa đối chiếu (trang SASO bảo trì).
- Kiến Thức IEC 60335 (0180): 6 phần đã rút – bỏ hay ghi chú.
- Nhãn ô nhập trang Đăng Nhập/Đăng Ký còn tiếng Hàn; mô tả riêng theo nước cho trang Nga/Kazakhstan.
- Tên "CERINS SANOAT" hay "CERINS Uzbekistan"; phụ đề banner Uzbekistan "O’zstandart".
- Video tin QCVN 16 / chì trong sơn còn cảnh "Cần tư vấn… vncerins"; video giới thiệu VI/KO có "100+ khách hàng"; catalog PDF VI còn "20+ năm".
- Chữ "энергоэффективности" bị cắt ở thẻ sản phẩm RU/KK 390px (bài nhãn năng lượng).
- Trang Điều Kiện Kinh Doanh Chung (GTC) – chờ thông tin pháp nhân, luật áp dụng.

---

## 7. Bảo mật
- [ ] Đổi mật khẩu SSH server (`passwd`) và tài khoản admin master – đã từng bị lộ trong chat.
- [ ] Khóa repo GitHub về private khi web hoàn thành.
- Không commit file `.env`, mật khẩu, khóa SSH. Cookie đăng nhập ký HMAC (`SESSION_SECRET` trong .env).
