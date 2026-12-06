-- 0068: Chung Nhan > Viet Nam (tieng Viet) - bo cuc moi dang landing:
--   Tai Sao Chon CERINS (trang) -> Dich Vu Cua CERINS (dai xanh dam) -> Quy Trinh Chung Nhan -> Thong Tin Phap Ly (bang thu gon).
--   Banner 1 anh lon (Ha Long). Noi dung giu nguyen chu cu, chi sap xep lai. Nguon HTML: db/content/vietnam-vi.html
-- Sao luu ban cu vao bang bk_0068_page_translations (de hoan tac bang file -hoantac).
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0068_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Tại Sao Chọn CERINS</div><h2>Chứng nhận hợp quy, hợp chuẩn tại Việt Nam.<b>CERINS hỗ trợ trọn gói.</b></h2></div>
<ul>
<li>Văn phòng CERINS tại TP. Hồ Chí Minh trực tiếp hỗ trợ khách hàng tại Việt Nam.</li>
<li>Cập nhật sát khung pháp lý mới: chúng tôi luôn cập nhật các văn bản pháp lý mới nhất và hệ thống tra cứu điện tử nội bộ, giúp hỗ trợ nhanh chóng các yêu cầu của khách hàng.</li>
<li>Kinh nghiệm đa thị trường, hỗ trợ đa ngôn ngữ — doanh nghiệp xuất khẩu đã quen CE, CCC, EAC… sẽ có một đầu mối đồng bộ khi đưa hàng ngược vào Việt Nam.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Dịch Vụ Của CERINS</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>Chứng Nhận Hợp Quy</b><p>Tư vấn chứng nhận và công bố hợp quy theo QCVN cho sản phẩm sản xuất trong nước và hàng nhập khẩu, đúng phương thức đánh giá.</p><a class="cl-more" href="/vi/certification/vietnam/vietnam-lotrinh" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Chứng Nhận Hợp Chuẩn</b><p>Tư vấn chứng nhận và công bố hợp chuẩn theo TCVN / tiêu chuẩn cơ sở khi doanh nghiệp cần hoặc khi văn bản viện dẫn.</p><a class="cl-more" href="/vi/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>Dấu Hợp Quy CR</b><p>Tư vấn điều kiện và quy trình sử dụng dấu CR, hình dạng và vị trí thể hiện theo Phụ lục I Thông tư 14/2026/TT-BKHCN.</p><a class="cl-more" href="/vi/certification/vietnam/vietnam-cr" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Thủ Tục Với Các Bộ Chuyên Ngành</b><p>Hỗ trợ chuẩn bị hồ sơ và theo dõi hồ sơ với các cơ quan quản lý chuyên ngành.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>Hỗ Trợ Giấy Phép Nhập Khẩu</b><p>Tư vấn các thủ tục kiểm tra chuyên ngành, giấy phép nhập khẩu.</p></div>
<div><span class="cl-ico cl-ico-chart"></span><b>Phương Thức Đánh Giá Sự Phù Hợp</b><p>08 phương thức theo Thông tư 14/2026/TT-BKHCN.</p><a class="cl-more" href="/vi/certification/vietnam/vietnm-cr-methods" target="_self">Xem Chi Tiết ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>Quy Trình <b>Chứng Nhận</b></h2>
<ol class="cl-flow">
<li><span class="n">01</span><b>Xác Định Yêu Cầu</b><p>Rà soát sản phẩm, xác định QCVN áp dụng, bộ quản lý chuyên ngành, mức độ rủi ro theo danh mục.</p></li>
<li><span class="n">02</span><b>Chuẩn Bị Hồ Sơ &amp; Thử Nghiệm</b><p>Phối hợp với tổ chức chứng nhận được công nhận thực hiện các thủ tục chứng nhận sản phẩm.</p></li>
<li><span class="n">03</span><b>Công Bố</b><p>Hỗ trợ công bố hợp chuẩn/hợp quy trên cổng thông tin điện tử.</p></li>
<li><span class="n">04</span><b>Thông Quan &amp; Duy Trì</b><p>Hỗ trợ thủ tục kiểm tra chuyên ngành và thông quan, hướng dẫn gắn dấu CR, ghi nhãn; giám sát và cập nhật hồ sơ sau chứng nhận.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Thông Tin Pháp Lý</div>
<p class="cl-lead">Từ 01/01/2026, việc quản lý chất lượng sản phẩm, hàng hóa vận hành theo khung pháp lý mới. Đây là cuộc chuyển đổi lớn nhất kể từ Luật Chất lượng sản phẩm, hàng hóa 2007.</p>
<h3>Quản Lý Theo Mức Độ Rủi Ro</h3>
<div class="cl-risk">
<div class="lo"><b>Rủi ro thấp</b><em>Tự công bố tiêu chuẩn áp dụng</em>Doanh nghiệp chủ động công bố tiêu chuẩn áp dụng (TCVN/TCCS) và chịu trách nhiệm; nhà nước quản lý chủ yếu bằng hậu kiểm, giám sát thị trường.</div>
<div class="mid"><b>Rủi ro trung bình</b><em>Tự công bố + tự đánh giá hoặc chứng nhận</em>Phải tự công bố tiêu chuẩn áp dụng; đồng thời tự đánh giá (nếu đáp ứng điều kiện) hoặc chứng nhận phù hợp QCVN bởi tổ chức chứng nhận được công nhận, rồi công bố hợp quy trước khi lưu thông.</div>
<div class="hi"><b>Rủi ro cao</b><em>Bắt buộc chứng nhận bên thứ ba được chỉ định</em>Tự công bố tiêu chuẩn áp dụng + bắt buộc chứng nhận phù hợp QCVN bởi tổ chức chứng nhận được chỉ định. Hàng nhập khẩu chịu thêm kiểm tra nhà nước về chất lượng khi nhập khẩu theo Điều 83 Nghị định 37/2026.</div>
</div>
<h3>Quy Trình Chứng Nhận &amp; Công Bố Hợp Quy</h3>
<ol class="cl-chain">
<li><b>1. Xác định QCVN</b>áp dụng đúng quy chuẩn, đúng bộ quản lý</li>
<li><b>2. Phân loại mức rủi ro</b>theo danh mục mới 2026</li>
<li><b>3. Chứng nhận sản phẩm</b></li>
<li><b>4. Công bố hợp quy</b>trên CSDL quốc gia</li>
<li><b>5. Gắn dấu CR &amp; lưu thông</b>giữ hồ sơ cho hậu kiểm</li>
</ol>
<h3>Tra Cứu Thêm</h3>
<details><summary>Khung pháp lý</summary><div class="post-content">
<table class="tbl"><thead><tr><th>Văn bản</th><th>Thời điểm</th><th>Nội dung chính</th></tr></thead><tbody>
<tr><td>Luật số 78/2025/QH15<br>sửa đổi Luật Chất lượng sản phẩm, hàng hóa</td><td>Quốc hội thông qua 18/06/2025, hiệu lực 01/01/2026</td><td>Chuyển sang quản lý theo mức độ rủi ro; bãi bỏ hàng loạt quy định của Luật 2007; tăng trách nhiệm doanh nghiệp: hệ thống tiếp nhận phản hồi, bồi thường thiệt hại, cập nhật dữ liệu chất lượng, phối hợp truy xuất nguồn gốc.</td></tr>
<tr><td>Nghị định 22/2026/NĐ-CP</td><td>Ngày 16/01/2026</td><td>Hướng dẫn thi hành Luật Tiêu chuẩn và Quy chuẩn kỹ thuật: quy trình xây dựng, ban hành, tiếp nhận và áp dụng QCVN/QCĐP, TCVN; công bố và sử dụng dấu hợp quy; hoạt động chứng nhận, công bố hợp chuẩn, hợp quy theo cơ chế quản lý rủi ro mới.</td></tr>
<tr><td>Nghị định 37/2026/NĐ-CP</td><td>Ngày 23/01/2026</td><td>Hướng dẫn thi hành Luật: phân loại rủi ro, nhãn hàng hóa, kiểm tra chuyên ngành; quy trình chứng nhận hợp quy hàng nhập khẩu chia 2 nhánh theo rủi ro.</td></tr>
<tr><td>Thông tư 14/2026/TT-BKHCN</td><td>Ngày 09/04/2026</td><td>Khung hoàn toàn mới về chứng nhận hợp chuẩn, chứng nhận hợp quy: 08 phương thức đánh giá sự phù hợp; hình dạng dấu hợp quy (dấu CR); đăng ký công bố trên Cơ sở dữ liệu quốc gia về tiêu chuẩn, đo lường, chất lượng.</td></tr>
<tr><td>Thông tư của các bộ ngành<br>quy định danh mục sản phẩm, hàng hóa có mức độ rủi ro trung bình, rủi ro cao</td><td>Năm 2026</td><td>Từng bộ quản lý chuyên ngành (BKHCN, BCT, BYT, BXD…) ban hành danh mục sản phẩm, hàng hóa rủi ro trung bình và rủi ro cao thuộc phạm vi quản lý của mình, kèm yêu cầu quản lý chất lượng tương ứng — đây là căn cứ trực tiếp để doanh nghiệp xác định nghĩa vụ pháp lý với từng sản phẩm.</td></tr>
</tbody></table></div></details>
<details><summary>Phân biệt hợp chuẩn và hợp quy</summary><div class="post-content">
<p>Hầu hết sai sót của doanh nghiệp bắt nguồn từ việc nhầm lẫn hai khái niệm này, dẫn đến chọn sai QCVN, sai bộ quản lý hoặc làm thiếu thủ tục.</p>
<table class="tbl"><thead><tr><th>Hợp chuẩn (TCVN / tiêu chuẩn cơ sở)</th><th>Hợp quy (QCVN / QCĐP)</th></tr></thead><tbody><tr>
<td><ul><li>Chứng minh sản phẩm phù hợp với tiêu chuẩn — TCVN hoặc tiêu chuẩn cơ sở (TCCS)</li><li>Về nguyên tắc mang tính tự nguyện, trừ khi văn bản chuyên ngành viện dẫn thành bắt buộc</li><li>Sản xuất trong nước thường thực hiện công bố hợp chuẩn khi cần tạo niềm tin thị trường hoặc theo yêu cầu đối tác</li><li>Kết quả thể hiện bằng bản công bố hợp chuẩn (và chứng nhận hợp chuẩn nếu qua tổ chức thứ ba)</li></ul></td>
<td><ul><li>Chứng minh sản phẩm phù hợp với quy chuẩn kỹ thuật — QCVN (quốc gia) hoặc QCĐP (địa phương)</li><li>Quy chuẩn kỹ thuật luôn mang tính bắt buộc với nhóm sản phẩm nằm trong phạm vi điều chỉnh</li><li>Nhiều sản phẩm nhập khẩu phải công bố hợp quy trước khi thông quan, đồng thời chịu kiểm tra nhà nước về chất lượng hàng nhập khẩu</li><li>Sản phẩm đã công bố hợp quy được gắn dấu hợp quy (CR) trước khi lưu thông</li></ul></td>
</tr></tbody></table></div></details>
<details><summary>Một sản phẩm chịu quản lý của ai?</summary><div class="post-content">
<table class="tbl"><thead><tr><th>Bộ quản lý chuyên ngành</th><th>Nhóm sản phẩm tiêu biểu</th></tr></thead><tbody>
<tr><td>Bộ Khoa học và Công nghệ (BKHCN)</td><td>Máy móc thiết bị, vật liệu xây dựng, mũ bảo hiểm, dây và cáp điện, nhiệt kế, đồ dùng gia đình, thiết bị viễn thông…</td></tr>
<tr><td>Bộ Công Thương (BCT)</td><td>Xăng dầu nhiên liệu, LPG và thiết bị gas, sơn, hóa chất, thép xây dựng, dệt may, điện năng lượng mặt trời…</td></tr>
<tr><td>Bộ Y tế (BYT)</td><td>Thiết bị y tế, mỹ phẩm, đồ uống, sản phẩm bảo vệ sức khỏe…</td></tr>
<tr><td>Bộ Xây dựng (BXD)</td><td>Vật liệu xây dựng, sản phẩm trong công trình xây dựng (QCVN 16:2023/BXD…); phương tiện, phụ tùng…</td></tr>
<tr><td>Bộ Nông nghiệp và Môi trường (BNNMT)</td><td>Phân bón, thuốc BVTV; thiết bị khai thác khoáng sản, mỏ…</td></tr>
<tr><td>Bộ Công an (BCA)</td><td>Phương tiện phòng cháy, chữa cháy và cứu nạn, cứu hộ; pháo hoa…</td></tr>
</tbody></table>
<p>Một sản phẩm có thể cùng lúc chịu quản lý của nhiều Bộ (ví dụ thiết bị điện gia dụng: QCVN an toàn điện của BKHCN + yêu cầu năng lượng/hóa chất của BCT). Việc xác định đúng QCVN và đúng bộ quản lý là bước quan trọng nhất — lỗi này khiến phần lớn hồ sơ bị từ chối hoặc kéo dài thông quan.</p>
</div></details>
<details><summary>Phương thức đánh giá sự phù hợp (Thông tư 14/2026/TT-BKHCN)</summary><div class="post-content">
<p>Phương thức áp dụng cho từng sản phẩm được quy định tại QCVN tương ứng hoặc văn bản chuyên ngành, và phải được thể hiện trên giấy chứng nhận.</p>
<table class="tbl"><thead><tr><th>Phương thức</th><th>Nội dung đánh giá</th></tr></thead><tbody>
<tr><td>Phương thức 1</td><td>Thử nghiệm mẫu đại diện cho kiểu, loại sản phẩm.</td></tr>
<tr><td>Phương thức 2</td><td>Thử mẫu đại diện; giám sát bằng thử nghiệm mẫu lấy trên thị trường.</td></tr>
<tr><td>Phương thức 3</td><td>Thử mẫu đại diện; giám sát bằng thử nghiệm mẫu lấy tại nơi sản xuất.</td></tr>
<tr><td>Phương thức 4</td><td>Thử mẫu đại diện; đánh giá và giám sát hệ thống quản lý chất lượng (QMS).</td></tr>
<tr><td>Phương thức 5</td><td>Thử mẫu đại diện; đánh giá quá trình sản xuất/QMS; giám sát cả mẫu sản xuất lẫn mẫu thị trường.</td></tr>
<tr><td>Phương thức 6</td><td>Đánh giá hệ thống quản lý chất lượng (không thử mẫu kiểu loại).</td></tr>
<tr><td>Phương thức 7</td><td>Thử nghiệm và đánh giá theo từng lô sản phẩm, hàng hóa.</td></tr>
<tr><td>Phương thức 8</td><td>Thử nghiệm, đánh giá từng sản phẩm đơn chiếc.</td></tr>
</tbody></table></div></details>
</div></div>'),
       pt.hero_image = '/images/hero/vietnam-halong.jpg'
 WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
SELECT pt.id, pt.locale, pt.hero_image, LEFT(JSON_UNQUOTE(pt.content), 60) AS dau_noi_dung
  FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
