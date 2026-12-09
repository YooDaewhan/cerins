# CERINS website – Bàn giao cho Claude Code

Cập nhật: 03/12/2026 · Người phụ trách: Brian (Van Phuc), Operation Manager, CERINS Vietnam

> Gợi ý: chép file này vào gốc repo với tên `CLAUDE.md` (hoặc thêm vào CLAUDE.md đang có) để Claude Code đọc mỗi lần mở dự án.

---

## 1. Dự án

| Mục | Thông tin |
|---|---|
| Web đang chạy | https://new.cerins.net (sẽ chuyển sang **cerins.net**, không giữ new.cerins.net) |
| Repo | `YooDaewhan/cerins` (GitHub), nhánh trên server: **`v3`** |
| Stack | Next.js 16 (App Router), React 19, Tailwind CSS v4, MariaDB, CMS admin tự viết |
| Server | `cerins@115.178.66.69`, SSH port **2222**, thư mục `/home/cerins/cerins`, chạy bằng **pm2** (app `cerins`). Chỉ đăng nhập được từ mạng công ty |
| Ngôn ngữ web | vi, en, ko (mặc định, không có tiền tố URL), ru, kk, zh, ja |
| Admin | `/[locale]/admin` – trang, tin tức, menu, đối tác, hero slides, site assets |

### Cấu trúc chính cần biết
- `app/[locale]/page.tsx` – trang chủ (5 phần toàn màn hình `.snap-page`): Hero → Dịch vụ (`ServiceBento`) → Bản đồ tự chạy (`ServiceFlatMap`) → Vì sao chọn CERINS (`ServiceValues`, có dải "Khách Hàng Và Dự Án") → Tin tức (`NewsRoom`).
- `src/lib/siteText.ts` – toàn bộ chữ giao diện. ko/en/vi có từ điển đầy đủ; ru/kk/zh/ja dùng EN rồi ghi đè từng phần (`VALUES_TEXT`, `BENTO_TEXT`, `MAP_EYEBROW`, `NEWS_LABELS`, `PROCESS_*`…).
- `components/worldGeo.ts` – gắn slug trang chứng nhận ↔ tên nước trên bản đồ (`indiacerti` → India).
- `components/PageHero.tsx` + `HeroSlides.tsx` – banner trang con; ô `hero_image` nhiều link cách nhau bằng `|` → dải ảnh chạy phải→trái.
- `src/lib/sanitizeHtml.ts` – lọc HTML bài viết (`sanitizePostHtml`). Mọi nội dung bài phải đi qua hàm này trước khi ghi DB.
- Lưu đồ trong bài viết: `<ol class="steps">` (thẻ ngang), `steps arrow` (mũi tên), `steps decide` (Có/Không), `steps timeline` (dòng thời gian); bước cuối `class="hl"`. CSS ở `app/globals.css`.
- Bảng trong bài: `table.tbl`; đoạn mở đầu `p.lead`.

### Dữ liệu
- Bảng `posts` (tin tức): khóa (board_code, locale, slug); các cột category, market (ru/eu/vn/in/cn/global), cta, is_published, is_popup…
- Bảng `partners` (mục "Đối Tác" trong admin) = **danh sách khách hàng** chạy ở trang chủ (nửa đầu hàng trên, nửa sau hàng dưới). Hiện hiện 23 tên, thứ tự 101–123: LG, Samsung, Apple, Foxconn, Pegatron, Whirlpool, BASF, Novartis, Lotte, Huhtamaki, Korloy, Hyundai Heavy Industries, Doosan, Hyosung, Linde, TechnipFMC, Toyo Engineering, CNCEC, GS Entec, Zeeco, SNT, Wooyang HC, YG-1. Danh sách cũ (BV, SGS, TÜV…) đã ẩn, không xóa.
- `site_assets` key `country_bg:<slug>` = ảnh nền từng nước cho bản đồ trang chủ.
- Migration SQL: `db/migrations/`; chạy trên server bằng `sudo mysql --default-character-set=utf8mb4 cerins < file.sql` (root không đăng nhập bằng mật khẩu).

---

## 2. Trạng thái hiện tại (06/12/2026)

GitHub (`v3`) ở `d7c1743` = **0116** (server đã cài đến 0116, kiểm tra 07/12/2026). Các bản 0062–0088: xem `git log`. Lịch sử gần nhất (mới → cũ):

| Bản | Nội dung | Trạng thái |
|---|---|---|
| 0142 | Bài Kiến Thức "Nhãn hàng xuất khẩu EU khi bước vào 2027: GPSR, GARAN, PPWR, mã QR pin và hộ chiếu sản phẩm số" 7 ngôn ngữ, slug `nhan-hang-xuat-khau-eu-2027`, kind guide, market eu, **không thanh CTA**; ô "CERINS hỗ trợ" không ghi email/Zalo (Brian bỏ). Các mốc đã đối chiếu Công báo EU. Kiểu "nhãn hàng" (Brian duyệt bản 0142b): `kt-road` (tem treo trên trục), `kt-spot` (biển máy/carton/hóa đơn/điện thoại), `kt-law` (dấu mộc), `kt-shelf` (nhãn treo), `kt-oops` (lỗi đánh số) + `.g1/.g2/.g3` (cuối globals.css). Nguồn `D:\cerins-web-tintuc\nhan-eu-2027\` (VI = `noi-dung-vi-kieu-moi.html`); mockup `D:\cerins-web-mockup\0142*`. 0142b: ảnh đại diện `nhan-eu-2027-tv.jpg` (ảnh Canva đồ gia dụng, đã xóa chữ Canva chèn sẵn). Commit `61c9750`, `15cec70`; tag `truoc-0142`, `truoc-0142b`; `cai-0142(b).sh` / `hoantac-0142(b).sh` | Đã cài, đã kiểm tra 08/12 (7 ngôn ngữ, 1280/390) |
| 0141 | Bài Kiến Thức "ISO 14000: Tổng quan họ tiêu chuẩn môi trường và mười bản mới 2025–2026" 7 ngôn ngữ, slug `iso-14000-tong-quan-ho-tieu-chuan`, kind guide, market global, **không CTA**. Nguồn = 31 PDF `D:\ISO\ISO1400` (14001:2026, 14002-3, 14019-1/2/4, 14021/14024/14025:2026, TS 14064-4:2025, 14064-5:2026…) – chỉ tóm tắt phạm vi/lời nói đầu; phần chuyển đổi 14001 dẫn link sang bài tin 0102. Khối mới `kt-hub/kt-cal/kt-cond/kt-diff/kt-duo/kt-claim/kt-chain/kt-vv/kt-parts/kt-need` (cuối globals.css). Ảnh `iso-14000-tv.jpg` (Brian gửi qua ShareX). Commit `716f616`; tag `truoc-0141`; `cai-0141.sh` / `hoantac-0141.sh` | Đã cài, đã kiểm tra 08/12 (7 ngôn ngữ, 1440/1280/390) |
| 0140 | Bài Kiến Thức "ISO/IEC 27000: Tổng quan họ tiêu chuẩn an toàn thông tin và các bản mới 2024–2026" 7 ngôn ngữ, slug `iso-iec-27000-tong-quan-ho-tieu-chuan`, kind guide, market global, **không CTA** (Brian: kiến thức thuần). Nguồn = PDF tiêu chuẩn `D:\ISO¸00` (27000:2026, 27001 Amd1:2024, 27006-1, 27007, 27009, 27013, 27017:2026, 27018:2025, 27019:2024, 27701:2025) – chỉ tóm tắt phạm vi/lời nói đầu, không trích nguyên văn. Khối mới `kt-tree/kt-ed/kt-name/kt-two/kt-scope/kt-chg/kt-who` (cuối globals.css). Ảnh `iso-27000-tv.jpg` (Brian gửi, `Hinh website\ISO 2700\1.jpg`). 0140a: **bỏ "phút đọc"** ở đầu bài và thẻ danh sách Insights (Brian 08/12). Commit `729ab80`, `fcb4caf`; tag `truoc-0140`; `cai-0140.sh` / `hoantac-0140.sh` | Đã cài, đã kiểm tra 08/12 (7 ngôn ngữ, 1440/1280/390) |
| 0124 | Insights: tiêu đề 3 bài Kiến Thức có tên nước/chủ đề ở đầu (Việt Nam: Hàng rủi ro…, So sánh module CE và EAC, An toàn đồ chơi: Tổng quan quy định toàn cầu), 7 ngôn ngữ; chỉ đổi cột title. Migration `2026-12-07-tieu-de-kien-thuc.sql` (sao lưu `bk_0124_posts`). Commit `3ba65f1`; tag `truoc-0124`. `cai-0124.sh` gộp cả 0121 + 0122 | Đã cài, đã kiểm tra 07/12 (7 ngôn ngữ) |
| 0122 | Trang Công Nhận Và Chỉ Định: bỏ đường màu trên thẻ, ô logo nền trắng không khung; logo mới từ `D:\Hinh website` (`public/accreditation/anab-2.png`, `dgft-2.png`, `eac-2.png`, `gost-uz.png`); số công nhận KZ (lấy từ Canva "Company Intro_CERINS"): CB KZ.O.02.0329, phòng thử nghiệm KZ.T.02.1865, ISE KZ67VEK00011845 (`numbers` trong `ACCR_CARDS`, nhãn `accrNo` 7 ngôn ngữ). Nga: catalog ghi "In process" là thông tin cũ – Brian xác nhận 07/12 CERINS Nga **đã được công nhận**, số công nhận Brian tra bổ sung sau. Banner `/images/pages/cong-nhan-chi-dinh.jpg` (Canva), migration `2026-12-07-cong-nhan-banner.sql` (sao lưu `bk_0122_*`). Tag `truoc-0122`. Mockup `D:\cerins-web-mockup\0122-cong-nhan-logo\` | Đã cài, đã kiểm tra 07/12 (7 ngôn ngữ: link ANAB, 3 số KZ, logo, banner) |
| 0121 | Trang Công Nhận Và Chỉ Định: bấm logo/link ANAB → file PDF chứng chỉ và phạm vi ISO/IEC 17020 trên search.anab.org, TIC Council → danh bạ thành viên, DGFT → danh sách PSIA (`site` trong `ACCR_CARDS`, chữ hiển thị giữ nguyên nhờ `siteLabel`). Brian yêu cầu 07/12. Tag `truoc-0121` | Đã cài 07/12 (cùng 0124) |
| 0119 | Bài Hàng Rủi Ro: ô "CERINS hỗ trợ" + thanh CTA cuối bài = chuẩn bị hồ sơ, phối hợp tổ chức chứng nhận được chỉ định (**CERINS VN chưa được chỉ định, chỉ hỗ trợ** – Brian xác nhận 07/12); liên kết sang bài từ trang Chứng Nhận › Việt Nam (dưới 3 ô mức rủi ro) và trang Dấu CR; ô cuối trang Dấu CR bỏ "thực hiện chứng nhận hợp quy". 7 ngôn ngữ, migration `2026-12-07-rui-ro-lien-ket.sql` (sao lưu `bk_0119_*`), CSS `.cl-legal .cl-risk + p`. Tag `truoc-0119`. Mockup `D:\cerins-web-mockup\0119-rui-ro-lien-ket\` | Đã cài, đã kiểm tra 07/12 (7 ngôn ngữ, máy tính) |
| 0118 | Bài Kiến Thức "Hàng rủi ro trung bình và rủi ro cao từ 01/07/2026" 7 ngôn ngữ (loại Hướng Dẫn Thủ Tục, thị trường vn), slug `hang-rui-ro-trung-binh-rui-ro-cao-2026`. Kiểu mới `.rk-*` (đèn rủi ro, làn lô hàng, nồi cơm điện vs lò vi sóng, danh mục 7 bộ, 4 bước, 5 điểm hay bỏ sót, 2 điện thoại tra cứu tông CERINS, ô CERINS hỗ trợ navy/đỏ đô). Đã đối chiếu NĐ 37/2026, TT 36/2026 và TT của 6 bộ khác (BNV: nồi hơi, cần trục, xe nâng = trung bình; BCT không có hàng rủi ro cao). Liên kết sang 4 trang Chứng Nhận Việt Nam + bài đồ chơi. Nguồn `D:\cerins-web-tintuc\hang-rui-ro\`; mockup `D:\cerins-web-mockup\0118-bai-hang-rui-ro\`; tag `truoc-0118`; hoàn tác = xóa bài | Đã cài, đã kiểm tra 07/12 (7 ngôn ngữ) |
| 0117 | Câu Hỏi Đáp chưa dịch sang ngôn ngữ đang xem → quay về danh sách Hỏi Đáp (không hiện tiếng Hàn); admin Hỏi Đáp có ô Lĩnh vực (cr/eac/ce/general); `<html lang>` đúng ngôn ngữ (proxy.ts gửi `x-locale`). Commit `811d8cd`; tag `truoc-0117` | Đã cài 07/12 (FAQ chuyển hướng, html lang đã kiểm tra) |
| 0116 | Bản dịch còn thiếu: Tra Cứu RU/KK/ZH/JA (trước hiện tiếng Hàn – chưa có dòng page_translations, đã chép dòng KO rồi dịch), email Tra Cứu KO/RU/KK/ZH/JA = inquiry@cerins.net; Hỏi Đáp: tiêu đề trang "test" → tên thật + mô tả 7 ngôn ngữ, EN câu 2, RU tách 11 câu hợp quy; mô tả Google ~40 trang; mô tả Giới Thiệu 2006/1994 (bỏ "15+ năm"). Bản đồ bài đồ chơi thêm 2 chấm Hoàng Sa, Trường Sa. Commit `a5028e0`, `d7c1743`, `68cc59e`; tag `truoc-0116b`; sao lưu `bk_0116_*` | Đã cài, đã kiểm tra 07/12 |
| 0115 | Insights: khung tiêu đề teal nhạt (bỏ vạch đỏ), thẻ 2 cột đủ tiêu đề + tóm tắt + loại bài + phút đọc (`.kn-cards`), ô "Loại bài" chỉ hiện khi ≥2 loại; Hỏi Đáp EN câu 3–7 + 11 câu hợp quy. Commit `29236f1`; tag `truoc-0115` | Đã cài, đã kiểm tra 07/12 |
| 0114 | Hỏi Đáp chọn lĩnh vực (posts.category cr/eac/ce/general, `.qa-tabs`), bỏ dòng đếm câu; Khiếu Nại EN, chỉ VI/EN (`LOCALE_ONLY_PAGES` – ẩn menu, 404, sitemap); banner Hỏi Đáp/Tra Cứu/Khiếu Nại cao hơn (PageHero `tall`), ảnh Tra Cứu `tra-cuu.jpg`. Commit `fd993b8`; tag `truoc-0114` | Đã cài, đã kiểm tra 07/12 |
| 0113 | Hỏi Đáp kiểu Q&A; Tra Cứu có cổng portal.cerins-vn.com (VI/EN), email vncerins@cerins.net; Khiếu Nại VI theo Phụ lục A PR-VN-GEN-QU-018 (8 bước + PDF). Commit `f76031b` | Đã cài, đã kiểm tra 07/12 |
| 0112 | Điện thoại: bảng so sánh CE–EAC (`.kt-cmp`) thành thẻ xếp dọc (bản RU/KK bị tràn khung 390px); `.kn-main` có `lang`, ngắt từ tự động. Commit `dcf3f7f`; tag `truoc-0112` | Đã cài |
| 0111 | Kiến Thức kiểu mới (Brian duyệt): bỏ sọc màu trái/trên, thẻ nền nhạt bo tròn, màu teal `#0f5e66` / san hô `#c8553d` / vàng đất (biến `--kt/--kc/--km…` trên `.kn-main`), chữ căn đều. Bài "CE và EAC: so sánh module và sơ đồ" 7 ngôn ngữ, slug `ce-eac-module-so-do-danh-gia-su-phu-hop` (Quyết định 768/2008, Quyết định EEC 44, ví dụ đồ chơi/máy). Nguồn: `D:\cerins-web-tintuc\ce-vs-eac\`. Commit `97488ea`; tag `truoc-0111`; hoàn tác = xóa bài | Đã cài, đã kiểm tra 07/12 (7 ngôn ngữ) |
| 0110 | Mục Kiến Thức có giao diện riêng: banner ảnh đại diện phủ navy, nhãn + chủ đề + phút đọc, mục lục cố định bên trái (điện thoại: ô bấm mở), số thứ tự từng phần; ảnh trong bài giữ tại chỗ (không gom lên đầu). CSS `.kn-*` + khối bài `.kt-*` trong globals.css. Bài Kiến Thức đầu tiên "An toàn đồ chơi trẻ em: 14 thị trường" (gộp 2 bản nháp của Brian, đã đối chiếu nguồn chính thống) 7 ngôn ngữ, slug `an-toan-do-choi-14-thi-truong`, bản đồ riêng từng ngôn ngữ `do-choi-ban-do-<ngôn ngữ>.jpg`. CERINS không chứng nhận EAC cho đồ chơi, CERINS VN chưa được chỉ định QCVN 3 → ô hỗ trợ chỉ nói CE, CPC, PSI. Nguồn bài: `D:\cerins-web-tintuc\do-choi-an-toan\`. Commit `214e211`; tag `truoc-0110`; hoàn tác = xóa bài | Đã cài, đã kiểm tra 07/12 (7 ngôn ngữ) |
| 0109 | Banner Trung Quốc: ảnh thư viện Canva Vạn Lý Trường Thành (giữ tên `china-greatwall.jpg`, không đổi CSDL). Việt Nam, Ấn Độ: Canva báo lỗi nhiều lần, giữ ảnh cũ – chờ Brian gửi ảnh hoặc thử lại. Commit `1a315f8`; tag `truoc-0109` | Đã cài, đã kiểm tra 07/12 |
| 0108 | Thay 12 ảnh trên web bằng ảnh thư viện Canva (giữ nguyên tên file, không đổi CSDL): banner Đạo Đức, Tầm Nhìn, Mạng Lưới Văn Phòng, ảnh Bảo Mật, thẻ Chứng Nhận + cảnh dự án trang chủ, Logistics, 2 banner Đánh Giá Nhà Máy, ảnh Kiểm Soát Chất Lượng Hồ Sơ, banner Châu Âu (phố cổ Praha, không cờ), Nga (Kremlin, không sọc cờ). Commit `79fc3a9`; tag `truoc-0108`. Mockup `D:\cerins-web-mockup8-anh-thu-vien\` | Đã cài, đã kiểm tra 07/12 |
| 0107 | Lưu đồ theo mẫu Canva: Châu Âu Quy Trình Tư Vấn = thẻ màu số lớn góc gấp (`cl-flow tiles`), Quản Lý Dự Án Scrum = vòng tròn chu trình (`cl-flow cycle`), Tư Vấn Rà Soát Hồ Sơ = phễu (CSS `.cl-intro + .cl-chain`, không đổi CSDL). Migration đổi tên lớp `cl-flow wave`; sao lưu `bk_0107_page_translations`. Commit `0278034`; tag `truoc-0107`. Mockup `D:\cerins-web-mockup7-luu-do-canva\` | Đã cài, đã kiểm tra 07/12 |
| 0106 | Lưu đồ Quy Trình Chứng Nhận trang Nga theo mẫu Canva A: 5 thẻ viền đỏ, ô số đỏ, biểu tượng vàng, mũi tên vàng; điện thoại xếp dọc có mũi tên xuống (`.cl-hex`, chỉ CSS). Commit `2d49060`; tag `truoc-0106` | Đã cài, đã kiểm tra 07/12 |
| 0105 | Thay toàn bộ ảnh AI bằng ảnh thư viện Canva: 9 bài của 0103 + 3 bài DGFT (ảnh gọn: ký giấy tờ, kiểm định viên cạnh container, kiện phế liệu ép). Tên file mới `*-tv.jpg` (tránh bộ nhớ đệm), xóa file ảnh AI cũ. Commit `ea3a378`; tag `truoc-0105`; sao lưu `bk_0105_posts` | Đã cài 07/12 |
| 0104 | Ảnh đại diện = ảnh chụp từ thư viện Canva (không phải ảnh AI) cho 6 bài: TR CU 010, 3 bài DGFT (PSIC 2 ngày, rút công nhận PSIA, Public Notice 35), Quy Định Máy EU, Thông Tư 56/2026. Bỏ ảnh có chữ/quốc huy. Commit `f245bd0`; tag `truoc-0104`; sao lưu `bk_0104_posts` | Đã cài 07/12 (ảnh 3 bài DGFT thay lại ở 0105) |
| 0103 | Ảnh đại diện mới (Canva, không chữ) cho 8 bài tin cũ: Amazon, AI sandbox, CPSC pin cúc áo, EU MDR, ISO 20816, ISO/IEC 17067, GGTN, CCC (`public/images/news/`, thay cả ảnh cũ trong nội dung bài). Bài tin PED 2026 (vi/en/ko), slug `eu-ped-harmonised-standards-2026`, regulation, thị trường eu; kiểu lưu đồ `steps arrow`. Ảnh xem trước khi chia sẻ (og:image) = ảnh đại diện từng bài. Commit `fee3381`; tag `truoc-0103`; sao lưu `bk_0103_posts` | Đã cài, đã kiểm tra 07/12 |
| 0102 | Bài tin ISO 14001:2026 (vi/en/ko), slug chung `iso-14001-2026-published-transition`, chuyên mục regulation, thị trường global; lộ trình theo Global ACI (hết chuyển đổi 30/04/2029). Đăng bằng migration (INSERT posts) thay vì admin; ảnh `public/images/news/iso-14001-2026.jpg`. Nguồn bài: `D:\cerins-web-tintuc\iso-14001-2026\`. Commit `a6bbec3`; tag `truoc-0102`; hoàn tác = DELETE 3 bài | Đã cài, đã kiểm tra 07/12 |
| 0101 | Trang Tư Vấn dạng landing: Lộ Trình Chứng Nhận, Rà Soát Hồ Sơ, Đào Tạo Tuân Thủ (REACH, RoHS, CPSC, Prop 65, KC, FCC, UKCA, PSE; có câu phối hợp tổ chức đối tác), ISO 9001:2026 lưu đồ PDCA `.cl-pdca` (câu đánh giá viên trưởng ISO 9001), QMS và LIMS (chỉ chữ, KHÔNG đưa màn hình QMS nội bộ), Quy Trình; phụ đề banner mới. `app/[locale]/[slug]/page.tsx` có nhánh landing. `db/content/consulting-*`, ảnh `public/images/consulting/`. Commit `20a6c74`; tag `truoc-0101`; migration có `bk_0101_*`. Mockup `D:\cerins-web-mockup\0101-tu-van\` | Đã cài, đã kiểm tra 07/12 |
| 0100 | Trang Dịch Vụ dạng landing (cl-sec): Lập Hồ Sơ Kỹ Thuật + Quản Lý Dự Án chi tiết (truyền thống/Agile-Scrum/kết hợp, lưu đồ thác nước `cl-fall`, màn hình MS Project giả định `.msp`), Logistics = khung Sắp Ra Mắt; nhãn `soon-tag` ở menu + thẻ Hải Quan trang chủ (`COMING_SOON_HREF` trong siteText). 7 ngôn ngữ, `db/content/svc-*`, ảnh `public/images/services/`. Commit `54c02c0`; tag `truoc-0100`; migration có `bk_0100_*`. Mockup `D:\cerins-web-mockup\0100-dich-vu-ho-so-qlda-logistics\` | Đã cài, đã kiểm tra 07/12 |
| 0099 | Bảng trong bài/trang chứng nhận (`.post-content table`): cột rộng theo chữ, bỏ chia đều (`table-layout:auto`), bỏ độ rộng cột kéo tay trong trình soạn thảo; điện thoại ô bảng căn trái. Banner trang Giới Thiệu cao hơn (`plain` → clamp 220–340px). Commit `66d1000`; tag `truoc-0099`. Mockup `D:\cerins-web-mockup\0099-bang-va-banner\` | Đã cài, đã kiểm tra 06/12 |
| 0098 | Dải Tầm Nhìn + Đạo Đức Kinh Doanh: bỏ ảnh nền, nền navy nổi bật, dấu ngoặc kép vàng, chữ justify, bỏ vạch hồng. Commit `48ef0db`; tag `truoc-0098` | Đã cài, đã kiểm tra 06/12 |
| 0097 | Banner trang con: lớp phủ navy thay hồng (PageHero); trang Giới Thiệu chỉ còn tiêu đề (prop `plain`); ảnh banner Giới Thiệu (about-cerins/vision/network/ethics) + ảnh trượt NDT/Hàng Hải/Tổn Thất; trang `certificate-status` đổi tên **Công Nhận Và Chỉ Định** (tiêu đề + menu, 7 ngôn ngữ) + thẻ kiểu mới. Migration có `bk_0097_*`. Commit `3849b59` | Đã cài, đã kiểm tra 06/12 |
| 0096 | Ảnh mới 3 thẻ Liêm Chính / Bảo Mật / Trách Nhiệm (trang Tầm Nhìn). Commit `bd16f38` | Đã cài |
| 0095 | Nội dung chi tiết NDT (chỉ UT, ISO 9712 bậc 2–3, chưa công nhận), Hàng Hải (hàng rời VN, mớn nước, on/off-hire), Tổn Thất (thương mại, không bảo hiểm) 7 ngôn ngữ; thẻ NDT trang chủ 2. Nội dung `db/content/insp-{ndt,marine,damage-survey}-*.html`. Commit `acb243f` | Đã cài |
| 0094 | Lịch Sử Phát Triển (cờ RU 1994, KR 2006, CN 2016, VN 2024, IN 2025) dưới phần giới thiệu. `src/lib/companyTimeline.ts`, `public/flags/`. Commit `dd62060` | Đã cài |
| 0093 | Ảnh Project cho cảnh 30+ năm; ảnh Hinh2 cho 7 trang Giám Định; thẻ trang chủ 2 tên "Giám Định" | Đã cài |
| 0092 | Nội dung dài 9 trang Giám Định Thương Mại 7 ngôn ngữ; lưu đồ teal; ẩn khối ISO trong menu Chứng Nhận (chưa viết tư vấn ISO) | Đã cài |
| 0090 | Video chúc mừng trang chủ (admin "Video chúc mừng", có ngày bắt đầu/kết thúc); Giáng Sinh 20–26/12 | Đã cài – **kiểm tra lại từ 20/12** |
| 0061 | Nút chat nổi chỉ biểu tượng: VI Zalo + WhatsApp (+84 976 355 425), EN WhatsApp +91 90337 90007, ZH WeChat +86 136 6186 8430, KO/RU/KK/JA không có nút. Số ở `src/lib/social.ts` (`CHAT_CONTACTS`). Commit `eee16a6`; tag `truoc-0061` | Đã cài 03/12/2026 |
| 0060 | Trang Dịch Vụ: tiêu đề + câu mô tả xếp 2 dòng căn trái. Commit `1a20885`; tag `truoc-0060` | Đã cài 03/12/2026 |
| 0059 | Trang chủ: bỏ nút Liên Hệ ở banner, video không tràn phải; trang Dịch Vụ bỏ chữ nhỏ "Dịch Vụ", EN tiêu đề "All-In Bundle", câu mô tả mới 7 ngôn ngữ; ẩn dải "Yêu Cầu Báo Giá" ở chân trang (chỉ trang chủ). Commit `fe1431e`, `72efffe`, `75d2c8b`; tag `truoc-0059` | Đã cài 03/12/2026 |
| 0058 | Laptop 13–14" (Windows phóng to 125–150%, ~1280×720): root font 14px (13px khi cao < 690px) + banner trang chủ rộng cố định 1280px (tiêu đề giữ 2 dòng). Commit `6a95182`, `638e99b`; tag `truoc-0058` | Đã cài 03/12/2026 |
| 0057 | Tin tức trang chủ: tiêu đề màu vàng #f3c969 | Đã cài |
| 0056 | Tin tức trang chủ: chữ trắng, to hơn, bóng nhẹ | Đã cài |
| 0055 | Tin tức trang chủ: video nền mới `/videos/news-bg.mp4` | Đã cài |
| 0054 | Bản đồ chạy theo khu vực: Châu Âu → Nga → Kazakhstan → Uzbekistan → Turkmenistan → Ấn Độ → Trung Quốc → Việt Nam | Đã cài |
| 0053 | Trang 2 (Dịch vụ) tiếng RU/KK/ZH/JA | Đã cài |
| 0052 | Trang 4 tiếng RU/KK/ZH/JA; tin tức chỉ 1 tiêu đề "Tin Tức Mới Nhất" | Đã cài |
| 0051 | Trang 4 cảnh Uy Tín: 30+ năm, từ 1994 | Đã cài |
| 0049–0050 | Trang 4: dải xanh đậm "Khách Hàng Và Dự Án" (2 hàng chữ chạy, không chấm), bỏ thanh 1–4 và 01/04, chữ mới | Đã cài |
| 0044–0048 | Bỏ trang 3 cũ; bản đồ tự chạy 5,8 giây/nước, không bấm; trang 4 tự chuyển 5,8 giây | Đã cài |
| 0043 | Banner nhiều ảnh trượt; trang chứng nhận theo nước: tên nước IN HOA, bỏ chữ CERTIFICATION | Đã cài |
| 0042 | 3 kiểu lưu đồ mới | Đã cài |

**Cách triển khai (từ 03/12/2026):** commit + push lên GitHub nhánh `v3` (tag `truoc-XXXX` trước) → Brian chạy file `.sh` trên server: `git fetch` + `git merge --ff-only origin/v3` + `npm run build` + `pm2 restart cerins`. Không cài patch bằng `git am` nữa. File `.sh` để ở `D:\cerins-patches\`, chép lên `~/cerins-patches/` và chạy bằng một lệnh: `scp ...; if ($?) { ssh ... }` (để scp luôn chạy trước). Người commit: `cerinsvn` + email no-reply GitHub (đã đặt trong git config của repo).

---

## 3. Quy tắc làm việc (Brian đã yêu cầu – bắt buộc)

1. **Mockup trước, chờ duyệt, rồi mới làm.** Gửi ảnh/GIF chụp bản chạy thử; không tự làm khi chưa được đồng ý.
2. **Mỗi thay đổi có đường lùi:** tag `truoc-XXXX` trước khi cài + bản hoàn tác (revert). Nếu chuyển sang GitHub thì mỗi thay đổi 1 commit/PR rõ ràng, dễ revert.
3. **Kiểm tra trên web thật trước khi báo xong.** Brian không chấp nhận "sửa chỗ này hỏng chỗ kia" – xem lại các phần liên quan, các ngôn ngữ và khổ màn hình (có cả laptop 1280×720).
4. **Không tự thêm hay đổi chữ hiển thị trên web.** Hỏi trước khi đổi menu, nhãn, nội dung. Không bịa số liệu (số dự án, số quốc gia, thời gian xử lý…).
5. **Nguồn tin tức chỉ lấy từ văn bản chính thống** (văn bản luật, cơ quan nhà nước: adilet.zan.kz, DGFT…). Không lấy bài của báo/công ty khác (rủi ro bản quyền). Chỗ nào không rõ nguồn → hỏi Brian.
6. **Bài viết:** chỗ nào trình bày được bằng lưu đồ thì dùng lưu đồ, và **đổi kiểu lưu đồ giữa các bài** cho đỡ nhàm.
7. **Tiếng Việt trên web:** viết hoa chữ đầu mỗi từ cho tiêu đề/menu/nút (Title Case); chỉ dùng tiếng Việt, không kèm tiếng Anh/viết tắt trong ngoặc. Không lưu chữ IN HOA trong admin (in hoa bằng CSS). Bảng thuật ngữ KO/EN/VI: `claude/website-glossary-ko-en-vi.md` trong Project.
8. **Lệnh cho Brian chạy trên PowerShell:** không lồng dấu ngoặc kép (`\"…\"` bị PowerShell làm hỏng). Gom các bước vào file `.sh`, rồi chạy `ssh -t -p 2222 cerins@115.178.66.69 "bash -lic 'bash ~/cerins-patches/<file>.sh'"`.
9. **Không gõ mật khẩu thay Brian.** Brian tự đăng nhập (admin, sudo, SSH).
10. **Không đụng vào hệ thống QMS** `qms.cerins-vn.com` (không mở, không đăng nhập).
11. Brian trao đổi bằng tiếng Việt; báo cáo ngắn gọn, nói kết quả và việc anh cần làm.

---

## 4. Quyết định nội dung đã chốt

- **Kinh nghiệm: 30+ năm, hoạt động từ năm 1994** (thay cho "20 năm / từ 2006" trước đây). Trang Giới Thiệu: "thành lập năm 2006, kế thừa kinh nghiệm chứng nhận tại Nga từ năm 1994".
- **7 văn phòng tại 7 quốc gia:** Seoul (trụ sở), Moscow, Almaty, Tashkent, Shanghai, Gujarat, TP. Hồ Chí Minh (nguồn: brochure Canva "Company Intro_CERINS.pdf").
- **Phạm vi chứng nhận:** tự cấp chứng nhận ở Kazakhstan (CB + phòng thử nghiệm tại Almaty) và Nga (CB tại Moscow); Uzbekistan có CERINS SANOAT; Trung Quốc, Ấn Độ, EU (CE) chỉ **tư vấn**. Trang chứng nhận chỉ nói về chứng nhận.
- **Email liên hệ chung:** inquiry@cerins.net (mọi ngôn ngữ). Điện thoại VN: +84 28 3620 2526. Mạng xã hội: chỉ Facebook và LinkedIn.
- **Trang chủ trang 4 "Vì Sao Chọn CERINS"** – 4 cảnh: Tốc Độ ("Rút ngắn thời gian đưa sản phẩm ra thị trường"), Phạm Vi ("Một đầu mối cho tất cả dịch vụ", "7 văn phòng tại 7 quốc gia"), Tuân Thủ ("Hồ sơ đúng chuẩn, thông quan suôn sẻ"), Uy Tín ("30+ năm. Nhiều dự án và khách hàng lớn"). Không đưa số chưa có căn cứ (1,000+ dự án, 0 lô bị từ chối…).
- **Bài GGTN Kazakhstan** đã đăng (VI/EN/KO): GGTN = Giấy phép sử dụng theo Điều 74 Luật 188-V, vẫn còn hiệu lực; từ 01/04/2021 (Luật 26-VII) miễn cho thiết bị đã chứng nhận hợp chuẩn và linh kiện.

---

## 5. Việc còn chờ

**Chia phiên (Brian, 08/12/2026):** phiên "giao diện/trang" lo trang con, CSS, component; phiên "tin tức" lo bài Tin Tức + Insights/Kiến Thức. Số bản: giao diện **0125–0139**, tin tức **0140 trở lên**. Trước khi commit/push: `git fetch` + `git pull --ff-only` (cả hai có thể sửa `app/globals.css`, `CLAUDE.md`); chỉ `git add` đúng file của mình, không `git add -A`.

**Số công nhận chính thức** (thư mục `D:\CERINS-accreditation`, 08/12/2026):
- Nga: **RA.RU.11НК31** (Rosaccreditation), ООО «Сертификация и Инспекция», Moscow, GOST R ISO/IEC 17065-2012, vào sổ 16/07/2024. Phạm vi: chứng nhận bắt buộc theo TR EAEU, **chỉ TR CU 010/2011 và TR CU 032/2013**.
- Kazakhstan theo chứng chỉ: CB **KZ.O.02.E1097** (15/06/2022–15/06/2027), phòng thử nghiệm **KZ.T.04.E1118** (22/06/2022–22/06/2027). Brian 08/12: dùng số trên chứng chỉ (0329/1865 trong brochure là sai/cũ – team KZ kiểm tra). Phạm vi CB KZ: TR CU 004, 010, 016, 020, 032, TR EAEU 037 + hệ quốc gia RK.

**Nhật ký 09/12/2026:**
- [x] **0136 + 0136a lưu đồ 14 trang Giám Định** theo mẫu thư viện `D:\LIBRARY\Chart\Presentation` (Brian duyệt 09/12): 11 kiểu mới `steps g-cards` (CEC), `g-ring` (Đầu Chuyền), `g-arch` (PSIC), `g-pins` (Lấy Mẫu), `g-hexa` (Tiến Độ), `g-wave` (Số Lượng), `g-chevron` (Tổn Thất), `g-flowbar` (Trước Xếp Hàng), `g-bars` (Hàng Hải), `g-rail` (GOST), `g-pennant` (Đóng Container); 3 trang Có/Không (NDT, Trong Sản Xuất, FAT) dùng chung kiểu `decide` mới (ô thoi). Màu teal/cam/vàng/navy/đỏ gạch theo `nth-child`; điện thoại = danh sách dọc. Chỉ đổi lớp, chữ giữ nguyên, 7 ngôn ngữ. Migration `2026-12-09-luu-do-giam-dinh.sql` (bk_0136_page_translations), CSS cuối globals.css. Commit `6b9b7ec`, `7942775`; tag `truoc-0136`, `truoc-0136a`. Mockup + công cụ chụp `D:\cerins-web-mockup\0136-luu-do-giam-dinh\` (`tao.py`, `LIVE=1` chụp web thật). Đã cài, đã kiểm tra 09/12 (98 trang; 1280 zh/kk, 390 vi/ru/ja). Kiểu `g-*` dùng được cho trang khác (cần khung `.gd-block`).
- [x] **0137 banner cao hơn** (Brian duyệt 09/12): 3 trang Dịch Vụ (`services/[slug]`, cả nhánh landing) + trang Tư Vấn (`[slug]` khi slug = consulting) dùng PageHero `tall` (clamp 240–380px, như Hỗ Trợ). Chỉ code. Commit `cc3619d`, tag `truoc-0137`, `cai-0137.sh` / `hoantac-0137.sh`. Mockup `D:\cerins-web-mockup\0137-banner-dich-vu\`. Đã cài, đã kiểm tra 09/12 (28 trang; 1280×720 vi/ru/ja, 390).
- [x] **0138 tạm tắt video giới thiệu công ty** (Brian 09/12: tuần sau làm video mới): `SHOW_INTRO_VIDEO = false` trong `app/[locale]/library/page.tsx` → Thư Viện ẩn tab Video, mở tab Tài Liệu; file `/uploads/mrvler5f-70753128e903.mp4` (site_assets `hero_video`) vẫn giữ. Bật lại = đặt true. Commit `b591623`, tag `truoc-0138`. Đã cài, đã kiểm tra 09/12 (7 ngôn ngữ). Dòng phụ "Video, hình ảnh và tài liệu về CERINS" chưa đổi.
- [x] **0143 bài Kiến Thức Dệt may xuất khẩu** "Tóm tắt tổng quan các yêu cầu của thị trường" 7 ngôn ngữ, slug `det-may-xuat-khau-yeu-cau-thi-truong`, kind guide, market global, không CTA (Brian duyệt 09/12: tiêu đề + tóm tắt do Brian viết, Formaldehyde/Amin azo là Ví dụ 1–2 trong mục Mức độ quản lý). Nguồn bản nháp `D:\bai website\detmay` (2 ma trận RSL / phương pháp thử chưa làm – cần bảng bấm được); nội dung `D:\cerins-web-tintuc\det-may-10-thi-truong\` (`tao-sql.ts` tạo migration qua sanitizePostHtml). Đã đối chiếu văn bản chính thống (QCVN 01 gốc, TT 37/2026/TT-BCT, KATS, TR CU 017/007, REACH, MHLW…); chưa đọc được nội dung Sửa đổi 01:2026 (bản scan), GB 18401 giới hạn + 16 CFR 1615/1616 cỡ chưa đối chiếu được văn bản gốc. Kiểu mới `kt-swatch/kt-loom/kt-tape/kt-dye/kt-care/kt-stitch/kt-ask/kt-eg` (cuối globals.css). Ảnh `det-may-tv.jpg` (ShareX, chỉ 495px). Commit `2dfd32c`; tag `truoc-0143`; `cai-0143.sh` / `hoantac-0143.sh`. Đã cài, đã kiểm tra 09/12 (7 ngôn ngữ 200 + CSS; chụp vi/ja 1280, ru/ko 390).
- [ ] 0135 tạm dừng – xem dòng 0135 bên dưới. Thư mục script cài thật: `D:\Claude\cerins-patches\`.

**Nhật ký 08/12/2026:**
- [x] 0142/0142b bài Kiến Thức Nhãn EU 2027 (7 ngôn ngữ) + ảnh Canva đồ gia dụng – đã cài, kiểm tra 08/12. Canva create-design lỗi internal_error rất nhiều (6/8 lần) và hay chèn chữ/nhãn vẽ đè lên ảnh – luôn xem ảnh trước khi dùng.
- [x] 0141 bài Kiến Thức ISO 14000 (7 ngôn ngữ) – đã cài, kiểm tra 08/12.
- [x] 0140 bài Kiến Thức ISO/IEC 27000 + bỏ "phút đọc" – đã cài, kiểm tra 08/12. Ảnh dự phòng `Hinh website\ISO 2700\2.jpg` chưa dùng.
- [x] 0125 bỏ dòng chữ nhỏ trên banner (PageHero `SHOW_BREADCRUMB = false`) – commit `6711642`, tag `truoc-0125` – đã cài, đã kiểm tra 08/12.
- [x] 0126 số công nhận chính thức trên trang Công Nhận (Brian duyệt 08/12): thẻ EAC thêm RU RA.RU.11НК31, KZ CB KZ.O.02.E1097, LAB KZ.T.04.E1118; ISE giữ nguyên. Commit `8be3102`, tag `truoc-0126`, `cai-0126.sh` gộp 0125 – đã cài, đã kiểm tra 08/12 (7 ngôn ngữ, 1280 + 390). Ghi chú cho team KZ kiểm tra: `D:\CERINS-accreditation\CERINS-KZ-so-cong-nhan-can-kiem-tra.docx`. Trang GOST R: CERINS Nga chỉ "hỗ trợ/phối hợp" (Brian đồng ý).
- [x] 0123 CSS lưu đồ mới `steps zigzag` / `stair` / `orbit` (Brian duyệt, mockup `D:\cerins-web-mockup\0123-ho-so-thi-truong\luu-do\luu-do-moi.png`) – commit `a335ded`, chưa dùng trong nội dung.
- [x] 0123 nội dung TR CU / GOST R / GOST K 7 ngôn ngữ (dịch KO/RU/KK/ZH/JA 08/12), lưu đồ zigzag/stair/orbit, câu "CERINS có tổ chức chứng nhận được công nhận tại Nga (RA.RU.11НК31: TR CU 010, 032) và Kazakhstan (E1097…)" ở cuối trang TR CU; bảng điện thoại vuốt ngang; mã quy chuẩn dùng khoảng trắng không ngắt. Nguồn `db/content/cert-<slug>-<lang>.html`, migration `2026-12-08-tr-cu-gost-r-gost-k.sql` (sao lưu `bk_0123_page_translations`). Commit `b52b030` (chưa push), tag `truoc-0123`. Mockup `D:\cerins-web-mockup
3-ho-so-thi-truong-ngon-ngu\` – Brian duyệt (kèm bảng nổi bật `table.tbl-nb`, commit `0f07497`); **đã cài, đã kiểm tra 08/12** (21 trang, link đúng ngôn ngữ, 1280 + 390).
- [x] 0127 banner CE (đã cài, đã kiểm tra 08/12): ảnh cờ EU (`ce-eu-flags.jpg` = ảnh đã duyệt `dau-ce-eu.jpg`; file `D:\Hinh website\EU.jpg` là bản đồ, KHÔNG phải ảnh duyệt), banner cao (`TALL_HERO_ITEMS` trong `[item]/page.tsx`). Commit `cedb4e2` (chưa push), tag `truoc-0127`. `cai-0127.sh` cài cả 0123 + 0127.
- [x] 0128 dải "Sẵn sàng bắt đầu?" + nút báo giá ở chân trang RU/KK/ZH/JA dùng bản dịch LANDING_TEXT (`siteText()` ghép) – commit `688c04b`, tag `truoc-0128` – đã cài, đã kiểm tra 08/12.
- [x] 0129 viết lại GOST UZ (Luật ZRU-819/2023, NQ 43/2021, NQ 502/2024, UzTR, dấu CUz 2027; NQ 318/2004 đã hết hiệu lực) và TDS (Luật 459-IV/2013, Lệnh 161-iş/2021: chứng chỉ hàng nhập theo lô, KHÔNG phải "không hết hạn") theo văn bản chính thống, 7 ngôn ngữ, lưu đồ mới `steps ribbon` / `steps frame`. Không ghi vai trò CERINS (Brian: bỏ). Nguồn `db/content/cert-{uzbekistan-gust-uz,turkmenistan-tds}-*.html`, migration `2026-12-08-gost-uz-tds.sql` (bk_0129_*). Commit `f2702b8`, tag `truoc-0129` – đã cài, đã kiểm tra 08/12 (7 ngôn ngữ, 1280 + 390).
- [x] 0130 trang tổng quan Uzbekistan/Turkmenistan bỏ đoạn "3–6 tuần, đối tác Tashkent" / "đại lý Ashgabat" (Brian 08/12) – migration `2026-12-08-bo-doi-tac-uz-tm.sql` (bk_0130_*), commit `083f7e7`, `cai-0130.sh` – đã cài, đã kiểm tra 08/12.
- [x] 0131 trang Lập Hồ Sơ Kỹ Thuật, mục Hồ Sơ Theo Thị Trường: dấu thật trong khung tròn trắng (`.cl-mk-eac/gostr/ce`, GOST-K tạm `.cl-mk-doc` – trước nhầm dấu CR); chữ `.cl-svc-grid p` căn đều (0131a: RU/KK giữ căn giữa vì hở chữ). Commit `12d2769`, `2a9cad4`; tag `truoc-0131`; migration `2026-12-08-dau-hinh-that.sql` (bk_0131_*). 0131 đã cài, đã kiểm tra 08/12; 0131a đã cài.
- [x] 0132/0132b banner 2 trang Giám Định phế liệu (VN `vietnam-scrap-import`, Ấn Độ `psic`): ảnh cảng tăng sáng `*-sang.jpg` hiện trước, phế liệu làm mờ `*-mo2.jpg` hiện sau. Commit `48a1e8e`, `8e73ff3`; tag `truoc-0132` – đã cài, đã kiểm tra 08/12.
- [x] 0133 ẩn trang `vietnm-cr-methods` (is_published=0, `proxy.ts` MOVED_PAGES chuyển 301 sang trang Việt Nam); trang Việt Nam bỏ "Xem Chi Tiết", bảng 8 phương thức theo TT 14/2026; bài Hàng Rủi Ro dẫn sang trang Việt Nam; bài ISO 14000 KO sửa link `/ko/news`; bỏ nguồn báo/công ty trong 4 bài tin (CCC: people.com.cn, chnbctc; Amazon: inquirer, prnewswire, foley, consumerfed; EU MDR: lovguiden → EUR-Lex; ISO 20816: ANSI → iso.org/standard/89922). Commit `68189c3`, tag `truoc-0133`, sao lưu bk_0133_* – đã cài, đã kiểm tra 08/12 (rà lại 807 trang: không còn link 404; 403/429 chỉ là trang chính phủ chặn công cụ tự động). **Phiên tin tức lưu ý: không dùng nguồn báo/công ty.**
- [x] **0134 khung "Luôn Tuyển Cộng Tác Viên"** (ĐÃ CÀI – Brian xác nhận 08/12) trang `/careers` (chỉ vi/en; 3 vị trí: Giám Định Viên, Chuyên Gia Chứng Nhận Sản Phẩm, Chuyên Gia Tư Vấn ISO – Cộng Tác; nút Zalo/WhatsApp +84 976 355 425; chữ trong `COLLAB_TEXT` ở `src/lib/libraryText.ts`). Brian duyệt 08/12 (bỏ NDT, ISO đánh giá → tư vấn). Commit `bfa3f0f` đã push, đã cài; tag `truoc-0134`; `cai-0134.sh` / `hoantac-0134.sh`. Mockup `D:\cerins-web-mockup\0134-cong-tac-vien\`. Chưa trả lời: ẩn ô "Hiện Chưa Có Vị Trí Tuyển Dụng" khi có khung? bản EN giữ số VN? Hỏi Brian: cài 0134 ngay hay gộp với thông báo dữ liệu cá nhân.
- [ ] **0135 TẠM DỪNG (Brian 09/12) – đã GỠ khỏi v3, code giữ ở nhánh `cho-0135`** (commit `600ba02`, `5bf17f7`; công ty mẹ = CERINS Co., Ltd.; không ghi ngày hiệu lực). Làm tiếp: `git cherry-pick 600ba02 5bf17f7` (hoặc revert commit gỡ) lên v3, rồi `cai-0135.sh` (`D:\Claude\cerins-patches\`) – script chạy migration `2026-12-09-dong-y-ung-vien.sql`. cửa sổ đồng ý trên /careers vi/en (`components/CandidateConsentGate.tsx`, link `data-consent`), trang `/careers/privacy` (`CandidateNotice.tsx`), chữ `src/lib/candidateConsent.ts`, API `/api/candidate-consent` → bảng `candidate_consents` (mã CV-XXXXXX, không lưu IP/tên), admin Tuyển Dụng có ô tra mã. Brian 08/12: duyệt cách ghi nhận; chuyển CV sang HQ = không bắt buộc, không ảnh hưởng tuyển dụng. `cai-0135.sh` / `hoantac-0135.sh` đã có. Đã thử local qua CDP (trang tạm, không DB): khóa đến khi cuộn hết, ô 1 bắt buộc, mã điền vào tiêu đề email/tin WhatsApp, Zalo hiện mã + nút sao chép; 1280 + 390.
- [ ] **0135 Thông báo xử lý dữ liệu cá nhân ứng viên** – mockup VI gửi Brian 08/12: `D:\cerins-web-mockup\0135-du-lieu-ung-vien\` (ô trên /careers + trang thông báo + `mau-tin-xin-dong-y-vi.txt`). Brian 08/12: phải là CỬA SỔ hiện lên khi bấm Zalo/WhatsApp/email, cuộn đọc hết rồi tick đồng ý → mockup bản 2 `popup-*.png` (`tao-popup.py`); đề xuất ghi nhận đồng ý (bảng DB + mã đồng ý gắn vào tiêu đề email/tin nhắn) – chờ duyệt. Brian chốt 08/12: cài 0134 + 0135 một lần; bước ứng tuyển chỉ thu CV + liên hệ; lưu CV 12 tháng; đầu mối brian@cerins.net; nhận CV qua Zalo/WhatsApp; CÓ chuyển CV sang HQ Hàn Quốc. Pháp nhân: Công ty TNHH CERINS Việt Nam, MST 0318766195, A4.4 Jamona Heights, 210 Bùi Văn Ba, P. Tân Thuận (theo mẫu `D:\cerins-web-mockup\Thoa thuan su dung du lieu ca nhan.pdf`). Còn thiếu: tên pháp nhân công ty mẹ, ngày hiệu lực. Lưu ý pháp lý: chuyển CV sang HQ + dùng WhatsApp = chuyển DLCN xuyên biên giới (Luật 91 Đ20) → hồ sơ đánh giá tác động gửi A05 trong 60 ngày; miễn trừ DN nhỏ (Đ38, NĐ 356 Đ41) KHÔNG áp dụng cho Đ20; NĐ 356 Đ17.3 không miễn cho ứng viên. 0134 đã cài (Brian xác nhận 08/12) → cai-0135.sh chỉ cài 0135.
- (cũ) **Thông báo xử lý dữ liệu cá nhân ứng viên** (Brian 08/12, đang trao đổi – "lát làm tiếp"). Căn cứ Luật BVDLCN 91/2025/QH15 (hiệu lực 01/01/2026) + nghị định hướng dẫn – đối chiếu văn bản gốc trước khi viết. Hiện `/careers` không có form (Ứng Tuyển = mailto hr@cerins.net, cộng tác viên = Zalo/WhatsApp) → cửa sổ "đồng ý" không lưu được bằng chứng. Phương án: A cửa sổ đồng ý + trang thông báo; B form nộp đơn lưu CV + thời điểm đồng ý; **C (Claude đề xuất) = A + HR trả lời mẫu thư xin xác nhận đồng ý**. Cần Brian cho: tên pháp nhân/địa chỉ/MST CERINS VN; loại dữ liệu thu; có chuyển CV ra nước ngoài (HQ Hàn Quốc) không; thời gian lưu CV; đầu mối rút đồng ý/xóa dữ liệu; có nhận CV qua Zalo/WhatsApp không. Trang thông báo vi/en, nên nhờ pháp chế xem. Lưu ý: chữ "Chính Sách Bảo Mật" ở chân trang (`Footer.tsx`) chưa có trang.
- [ ] Hình dấu phù hợp quốc gia Kazakhstan (GOST-K) – chờ team KZ gửi, thay `.cl-mk-doc` trong `svc-documentation`.
- [ ] Banner GOST UZ (người leo núi) và TDS (ảnh giống Taj Mahal – Ấn Độ!) ở ko/en/ru/kk/zh/ja khác bản VI (cảng container) – hỏi Brian ảnh.
- [ ] Nội dung trang CE (bỏ GPSR, PPE loại II–III…, dịch RU/KK/JA): chưa rõ Brian đã chốt chưa – hỏi.


**Nhật ký 07/12/2026 – việc đang dở (0123/0124):**
- [ ] **Số công nhận CERINS Nga:** Brian tra rồi gửi → thêm vào thẻ EAC (`numbers` trong `ACCR_CARDS`, `k: "ru"`), có thể ghi CERINS cấp chứng nhận tại Nga ở trang TR CU / GOST-R (hiện mockup chỉ ghi "hỗ trợ").
- [ ] 0123 viết lại TR CU / GOST-R / GOST-K theo văn bản gốc (mockup VI `D:\cerins-web-mockup
3-ho-so-thi-truong\moi-*-vi.png`, nguồn `noi-dung/*-vi.html`). Brian đã chốt: bỏ "Thời gian thực hiện 1–2 tuần" (không căn cứ); trang GOST-K ghi thử nghiệm + cấp chứng nhận do CERINS Kazakhstan (KZ.T.02.1865, KZ.O.02.0329) là đúng; GOST R CERINS vẫn làm.
- [ ] **Lưu đồ 3 trang TR CU / GOST-R / GOST-K (kiểu `steps arrow`, `steps`, `steps timeline`): Brian thấy "quê" – làm tạm, 08/12 làm lại kiểu lưu đồ đẹp hơn (tham khảo mẫu Canva như 0106/0107), gửi mockup trước.**
- [ ] 0123 trang CE: sửa nội dung (bỏ GPSR, PPE loại II–III, "máy chưa hoàn chỉnh", "hài hòa", 2019/1020, đào tạo bỏ "2–3 giờ"), dịch đủ RU/KK/JA; banner = `D:\Hinh website\EU.jpg` (mockup `banner-ce-eu.png`) – chờ duyệt.
- [ ] Bỏ dòng chữ nhỏ trên tiêu đề banner (prop `breadcrumb` của PageHero: "Certification · <nước>", "About", "FAQ", "Services", Liên Hệ, Tìm Kiếm…): Brian 07/12 "bỏ hết ở các trang" → bỏ ở mọi trang con (sửa PageHero không hiện breadcrumb). Làm 08/12, mockup trước.
- [x] 0124 tiêu đề 3 bài Kiến Thức – đã cài, kiểm tra 07/12.
- [ ] Dịch 3 trang TR CU / GOST-R / GOST-K: EN xong (`D:\cerins-web-mockup
3-ho-so-thi-truong
oi-dung\*-en.html`), còn KO/RU/KK/ZH/JA – làm 08/12.
- [ ] 0120 catalog 30 năm: Brian trả lời "catalog… kg nhé" (07/12) – hiểu là KHÔNG giữ "+100 知名客户" ở bản ZH; xác nhận lại với Brian có cài catalog không.

**Nhật ký 06/12/2026 – mai làm tiếp:**
- [x] 0098 + 0099 đã cài, đã kiểm tra 06/12 (bảng không còn tràn ở 390px). Nếu Brian báo bảng nào còn xấu thì xem: dải Tầm Nhìn/Đạo Đức; bảng ở `/certification/{russia,kazakhstan,vietnam,europe,china,indiacerti}`, `russia-gost-r`, `kazakhstan-gost-k`, `uzbekistan-gust-uz`, `vietnm-cr-methods`, `europe/cemark`, tin tức có bảng (máy tính + điện thoại 390px); banner Giới Thiệu cao hơn.
- [ ] Trang Công Nhận Và Chỉ Định: chờ ảnh banner + logo GOST UZ / LAB / ISE (đang dùng biểu tượng tạm, `ACCR_ICON` trong `AboutSections.tsx`).
- [ ] Ảnh Tầm Nhìn (about2/1.jpg) có chữ tiếng Anh in sẵn – thay nếu Brian có ảnh không chữ.
- [ ] Ảnh Ethics/1.jpg (đám mây chữ) không dùng – nền trắng, không hợp banner.
- [ ] Video Giáng Sinh tự hiện 20–26/12 – kiểm tra ngày 20/12.
- [ ] Catalog PDF bản vi trang 2 còn ghi "20+ năm".

- [x] Cài 0058 – đã kiểm tra web thật 03/12/2026.
- [ ] Nút mũi tên "‹" ở banner trang chủ đè lên chữ đầu tiêu đề ở 1280×720 (lỗi có từ trước) – chờ Brian.
- [ ] Dòng dưới banner Việt Nam bản EN/KO (đề xuất EN "Conformity Certification, Standard Certification and Sector Permits", KO "적합성 인증, 표준 인증 및 분야별 허가") – chờ Brian.
- [ ] Banner ảnh trượt cho các nước khác: Brian để ảnh vào `Downloads\Hinh website\<nước>`.
- [ ] Popup trang chủ + link ở trang Chứng Nhận › Kazakhstan cho bài GGTN – chưa quyết.
- [ ] Bài AoI (biên bản nhận dạng) Kazakhstan – chờ Brian xác nhận phạm vi (văn bản chính thống tìm được duy nhất: lệnh 268-НҚ ngày 23/09/2026 về xe cơ giới đơn chiếc).
- [ ] Trang Điều Kiện Kinh Doanh Chung (GTC) song ngữ (EN trái, tiếng địa phương phải; VI áp dụng CERINS VN) – chờ thông tin pháp nhân, luật áp dụng, ngày hiệu lực.
- [ ] og:image dùng SITE_URL = www.cerins.net (web cũ, ảnh 404) → ảnh xem trước khi chia sẻ chỉ hiện sau khi chuyển tên miền, hoặc đổi tạm SITE_URL – chờ Brian.
- [ ] Bản dịch RU/KK/ZH/JA còn thiếu ở các trang con (Tư Vấn, Logistics, Tra Cứu, Khiếu Nại…), hreflang / meta description.
- [ ] Danh sách việc cũ chi tiết: `claude/website-todo.md`, `claude/website-dot-sua-tiep-theo.md` trong Project "CERINS WEBSITE".

## 6. Bảo mật
- [ ] Đổi mật khẩu SSH server (`passwd`) và tài khoản admin master – đã từng bị lộ trong chat.
- [ ] Khóa repo GitHub về private khi web hoàn thành.
- Không commit file `.env`, mật khẩu, khóa SSH.
