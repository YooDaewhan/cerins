-- 0176 (Brian duyet 18/12/2026): Chung Nhan > Viet Nam, 7 ngon ngu.
--   Trang tong quan: bo luu do 5 buoc va khoi "Dau CR duoc the hien..." trong muc Quy Dinh, bo o tab 4; them muc rieng ma tran 8 phuong thuc (TT 14/2026/TT-BKHCN Dieu 5, 6, Phu luc II).
--     Chi cap nhat khi do dai noi dung hien tai dung bang ban da doc tu web 18/12 (cot tong_quan_moi = 1 la da cap nhat).
--   3 trang con (Dau CR, Hop Quy, Hop Chuan): noi dung moi dang landing (cl-sec), luu do HTML thay anh.
--   Sao luu: bk_0176_page_translations. Hoan tac: 2026-12-18-viet-nam-phuong-thuc-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0176_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('vietnam', 'vietnam-cr', 'vietnam-lotrinh', 'vietnam-lotrinh-hopchuan');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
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
<div><span class="cl-ico cl-ico-shield"></span><b>Chứng Nhận Hợp Quy</b><p>Hỗ trợ chuẩn bị hồ sơ chứng nhận và công bố hợp quy theo QCVN cho sản phẩm sản xuất trong nước và hàng nhập khẩu, đúng phương thức đánh giá.</p><a class="cl-more" href="/vi/certification/vietnam/vietnam-lotrinh" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Chứng Nhận Hợp Chuẩn</b><p>Hỗ trợ chuẩn bị hồ sơ chứng nhận và công bố hợp chuẩn theo TCVN / tiêu chuẩn cơ sở khi doanh nghiệp cần hoặc khi văn bản viện dẫn.</p><a class="cl-more" href="/vi/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>Dấu Hợp Quy CR</b><p>Hướng dẫn điều kiện và quy trình sử dụng dấu CR, hình dạng và vị trí thể hiện theo Phụ lục I Thông tư 14/2026/TT-BKHCN.</p><a class="cl-more" href="/vi/certification/vietnam/vietnam-cr" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Thủ Tục Với Các Bộ Chuyên Ngành</b><p>Hỗ trợ chuẩn bị hồ sơ và theo dõi hồ sơ với các cơ quan quản lý chuyên ngành.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>Hỗ Trợ Giấy Phép Nhập Khẩu</b><p>Hỗ trợ chuẩn bị hồ sơ kiểm tra chuyên ngành, giấy phép nhập khẩu.</p></div>
<div><span class="cl-ico cl-ico-train"></span><b>Đào Tạo Tuân Thủ</b><p>Đào tạo cho doanh nghiệp về các quy định chứng nhận, công bố hợp quy và ghi nhãn theo khung pháp lý mới.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>Quy Trình <b>Chứng Nhận</b></h2>
<ol class="cl-tags">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Xác Định Yêu Cầu</b><p>Rà soát sản phẩm, xác định QCVN áp dụng, bộ quản lý chuyên ngành, mức độ rủi ro theo danh mục.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">02</span><b>Chuẩn Bị Hồ Sơ &amp; Thử Nghiệm</b><p>Phối hợp với tổ chức chứng nhận được công nhận thực hiện các thủ tục chứng nhận sản phẩm.</p></li>
<li><span class="cl-ico cl-ico-gov"></span><span class="n">03</span><b>Công Bố</b><p>Hỗ trợ công bố hợp chuẩn/hợp quy trên cổng thông tin điện tử.</p></li>
<li><span class="cl-ico cl-ico-ship"></span><span class="n">04</span><b>Thông Quan &amp; Duy Trì</b><p>Hỗ trợ thủ tục kiểm tra chuyên ngành và thông quan, hướng dẫn gắn dấu CR, ghi nhãn; giám sát và cập nhật hồ sơ sau chứng nhận.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Quy Định</div>
<p class="cl-lead">Từ 01/01/2026, việc quản lý chất lượng sản phẩm, hàng hóa vận hành theo khung pháp lý mới. Đây là cuộc chuyển đổi lớn nhất kể từ Luật Chất lượng sản phẩm, hàng hóa 2007.</p>
<h3>Quản Lý Theo Mức Độ Rủi Ro</h3>
<div class="cl-risk">
<div class="lo"><b>Rủi ro thấp</b><em>Tự công bố tiêu chuẩn áp dụng</em>Doanh nghiệp chủ động công bố tiêu chuẩn áp dụng (TCVN/TCCS) và chịu trách nhiệm; nhà nước quản lý chủ yếu bằng hậu kiểm, giám sát thị trường.</div>
<div class="mid"><b>Rủi ro trung bình</b><em>Tự công bố + tự đánh giá hoặc chứng nhận</em>Phải tự công bố tiêu chuẩn áp dụng; đồng thời tự đánh giá (nếu đáp ứng điều kiện) hoặc chứng nhận phù hợp QCVN bởi tổ chức chứng nhận được công nhận, rồi công bố hợp quy trước khi lưu thông.</div>
<div class="hi"><b>Rủi ro cao</b><em>Bắt buộc chứng nhận bên thứ ba được chỉ định</em>Tự công bố tiêu chuẩn áp dụng + bắt buộc chứng nhận phù hợp QCVN bởi tổ chức chứng nhận được chỉ định. Hàng nhập khẩu chịu thêm kiểm tra nhà nước về chất lượng khi nhập khẩu theo Điều 83 Nghị định 37/2026.</div>
</div><p><a class="cl-more" href="/vi/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self">Xem Bài Viết: Hàng Rủi Ro Trung Bình Và Rủi Ro Cao Từ 01/07/2026 ›</a></p>
<h3>Tra Cứu Thêm</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Khung pháp lý</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Phân biệt hợp chuẩn và hợp quy</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Một sản phẩm chịu quản lý của ai?</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Văn bản</th><th>Thời điểm</th><th>Nội dung chính</th></tr></thead><tbody>
<tr><td>Luật số 78/2025/QH15<br>sửa đổi Luật Chất lượng sản phẩm, hàng hóa</td><td>Quốc hội thông qua 18/06/2025, hiệu lực 01/01/2026</td><td>Chuyển sang quản lý theo mức độ rủi ro; bãi bỏ hàng loạt quy định của Luật 2007; tăng trách nhiệm doanh nghiệp: hệ thống tiếp nhận phản hồi, bồi thường thiệt hại, cập nhật dữ liệu chất lượng, phối hợp truy xuất nguồn gốc.</td></tr>
<tr><td>Nghị định 22/2026/NĐ-CP</td><td>Ngày 16/01/2026</td><td>Hướng dẫn thi hành Luật Tiêu chuẩn và Quy chuẩn kỹ thuật: quy trình xây dựng, ban hành, tiếp nhận và áp dụng QCVN/QCĐP, TCVN; công bố và sử dụng dấu hợp quy; hoạt động chứng nhận, công bố hợp chuẩn, hợp quy theo cơ chế quản lý rủi ro mới.</td></tr>
<tr><td>Nghị định 37/2026/NĐ-CP</td><td>Ngày 23/01/2026</td><td>Hướng dẫn thi hành Luật: phân loại rủi ro, nhãn hàng hóa, kiểm tra chuyên ngành; quy trình chứng nhận hợp quy hàng nhập khẩu chia 2 nhánh theo rủi ro.</td></tr>
<tr><td>Thông tư 14/2026/TT-BKHCN</td><td>Ngày 09/04/2026</td><td>Khung hoàn toàn mới về chứng nhận hợp chuẩn, chứng nhận hợp quy: 08 phương thức đánh giá sự phù hợp; hình dạng dấu hợp quy (dấu CR); đăng ký công bố trên Cơ sở dữ liệu quốc gia về tiêu chuẩn, đo lường, chất lượng.</td></tr>
<tr><td>Thông tư của các bộ ngành<br>quy định danh mục sản phẩm, hàng hóa có mức độ rủi ro trung bình, rủi ro cao</td><td>Năm 2026</td><td>Từng bộ quản lý chuyên ngành (BKHCN, BCT, BYT, BXD…) ban hành danh mục sản phẩm, hàng hóa rủi ro trung bình và rủi ro cao thuộc phạm vi quản lý của mình, kèm yêu cầu quản lý chất lượng tương ứng — đây là căn cứ trực tiếp để doanh nghiệp xác định nghĩa vụ pháp lý với từng sản phẩm.</td></tr>
</tbody></table></div>
<div class="post-content">
<p>Hầu hết sai sót của doanh nghiệp bắt nguồn từ việc nhầm lẫn hai khái niệm này, dẫn đến chọn sai QCVN, sai bộ quản lý hoặc làm thiếu thủ tục.</p>
<table class="tbl"><thead><tr><th>Hợp chuẩn (TCVN / tiêu chuẩn cơ sở)</th><th>Hợp quy (QCVN / QCĐP)</th></tr></thead><tbody><tr>
<td><ul><li>Chứng minh sản phẩm phù hợp với tiêu chuẩn — TCVN hoặc tiêu chuẩn cơ sở (TCCS)</li><li>Về nguyên tắc mang tính tự nguyện, trừ khi văn bản chuyên ngành viện dẫn thành bắt buộc</li><li>Sản xuất trong nước thường thực hiện công bố hợp chuẩn khi cần tạo niềm tin thị trường hoặc theo yêu cầu đối tác</li><li>Kết quả thể hiện bằng bản công bố hợp chuẩn (và chứng nhận hợp chuẩn nếu qua tổ chức thứ ba)</li></ul></td>
<td><ul><li>Chứng minh sản phẩm phù hợp với quy chuẩn kỹ thuật — QCVN (quốc gia) hoặc QCĐP (địa phương)</li><li>Quy chuẩn kỹ thuật luôn mang tính bắt buộc với nhóm sản phẩm nằm trong phạm vi điều chỉnh</li><li>Nhiều sản phẩm nhập khẩu phải công bố hợp quy trước khi thông quan, đồng thời chịu kiểm tra nhà nước về chất lượng hàng nhập khẩu</li><li>Sản phẩm đã công bố hợp quy được gắn dấu hợp quy (CR) trước khi lưu thông</li></ul></td>
</tr></tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Bộ quản lý chuyên ngành</th><th>Nhóm sản phẩm tiêu biểu</th></tr></thead><tbody>
<tr><td>Bộ Khoa học và Công nghệ (BKHCN)</td><td>Máy móc thiết bị, vật liệu xây dựng, mũ bảo hiểm, dây và cáp điện, nhiệt kế, đồ dùng gia đình, thiết bị viễn thông…</td></tr>
<tr><td>Bộ Công Thương (BCT)</td><td>Xăng dầu nhiên liệu, LPG và thiết bị gas, sơn, hóa chất, thép xây dựng, dệt may, điện năng lượng mặt trời…</td></tr>
<tr><td>Bộ Y tế (BYT)</td><td>Thiết bị y tế, mỹ phẩm, đồ uống, sản phẩm bảo vệ sức khỏe…</td></tr>
<tr><td>Bộ Xây dựng (BXD)</td><td>Vật liệu xây dựng, sản phẩm trong công trình xây dựng (QCVN 16:2023/BXD…); phương tiện, phụ tùng…</td></tr>
<tr><td>Bộ Nông nghiệp và Môi trường (BNNMT)</td><td>Phân bón, thuốc BVTV; thiết bị khai thác khoáng sản, mỏ…</td></tr>
<tr><td>Bộ Công an (BCA)</td><td>Phương tiện phòng cháy, chữa cháy và cứu nạn, cứu hộ; pháo hoa…</td></tr>
</tbody></table>
<p>Một sản phẩm có thể cùng lúc chịu quản lý của nhiều Bộ (ví dụ thiết bị điện gia dụng: QCVN an toàn điện của BKHCN + yêu cầu năng lượng/hóa chất của BCT). Việc xác định đúng QCVN và đúng bộ quản lý là bước quan trọng nhất — lỗi này khiến phần lớn hồ sơ bị từ chối hoặc kéo dài thông quan.</p>
</div>
</div>
</div>
</div></div>
<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Phương Thức Đánh Giá</div>
<h3 class="vn-h3">8 Phương Thức Đánh Giá Sự Phù Hợp</h3>
<div class="vn-pt-wrap">
<p class="vn-pt-lead">Phương thức áp dụng cho từng sản phẩm được quy định tại QCVN tương ứng hoặc văn bản quy phạm pháp luật chuyên ngành, và phải được ghi cụ thể trên giấy chứng nhận.</p>
<div class="vn-pt-legend"><span class="g1">Theo kiểu, loại sản phẩm</span><span class="g2">Theo hệ thống quản lý</span><span class="g3">Theo lô hoặc từng sản phẩm</span></div>
<table class="vn-pt">
<thead><tr><th>Phương thức</th><th>Thử nghiệm mẫu</th><th>Đánh giá quá trình sản xuất</th><th>Đánh giá hệ thống quản lý</th><th>Giám sát sau chứng nhận</th><th>Giá trị của chứng nhận</th></tr></thead>
<tbody>
<tr class="g1"><td><b><span>Phương thức</span>1</b><small class="no-hi">Không áp dụng cho hàng rủi ro cao</small></td><td><span class="m">Thử nghiệm mẫu</span><i class="y"></i>Mẫu đại diện kiểu, loại</td><td><span class="m">Quá trình sản xuất</span><i class="n"></i></td><td><span class="m">Hệ thống quản lý</span><i class="n"></i></td><td><span class="m">Giám sát</span><i class="n"></i>Không giám sát</td><td><span class="m">Giá trị</span>Kiểu, loại đã được lấy mẫu thử nghiệm</td></tr>
<tr class="g1"><td><b><span>Phương thức</span>2</b></td><td><span class="m">Thử nghiệm mẫu</span><i class="y"></i>Mẫu đại diện kiểu, loại</td><td><span class="m">Quá trình sản xuất</span><i class="n"></i></td><td><span class="m">Hệ thống quản lý</span><i class="n"></i></td><td><span class="m">Giám sát</span><i class="y"></i>Thử nghiệm mẫu lấy <em>trên thị trường</em></td><td><span class="m">Giá trị</span>Tối đa 05 năm</td></tr>
<tr class="g1"><td><b><span>Phương thức</span>3</b></td><td><span class="m">Thử nghiệm mẫu</span><i class="y"></i>Mẫu đại diện kiểu, loại</td><td><span class="m">Quá trình sản xuất</span><i class="y"></i></td><td><span class="m">Hệ thống quản lý</span><i class="n"></i></td><td><span class="m">Giám sát</span><i class="y"></i>Thử nghiệm mẫu lấy <em>tại nơi sản xuất</em> + đánh giá quá trình sản xuất</td><td><span class="m">Giá trị</span>Tối đa 05 năm</td></tr>
<tr class="g1"><td><b><span>Phương thức</span>4</b></td><td><span class="m">Thử nghiệm mẫu</span><i class="y"></i>Mẫu đại diện kiểu, loại</td><td><span class="m">Quá trình sản xuất</span><i class="y"></i></td><td><span class="m">Hệ thống quản lý</span><i class="n"></i></td><td><span class="m">Giám sát</span><i class="y"></i>Thử nghiệm mẫu lấy <em>tại nơi sản xuất, trên thị trường hoặc cả hai</em> + đánh giá quá trình sản xuất</td><td><span class="m">Giá trị</span>Tối đa 05 năm</td></tr>
<tr class="g1"><td><b><span>Phương thức</span>5</b></td><td><span class="m">Thử nghiệm mẫu</span><i class="y"></i>Mẫu đại diện kiểu, loại</td><td colspan="2" class="or"><span class="m">Đánh giá</span><i class="y"></i>Quá trình sản xuất <u>hoặc</u> hệ thống quản lý</td><td class="gs"><span class="m">Giám sát</span><i class="y"></i>Thử nghiệm mẫu lấy <em>tại nơi sản xuất, trên thị trường hoặc cả hai</em> + đánh giá như lần đầu</td><td><span class="m">Giá trị</span>Tối đa 05 năm</td></tr>
<tr class="g2"><td><b><span>Phương thức</span>6</b><small class="no-hi">Không áp dụng cho hàng rủi ro cao</small></td><td><span class="m">Thử nghiệm mẫu</span><i class="n"></i></td><td><span class="m">Quá trình sản xuất</span><i class="n"></i></td><td><span class="m">Hệ thống quản lý</span><i class="y"></i></td><td><span class="m">Giám sát</span><i class="y"></i>Đánh giá hệ thống quản lý, không quá 12 tháng/lần</td><td><span class="m">Giá trị</span>Tối đa 05 năm</td></tr>
<tr class="g3"><td><b><span>Phương thức</span>7</b></td><td><span class="m">Thử nghiệm mẫu</span><i class="y"></i>Mẫu lấy ngẫu nhiên, đại diện cho lô</td><td><span class="m">Quá trình sản xuất</span><i class="n"></i></td><td><span class="m">Hệ thống quản lý</span><i class="n"></i></td><td><span class="m">Giám sát</span><i class="n"></i>Không giám sát</td><td><span class="m">Giá trị</span>Chỉ cho lô hàng cụ thể</td></tr>
<tr class="g3"><td><b><span>Phương thức</span>8</b></td><td><span class="m">Thử nghiệm mẫu</span><i class="y"></i>Thử nghiệm hoặc giám định toàn bộ sản phẩm</td><td><span class="m">Quá trình sản xuất</span><i class="n"></i></td><td><span class="m">Hệ thống quản lý</span><i class="n"></i></td><td><span class="m">Giám sát</span><i class="n"></i>Không giám sát</td><td><span class="m">Giá trị</span>Chỉ cho từng sản phẩm đơn chiếc</td></tr>
</tbody>
</table>
<div class="vn-freq">
<b>Tần suất giám sát (Phương thức 2–5)</b>
<div><span class="hi">Rủi ro cao</span>Không quá 12 tháng/lần</div>
<div><span class="mid">Rủi ro trung bình</span>Lần đầu không quá 12 tháng, các lần sau không quá 24 tháng/lần</div>
<div><span class="lo">Rủi ro thấp</span>Theo thỏa thuận giữa tổ chức chứng nhận và doanh nghiệp</div>
</div>
<p class="vn-src">Căn cứ: Điều 5, Điều 6 và Phụ lục II Thông tư 14/2026/TT-BKHCN.</p>
</div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'vi' AND CHAR_LENGTH(CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END) = 12072;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w vn-cr-hero">
<div>
<div class="cl-k">Dấu Hợp Quy CR</div>
<h2 class="cl-h">Dấu CR Là Gì?</h2>
<p class="cl-intro">Dấu hợp quy CR là dấu hiệu cho biết sản phẩm, hàng hóa đã được đánh giá phù hợp với quy chuẩn kỹ thuật (QCVN) áp dụng. Với những sản phẩm thuộc danh mục quản lý bắt buộc, gắn dấu CR là bước bắt buộc phải hoàn thành trước khi đưa sản phẩm ra thị trường.</p>
<p class="vn-sub"><b>Lưu ý:</b> Dấu CR không phải là một “chứng nhận” độc lập, mà là dấu hiệu thể hiện sản phẩm đã hoàn tất các bước đánh giá hợp quy theo quy định. Để gắn dấu CR đúng cách, doanh nghiệp cần xác định:</p>
<div class="vn-chips"><span>QCVN áp dụng cho sản phẩm</span><span>Phương thức đánh giá phù hợp (chứng nhận hoặc tự đánh giá)</span><span>Thủ tục công bố hợp quy</span><span>Các yêu cầu quản lý chuyên ngành liên quan</span></div>
</div>
<span class="cl-cr-big vn-cr-logo"></span>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Phạm Vi</div>
<h3 class="vn-h3">Khi Nào Doanh Nghiệp Cần Quan Tâm Đến CR?</h3>
<div class="vn-when">
<div><span class="cl-ico cl-ico-doc"></span>Sản phẩm thuộc phạm vi điều chỉnh của một QCVN hoặc quy chuẩn kỹ thuật địa phương đang có hiệu lực.</div>
<div><span class="cl-ico cl-ico-shield"></span>Sản phẩm được yêu cầu chứng nhận hợp quy, công bố hợp quy hoặc kiểm tra chất lượng theo quy định chuyên ngành.</div>
<div><span class="cl-ico cl-ico-chart"></span>Sản phẩm thuộc nhóm rủi ro trung bình hoặc cao, chịu biện pháp quản lý tương ứng.</div>
<div><span class="cl-ico cl-ico-ship"></span>Doanh nghiệp sản xuất trong nước hoặc nhập khẩu để lưu thông tại thị trường Việt Nam.</div>
</div>
<p class="vn-link"><a href="/vi/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self" rel="noopener noreferrer">Xem Bài Viết: Hàng Rủi Ro Trung Bình Và Rủi Ro Cao Từ 01/07/2026 ›</a></p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Hình Dạng Và Cách Thể Hiện</div>
<h3 class="vn-h3">Dấu CR Được Thể Hiện Như Thế Nào?</h3>
<div class="vn-shape">
<figure><img src="/uploads/mu2bp70s-9b918d187b52.png" alt="Hình dạng và kích thước cơ bản của dấu hợp quy" /><figcaption>Hình dạng và kích thước cơ bản theo Phụ lục I Thông tư 14/2026/TT-BKHCN: H = 1,5a; h = 0,5H; C = 7,5H</figcaption></figure>
<ol class="vn-rules">
<li><b>Đúng hình dạng, tỷ lệ</b>Có thể phóng to, thu nhỏ nhưng phải giữ đúng tỷ lệ kích thước cơ bản và nhận biết được bằng mắt thường.</li>
<li><b>Đúng vị trí</b>Trực tiếp trên sản phẩm, bao bì, nhãn hàng hóa hoặc trong tài liệu kỹ thuật.</li>
<li><b>Dễ thấy, bền</b>Ở vị trí dễ thấy, dễ đọc; không dễ tẩy xóa và không thể bóc ra gắn lại.</li>
<li><b>Một màu</b>Thiết kế và thể hiện cùng một màu, dễ nhận biết.</li>
<li><b>Nhiều QCVN</b>Sản phẩm chịu nhiều quy chuẩn chỉ được dùng dấu khi đã phù hợp với tất cả các quy chuẩn tương ứng.</li>
<li><b>Nhãn điện tử</b>Dấu thể hiện trong nhãn điện tử; khi đó yêu cầu về vị trí và độ bền ở trên không bắt buộc.</li>
</ol>
</div>
<p class="vn-src">Căn cứ: khoản 2 Điều 4 và Phụ lục I Thông tư 14/2026/TT-BKHCN.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Lộ Trình</div>
<h3 class="vn-h3">Lộ Trình Tuân Thủ Tổng Quát</h3>
<p class="vn-sub">Dấu CR là bước 7 trong lộ trình chứng nhận hợp quy. <a href="/vi/certification/vietnam/vietnam-lotrinh" target="_self" rel="noopener noreferrer">Xem chi tiết từng bước ›</a></p>
<ol class="vn-road vn-road-sm">
<li><b>Nhận diện sản phẩm</b></li>
<li><b>Đối chiếu QCVN và văn bản quản lý</b></li>
<li><b>Xác định mức rủi ro và phương thức</b></li>
<li><b>Thử nghiệm, đánh giá</b></li>
<li><b>Chứng nhận hợp quy hoặc tự đánh giá</b></li>
<li><b>Đăng ký công bố hợp quy</b></li>
<li class="cr"><b>Gắn dấu CR và ghi nhãn</b></li>
<li><b>Duy trì sự phù hợp</b></li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="vn-cta"><p><b>Chưa Chắc Sản Phẩm Của Bạn Có Cần CR?</b> Xác định đúng QCVN, phương thức đánh giá và thủ tục công bố phù hợp cho từng sản phẩm không phải lúc nào cũng đơn giản. CERINS hỗ trợ doanh nghiệp rà soát yêu cầu áp dụng và chuẩn bị hồ sơ chứng nhận, công bố hợp quy đúng quy định, giúp sản phẩm sẵn sàng lưu thông đúng tiến độ. Liên hệ CERINS để được hỗ trợ cụ thể cho sản phẩm của bạn.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-cr' AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">Chứng Nhận Hợp Quy</div>
<h2 class="cl-h">Lộ Trình Chứng Nhận Hợp Quy: Từ Xác Định QCVN Đến Sử Dụng Dấu CR</h2>
<p class="cl-intro">Lộ trình dưới đây giúp doanh nghiệp hình dung các bước thường gặp — từ xác định phạm vi QCVN áp dụng đến sử dụng dấu CR và duy trì sự phù hợp sau chứng nhận. Công bố hợp quy là hoạt động bắt buộc đối với sản phẩm thuộc phạm vi điều chỉnh của quy chuẩn kỹ thuật.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Bước 1</div>
<h3 class="vn-h3">Khi Nào Doanh Nghiệp Cần Chứng Nhận Hợp Chuẩn Hoặc Hợp Quy?</h3>
<p class="vn-sub">Trả lời lần lượt từng câu hỏi. Nếu “Không”, đi theo nhánh bên phải.</p>
<ol class="vn-gate">
<li><span class="q">Có QCVN, quy chuẩn địa phương hoặc văn bản chuyên ngành áp dụng cho sản phẩm?</span><span class="go">Có</span><span class="x"><em>Không</em>Có tiêu chuẩn hoặc yêu cầu chứng nhận từ pháp luật, hợp đồng hay khách hàng? → <a href="/vi/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self" rel="noopener noreferrer">Hợp chuẩn</a>; nếu không: chưa bắt buộc chứng nhận, có thể tự nguyện áp dụng tiêu chuẩn</span></li>
<li><span class="q">Sản phẩm có thuộc chính xác phạm vi điều chỉnh của quy chuẩn?</span><span class="go">Có</span><span class="x"><em>Không</em>Xem xét như trường hợp không có QCVN áp dụng (nhánh “Không” của câu 1)</span></li>
<li><span class="q">Sản phẩm có thuộc trường hợp được miễn công bố hợp quy?</span><span class="go">Không</span><span class="x"><em>Có</em>Biện pháp quản lý khác: thực hiện yêu cầu chất lượng chuyên ngành tương ứng</span></li>
<li><span class="q">Quy định có yêu cầu chứng nhận bởi bên thứ ba?</span><span class="go">Có</span><span class="x"><em>Không</em>Tự đánh giá hoặc sử dụng kết quả được thừa nhận, rồi đăng ký công bố hợp quy</span></li>
<li class="end"><span class="q">Thử nghiệm và chứng nhận hợp quy theo phương thức QCVN quy định → đăng ký công bố hợp quy → gắn dấu CR, ghi nhãn, đưa ra thị trường</span></li>
</ol>
<p class="vn-warn">Không kết luận chỉ dựa trên mã HS. Phải xem xét đồng thời mô tả, cấu tạo, tính năng, mục đích sử dụng, phạm vi QCVN và văn bản quản lý chuyên ngành.</p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Bước 2</div>
<h3 class="vn-h3">Lộ Trình Tuân Thủ</h3>
<ol class="vn-road">
<li><b>Nhận diện sản phẩm</b>Tên hàng, model, cấu tạo, thông số kỹ thuật, công dụng và đối tượng sử dụng</li>
<li><b>Đối chiếu QCVN và văn bản quản lý</b>QCVN, danh mục sản phẩm, mã HS và quy định chuyên ngành liên quan</li>
<li><b>Xác định mức rủi ro và phương thức</b>Cơ chế đánh giá sự phù hợp theo QCVN hoặc văn bản chuyên ngành</li>
<li><b>Thử nghiệm, đánh giá</b>Thử nghiệm, đánh giá quá trình sản xuất hoặc hệ thống quản lý khi phương thức yêu cầu</li>
<li><b>Chứng nhận hợp quy hoặc tự đánh giá</b>Theo cơ chế được QCVN hoặc văn bản chuyên ngành cho phép</li>
<li><b>Đăng ký công bố hợp quy</b>Trên Cơ sở dữ liệu quốc gia về tiêu chuẩn, đo lường, chất lượng</li>
<li class="cr"><b>Gắn dấu CR và ghi nhãn</b>Chỉ thực hiện sau khi đã đáp ứng đầy đủ điều kiện</li>
<li><b>Duy trì sự phù hợp</b>Kiểm soát chất lượng, giám sát, lưu hồ sơ và xử lý thay đổi trong thời gian hiệu lực</li>
</ol>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Căn Cứ Công Bố</div>
<h3 class="vn-h3">Công Bố Hợp Quy Dựa Trên Kết Quả Nào?</h3>
<div class="vn-basis">
<div><b>a</b>Chứng nhận hợp quy của tổ chức chứng nhận được chỉ định</div>
<div><b>b</b>Chứng nhận hợp quy của tổ chức chứng nhận được công nhận</div>
<div><b>c</b>Tự đánh giá của doanh nghiệp, trên cơ sở kết quả thử nghiệm của tổ chức thử nghiệm được công nhận hoặc chỉ định</div>
<div><b>d</b>Kết quả đánh giá sự phù hợp của tổ chức quốc tế, khu vực, nước ngoài được thừa nhận</div>
</div>
<p class="vn-src">Căn cứ được áp dụng tùy mức độ rủi ro của sản phẩm (khoản 2 Điều 11 Thông tư 14/2026/TT-BKHCN).</p>
</div></div>

<div class="cl-sec"><div class="cl-w vn-two">
<div>
<div class="cl-k">Hồ Sơ</div>
<h3 class="vn-h3">Hồ Sơ Thường Cần Chuẩn Bị</h3>
<ul class="vn-check">
<li>Thông tin pháp lý của doanh nghiệp và nhà sản xuất.</li>
<li>Catalogue, tiêu chuẩn sản phẩm, bản vẽ hoặc mô tả kỹ thuật.</li>
<li>Thông tin model/kiểu loại và phạm vi sản phẩm.</li>
<li>Nhãn sản phẩm và thông tin dự kiến thể hiện trên hàng hóa.</li>
<li>Tài liệu về quá trình sản xuất hoặc hệ thống quản lý (khi phương thức đánh giá yêu cầu).</li>
<li>Mẫu thử và các kết quả thử nghiệm/chứng nhận liên quan (nếu có).</li>
</ul>
</div>
<div>
<div class="cl-k">Lưu Ý</div>
<h3 class="vn-h3">Ba Lưu Ý Quan Trọng</h3>
<ol class="vn-note">
<li><b>Đừng chỉ dựa vào mã HS.</b>Cần đọc kỹ phạm vi áp dụng và các trường hợp loại trừ trong QCVN tương ứng.</li>
<li><b>Kết quả thử nghiệm chưa chắc đã đủ.</b>Một số phương thức đánh giá còn yêu cầu kiểm tra quá trình sản xuất hoặc hệ thống quản lý.</li>
<li><b>Không gắn dấu CR trước khi đủ điều kiện.</b>Chỉ sử dụng sau khi hoàn thành chứng nhận/công bố và các yêu cầu liên quan.</li>
</ol>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>Chưa chắc hồ sơ của bạn đã đủ hoặc đúng phương thức? CERINS hỗ trợ rà soát phạm vi QCVN, chuẩn bị hồ sơ và đồng hành cùng doanh nghiệp qua từng bước của lộ trình chứng nhận. Liên hệ CERINS để được hỗ trợ.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh' AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">Chứng Nhận Hợp Chuẩn</div>
<h2 class="cl-h">Lộ Trình Chứng Nhận Và Công Bố Hợp Chuẩn</h2>
<p class="cl-intro">Hợp chuẩn giúp doanh nghiệp chứng minh sản phẩm phù hợp với tiêu chuẩn đã lựa chọn. Công bố hợp chuẩn về nguyên tắc là tự nguyện.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Giai Đoạn 1</div>
<h3 class="vn-h3">Chứng Nhận Hợp Chuẩn</h3>
<ol class="vn-loop">
<li><b>Xác định sản phẩm và tiêu chuẩn áp dụng</b>Phạm vi • Kiểu/loại • Tiêu chuẩn</li>
<li><b>Lựa chọn phương thức chứng nhận</b>Đặc tính • Sản xuất • Mức rủi ro</li>
<li><b>Đăng ký chứng nhận</b>Hồ sơ pháp lý và tài liệu kỹ thuật</li>
<li><b>Lấy mẫu, thử nghiệm và đánh giá</b>Mẫu • Thử nghiệm • Quá trình • Hệ thống quản lý</li>
<li><b>Xem xét và cấp giấy chứng nhận</b>Đáp ứng tiêu chuẩn • Xử lý điểm không phù hợp</li>
<li><b>Giám sát và duy trì chứng nhận</b>Duy trì sự phù hợp trong thời hạn hiệu lực</li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Giai Đoạn 2</div>
<h3 class="vn-h3">Công Bố Hợp Chuẩn</h3>
<div class="vn-decl">
<div class="src"><span><b>A</b>Giấy chứng nhận hợp chuẩn</span><span><b>B</b>Kết quả tự đánh giá</span></div>
<ol>
<li><b><span>Bước 1 · </span>Lập thông báo công bố hợp chuẩn</b>Xác định rõ tiêu chuẩn áp dụng và thông tin sản phẩm cần công bố</li>
<li><b><span>Bước 2 · </span>Thông báo trên Cơ sở dữ liệu quốc gia</b>Nhận mã số xác nhận; nộp trực tiếp hoặc qua bưu chính khi hệ thống chưa đáp ứng</li>
</ol>
<div class="end">Lưu hồ sơ<br />Duy trì kiểm soát<br />Công bố lại khi có thay đổi</div>
</div>
<div class="vn-mark-note">
<b>Lưu ý về sử dụng dấu</b>
<p>Nếu công bố hợp chuẩn dựa trên kết quả tự đánh giá, doanh nghiệp <strong>không được</strong> sử dụng dấu hợp chuẩn của tổ chức chứng nhận.</p>
<p>Không cấp dấu chứng nhận hợp chuẩn đối với Phương thức 1 (khoản 10 Điều 6 Thông tư 14/2026/TT-BKHCN).</p>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>Chưa rõ nên chứng nhận hay tự đánh giá để công bố hợp chuẩn? CERINS cung cấp thông tin về các cơ chế công bố theo quy định và hỗ trợ doanh nghiệp hoàn tất hồ sơ công bố đúng quy định. Liên hệ CERINS để được hỗ trợ.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh-hopchuan' AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Why CERINS</div><h2>Technical regulation and standard conformity certification in Vietnam.<b>CERINS provides one-stop support.</b></h2></div>
<ul>
<li>CERINS'' office in Ho Chi Minh City directly supports customers in Vietnam.</li>
<li>Up to date with the new legal framework: we continuously track the latest legal regulations and update our internal electronic lookup system, enabling us to respond quickly to customer requests.</li>
<li>Multi-market experience, multilingual support — exporters already familiar with CE, CCC, EAC… get a single, consistent point of contact when bringing goods into Vietnam.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS Services</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>Technical Regulation Conformity Certification</b><p>Support in preparing documents for certification and declaration of conformity with QCVN for domestically manufactured and imported products, using the correct assessment method.</p><a class="cl-more" href="/en/certification/vietnam/vietnam-lotrinh" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Standard Conformity Certification</b><p>Support in preparing documents for certification and declaration of conformity with TCVN / company standards when needed by the business or required by regulations.</p><a class="cl-more" href="/en/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CR Conformity Mark</b><p>Guidance on the conditions and procedure for using the CR mark, its shape and placement under Annex I of Circular 14/2026/TT-BKHCN.</p><a class="cl-more" href="/en/certification/vietnam/vietnam-cr" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Procedures With Line Ministries</b><p>Support preparing and tracking dossiers with the specialized regulatory authorities.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>Import Licence Support</b><p>Support in preparing documents for specialized inspection and import licences.</p></div>
<div><span class="cl-ico cl-ico-train"></span><b>Compliance Training</b><p>Training for businesses on certification, declaration of conformity and labelling requirements under the new legal framework.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>Certification <b>Process</b></h2>
<ol class="cl-tags">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Identify Requirements</b><p>Review the product; identify the applicable QCVN, line ministry and risk level according to the lists.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">02</span><b>Dossier Preparation &amp; Testing</b><p>Coordinate with accredited certification bodies to carry out the product certification procedures.</p></li>
<li><span class="cl-ico cl-ico-gov"></span><span class="n">03</span><b>Declaration</b><p>Support declaring standard/technical regulation conformity on the online portal</p></li>
<li><span class="cl-ico cl-ico-ship"></span><span class="n">04</span><b>Customs Clearance &amp; Maintenance</b><p>Support specialized inspection and customs clearance procedures, guidance on CR marking and labelling; surveillance and dossier updates after certification.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Regulations</div>
<p class="cl-lead">From 01/01/2026, quality management of products and goods operates under a new legal framework. This is the largest transformation since the 2007 Law on Product and Goods Quality.</p>
<h3>Risk-Based Management</h3>
<div class="cl-risk">
<div class="lo"><b>Low risk</b><em>Self-declaration of applied standards</em>The business proactively declares the applied standards (TCVN/TCCS) and takes responsibility; the state manages mainly through post-market inspection and market surveillance.</div>
<div class="mid"><b>Medium risk</b><em>Self-declaration + self-assessment or certification</em>Must self-declare the applied standards; and also self-assess (if eligible) or obtain QCVN conformity certification from an accredited certification body, then declare conformity before placing on the market.</div>
<div class="hi"><b>High risk</b><em>Mandatory certification by a designated third party</em>Self-declaration of applied standards + mandatory QCVN conformity certification by a designated certification body. Imported goods are additionally subject to state quality inspection on import under Article 83 of Decree 37/2026.</div>
</div><p><a class="cl-more" href="/en/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self">Read the Article: Medium-Risk and High-Risk Goods from 01/07/2026 ›</a></p>
<h3>Further Reference</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Legal framework</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Standard conformity vs. technical regulation conformity</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Which ministry manages a product?</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Document</th><th>Date</th><th>Key content</th></tr></thead><tbody>
<tr><td>Law No. 78/2025/QH15<br>amending the Law on Product and Goods Quality</td><td>Passed by the National Assembly on 18/06/2025, effective 01/01/2026</td><td>Shift to risk-based management; repeal of many provisions of the 2007 Law; increased business responsibilities: feedback-handling systems, compensation for damage, updating quality data, cooperation in traceability.</td></tr>
<tr><td>Decree 22/2026/ND-CP</td><td>16/01/2026</td><td>Guiding the Law on Standards and Technical Regulations: procedures for developing, issuing, receiving and applying QCVN/QCDP and TCVN; declaring and using the conformity mark; certification activities and declarations of standard and technical regulation conformity under the new risk-management mechanism.</td></tr>
<tr><td>Decree 37/2026/ND-CP</td><td>23/01/2026</td><td>Guiding the Law: risk classification, goods labelling, specialized inspection; the conformity certification procedure for imported goods split into 2 tracks by risk level.</td></tr>
<tr><td>Circular 14/2026/TT-BKHCN</td><td>09/04/2026</td><td>An entirely new framework for standard and technical regulation conformity certification: 08 conformity assessment methods; the shape of the conformity mark (CR mark); registration of declarations on the National Database on Standards, Metrology and Quality.</td></tr>
<tr><td>Circulars of the ministries<br>listing medium-risk and high-risk products and goods</td><td>2026</td><td>Each line ministry (MOST, MOIT, MOH, MOC…) issues lists of medium-risk and high-risk products and goods within its scope, together with the corresponding quality management requirements — the direct basis for businesses to determine their legal obligations for each product.</td></tr>
</tbody></table></div>
<div class="post-content">
<p>Most business errors stem from confusing these two concepts, leading to the wrong QCVN, the wrong ministry or incomplete procedures.</p>
<table class="tbl"><thead><tr><th>Standard conformity (TCVN / company standard)</th><th>Technical regulation conformity (QCVN / QCDP)</th></tr></thead><tbody><tr>
<td><ul><li>Demonstrates that the product conforms to a standard — TCVN or a company standard (TCCS)</li><li>Voluntary in principle, unless made mandatory by sector-specific regulations</li><li>Domestic manufacturers usually declare standard conformity to build market trust or at a partner''s request</li><li>Result: a declaration of standard conformity (and a standard conformity certificate if via a third party)</li></ul></td>
<td><ul><li>Demonstrates that the product conforms to a technical regulation — QCVN (national) or QCDP (local)</li><li>Technical regulations are always mandatory for products within their scope</li><li>Many imported products must declare conformity before customs clearance and are also subject to state quality inspection of imports</li><li>Products that have declared conformity bear the CR mark before being placed on the market</li></ul></td>
</tr></tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Line ministry</th><th>Typical product groups</th></tr></thead><tbody>
<tr><td>Ministry of Science and Technology (MOST)</td><td>Machinery and equipment, building materials, helmets, electric wires and cables, thermometers, household appliances, telecommunications equipment…</td></tr>
<tr><td>Ministry of Industry and Trade (MOIT)</td><td>Petroleum and fuels, LPG and gas appliances, paints, chemicals, construction steel, textiles and garments, solar power…</td></tr>
<tr><td>Ministry of Health (MOH)</td><td>Medical devices, cosmetics, beverages, health supplements…</td></tr>
<tr><td>Ministry of Construction (MOC)</td><td>Building materials, products used in construction works (QCVN 16:2023/BXD…); vehicles, spare parts…</td></tr>
<tr><td>Ministry of Agriculture and Environment (MAE)</td><td>Fertilizers, plant protection products; mining equipment…</td></tr>
<tr><td>Ministry of Public Security (MPS)</td><td>Fire prevention, firefighting and rescue equipment; fireworks…</td></tr>
</tbody></table>
<p>A product may be managed by several ministries at once (e.g. household electrical appliances: MOST''s electrical safety QCVN + MOIT''s energy/chemical requirements). Identifying the correct QCVN and the correct ministry is the most important step — this error causes most dossiers to be rejected or customs clearance to be delayed.</p>
</div>
</div>
</div>
</div></div>
<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Assessment Methods</div>
<h3 class="vn-h3">8 Conformity Assessment Methods</h3>
<div class="vn-pt-wrap">
<p class="vn-pt-lead">The method applied to each product is specified in the corresponding QCVN or sector-specific legal document and must be stated on the certificate.</p>
<div class="vn-pt-legend"><span class="g1">By product type/category</span><span class="g2">By management system</span><span class="g3">By batch or individual product</span></div>
<table class="vn-pt">
<thead><tr><th>Method</th><th>Sample Testing</th><th>Production Process Assessment</th><th>Management System Assessment</th><th>Post-Certification Surveillance</th><th>Certificate Validity</th></tr></thead>
<tbody>
<tr class="g1"><td><b><span>Method </span>1</b><small class="no-hi">Not applicable to high-risk goods</small></td><td><span class="m">Sample testing</span><i class="y"></i>Representative sample of the type/category</td><td><span class="m">Production process</span><i class="n"></i></td><td><span class="m">Management system</span><i class="n"></i></td><td><span class="m">Surveillance</span><i class="n"></i>No surveillance</td><td><span class="m">Validity</span>The type/category sampled and tested</td></tr>
<tr class="g1"><td><b><span>Method </span>2</b></td><td><span class="m">Sample testing</span><i class="y"></i>Representative sample of the type/category</td><td><span class="m">Production process</span><i class="n"></i></td><td><span class="m">Management system</span><i class="n"></i></td><td><span class="m">Surveillance</span><i class="y"></i>Testing of samples taken <em>from the market</em></td><td><span class="m">Validity</span>Up to 5 years</td></tr>
<tr class="g1"><td><b><span>Method </span>3</b></td><td><span class="m">Sample testing</span><i class="y"></i>Representative sample of the type/category</td><td><span class="m">Production process</span><i class="y"></i></td><td><span class="m">Management system</span><i class="n"></i></td><td><span class="m">Surveillance</span><i class="y"></i>Testing of samples taken <em>at the production site</em> + production process assessment</td><td><span class="m">Validity</span>Up to 5 years</td></tr>
<tr class="g1"><td><b><span>Method </span>4</b></td><td><span class="m">Sample testing</span><i class="y"></i>Representative sample of the type/category</td><td><span class="m">Production process</span><i class="y"></i></td><td><span class="m">Management system</span><i class="n"></i></td><td><span class="m">Surveillance</span><i class="y"></i>Testing of samples taken <em>at the production site, from the market, or both</em> + production process assessment</td><td><span class="m">Validity</span>Up to 5 years</td></tr>
<tr class="g1"><td><b><span>Method </span>5</b></td><td><span class="m">Sample testing</span><i class="y"></i>Representative sample of the type/category</td><td colspan="2" class="or"><span class="m">Assessment</span><i class="y"></i>Production process <u>or</u> management system</td><td class="gs"><span class="m">Surveillance</span><i class="y"></i>Testing of samples taken <em>at the production site, from the market, or both</em> + assessment as at initial certification</td><td><span class="m">Validity</span>Up to 5 years</td></tr>
<tr class="g2"><td><b><span>Method </span>6</b><small class="no-hi">Not applicable to high-risk goods</small></td><td><span class="m">Sample testing</span><i class="n"></i></td><td><span class="m">Production process</span><i class="n"></i></td><td><span class="m">Management system</span><i class="y"></i></td><td><span class="m">Surveillance</span><i class="y"></i>Management system assessment, at least once every 12 months</td><td><span class="m">Validity</span>Up to 5 years</td></tr>
<tr class="g3"><td><b><span>Method </span>7</b></td><td><span class="m">Sample testing</span><i class="y"></i>Random samples representative of the batch</td><td><span class="m">Production process</span><i class="n"></i></td><td><span class="m">Management system</span><i class="n"></i></td><td><span class="m">Surveillance</span><i class="n"></i>No surveillance</td><td><span class="m">Validity</span>Only for the specific batch</td></tr>
<tr class="g3"><td><b><span>Method </span>8</b></td><td><span class="m">Sample testing</span><i class="y"></i>Testing or inspection of every product</td><td><span class="m">Production process</span><i class="n"></i></td><td><span class="m">Management system</span><i class="n"></i></td><td><span class="m">Surveillance</span><i class="n"></i>No surveillance</td><td><span class="m">Validity</span>Only for each individual product</td></tr>
</tbody>
</table>
<div class="vn-freq">
<b>Surveillance Frequency (Methods 2–5)</b>
<div><span class="hi">High risk</span>At least once every 12 months</div>
<div><span class="mid">Medium risk</span>First surveillance within 12 months, then at least once every 24 months</div>
<div><span class="lo">Low risk</span>As agreed between the certification body and the business</div>
</div>
<p class="vn-src">Legal basis: Articles 5 and 6 and Annex II of Circular 14/2026/TT-BKHCN.</p>
</div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'en' AND CHAR_LENGTH(CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END) = 13192;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w vn-cr-hero">
<div>
<div class="cl-k">CR Conformity Mark</div>
<h2 class="cl-h">What Is the CR Mark?</h2>
<p class="cl-intro">The CR conformity mark indicates that a product or good has been assessed as conforming to the applicable Vietnamese National Technical Regulation (QCVN). For products included in mandatory regulatory lists, affixing the CR mark is a mandatory step that must be completed before placing the product on the market.</p>
<p class="vn-sub"><b>Note:</b> The CR mark is not a standalone “certification”; it indicates that the product has completed the conformity assessment steps required by the applicable regulations. To affix the CR mark correctly, businesses need to identify:</p>
<div class="vn-chips"><span>The QCVN applicable to the product</span><span>The conformity assessment method (certification or self-assessment)</span><span>The declaration of conformity procedure</span><span>The relevant sector-specific regulatory requirements</span></div>
</div>
<span class="cl-cr-big vn-cr-logo"></span>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Scope</div>
<h3 class="vn-h3">When Should Businesses Consider CR Requirements?</h3>
<div class="vn-when">
<div><span class="cl-ico cl-ico-doc"></span>The product falls within the scope of a QCVN or a local technical regulation currently in force.</div>
<div><span class="cl-ico cl-ico-shield"></span>The product is subject to certification of conformity with technical regulations, declaration of conformity with technical regulations, or quality inspection under sector-specific regulations.</div>
<div><span class="cl-ico cl-ico-chart"></span>The product is classified as medium or high risk and is subject to the corresponding regulatory measures.</div>
<div><span class="cl-ico cl-ico-ship"></span>The business manufactures products domestically or imports them for distribution on the Vietnamese market.</div>
</div>
<p class="vn-link"><a href="/en/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self" rel="noopener noreferrer">Read the Article: Medium-Risk and High-Risk Goods From 01/07/2026 ›</a></p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Shape and Display</div>
<h3 class="vn-h3">How Should the CR Mark Be Displayed?</h3>
<div class="vn-shape">
<figure><img src="/uploads/mu2bp70s-9b918d187b52.png" alt="Basic shape and dimensions of the conformity mark" /><figcaption>Basic shape and dimensions under Annex I of Circular 14/2026/TT-BKHCN: H = 1.5a; h = 0.5H; C = 7.5H</figcaption></figure>
<ol class="vn-rules">
<li><b>Correct shape and proportions</b>May be enlarged or reduced, provided the basic proportions are maintained and the mark remains identifiable to the naked eye.</li>
<li><b>Correct placement</b>Directly on the product, packaging, product label or in the technical documentation.</li>
<li><b>Visible and durable</b>In a visible, legible location; not easily erased and impossible to peel off and reattach.</li>
<li><b>Single colour</b>Designed and displayed in one uniform colour, easy to identify.</li>
<li><b>Multiple QCVNs</b>A product subject to several technical regulations may bear the mark only once it conforms to all of them.</li>
<li><b>Electronic labels</b>The mark is displayed within the electronic label; the placement and durability requirements above then do not apply.</li>
</ol>
</div>
<p class="vn-src">Legal basis: Article 4(2) and Annex I of Circular 14/2026/TT-BKHCN.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Roadmap</div>
<h3 class="vn-h3">General Compliance Roadmap</h3>
<p class="vn-sub">The CR mark is step 7 of the technical regulation conformity certification roadmap. <a href="/en/certification/vietnam/vietnam-lotrinh" target="_self" rel="noopener noreferrer">See each step in detail ›</a></p>
<ol class="vn-road vn-road-sm">
<li><b>Identify the product</b></li>
<li><b>Check against QCVN and regulations</b></li>
<li><b>Determine risk level and method</b></li>
<li><b>Testing and assessment</b></li>
<li><b>Conformity certification or self-assessment</b></li>
<li><b>Register the declaration of conformity</b></li>
<li class="cr"><b>Affix the CR mark and label</b></li>
<li><b>Maintain conformity</b></li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="vn-cta"><p><b>Not Sure Whether Your Product Needs the CR Mark?</b> Identifying the correct QCVN, assessment method and declaration procedure for each product is not always straightforward. CERINS helps businesses review the applicable requirements and prepare the certification and declaration of conformity files in accordance with the rules, helping products reach the market on schedule. Contact CERINS for support specific to your product.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-cr' AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">Technical Regulation Conformity Certification</div>
<h2 class="cl-h">Technical Regulation Conformity Certification Roadmap: From Identifying the QCVN to Using the CR Mark</h2>
<p class="cl-intro">The roadmap below outlines the steps businesses commonly follow, from identifying the scope of the applicable QCVN to using the CR mark and maintaining conformity after certification. Declaration of conformity with technical regulations is mandatory for products within the scope of a technical regulation.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Step 1</div>
<h3 class="vn-h3">When Does a Business Need Standard or Technical Regulation Conformity Certification?</h3>
<p class="vn-sub">Answer each question in turn. If “No”, follow the branch on the right.</p>
<ol class="vn-gate">
<li><span class="q">Is there a QCVN, local technical regulation or sector-specific document applicable to the product?</span><span class="go">Yes</span><span class="x"><em>No</em>Is there a standard, or a certification requirement from law, a contract or a customer? → <a href="/en/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self" rel="noopener noreferrer">Standard conformity</a>; if not: certification is not mandatory, standards may be applied voluntarily</span></li>
<li><span class="q">Does the product fall exactly within the scope of the regulation?</span><span class="go">Yes</span><span class="x"><em>No</em>Treat it as a case with no applicable QCVN (the “No” branch of question 1)</span></li>
<li><span class="q">Is the product exempt from declaration of conformity with technical regulations?</span><span class="go">No</span><span class="x"><em>Yes</em>Other management measures: meet the corresponding sector-specific quality requirements</span></li>
<li><span class="q">Does the regulation require third-party certification?</span><span class="go">Yes</span><span class="x"><em>No</em>Self-assess or use recognised results, then register the declaration of conformity</span></li>
<li class="end"><span class="q">Testing and conformity certification under the method specified in the QCVN → register the declaration of conformity → affix the CR mark, label and place on the market</span></li>
</ol>
<p class="vn-warn">Do not draw conclusions from the HS code alone. The description, construction, functions, intended use, QCVN scope and sector-specific regulations must all be considered together.</p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Step 2</div>
<h3 class="vn-h3">Compliance Roadmap</h3>
<ol class="vn-road">
<li><b>Identify the product</b>Product name, model, construction, technical specifications, function and intended users</li>
<li><b>Check against QCVN and regulations</b>QCVN, product lists, HS codes and relevant sector-specific regulations</li>
<li><b>Determine risk level and method</b>The conformity assessment mechanism under the QCVN or sector-specific document</li>
<li><b>Testing and assessment</b>Testing, plus production process or management system assessment where the method requires it</li>
<li><b>Conformity certification or self-assessment</b>Under the mechanism permitted by the QCVN or sector-specific document</li>
<li><b>Register the declaration of conformity</b>On the National Database on Standards, Metrology and Quality</li>
<li class="cr"><b>Affix the CR mark and label</b>Only after all conditions have been fully met</li>
<li><b>Maintain conformity</b>Quality control, surveillance, record keeping and handling of changes during the validity period</li>
</ol>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Basis for Declaration</div>
<h3 class="vn-h3">What Results Can a Declaration of Conformity Be Based On?</h3>
<div class="vn-basis">
<div><b>a</b>Conformity certification by a designated certification body</div>
<div><b>b</b>Conformity certification by an accredited certification body</div>
<div><b>c</b>Self-assessment by the business, based on test results from an accredited or designated testing laboratory</div>
<div><b>d</b>Conformity assessment results of recognised international, regional or foreign bodies</div>
</div>
<p class="vn-src">The applicable basis depends on the product''s risk level (Article 11(2) of Circular 14/2026/TT-BKHCN).</p>
</div></div>

<div class="cl-sec"><div class="cl-w vn-two">
<div>
<div class="cl-k">Documents</div>
<h3 class="vn-h3">Documents Commonly Required</h3>
<ul class="vn-check">
<li>Legal registration information for the business and manufacturer.</li>
<li>Catalogues, product standards, drawings or technical descriptions.</li>
<li>Model/type information and the product scope.</li>
<li>Product labels and the information intended to appear on the goods.</li>
<li>Production process or management system documentation (where required by the assessment method).</li>
<li>Test samples and relevant test results/certificates (if available).</li>
</ul>
</div>
<div>
<div class="cl-k">Notes</div>
<h3 class="vn-h3">Three Important Points</h3>
<ol class="vn-note">
<li><b>Do not rely solely on the HS code.</b>Carefully review the scope and exclusions of the relevant QCVN.</li>
<li><b>Test results alone may not be sufficient.</b>Some assessment methods also require assessment of the production process or management system.</li>
<li><b>Do not affix the CR mark before meeting the requirements.</b>Use it only after completing certification/declaration and the related requirements.</li>
</ol>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>Not sure whether your dossier is complete or the assessment method is correct? CERINS helps review the scope of the QCVN, prepare documentation and support your business through each stage of the certification roadmap. Contact CERINS for support.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh' AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">Standard Conformity Certification</div>
<h2 class="cl-h">Standard Conformity Certification and Declaration Roadmap</h2>
<p class="cl-intro">Conformity with standards helps businesses demonstrate that their products meet the selected standards. Declaration of conformity with standards is, in principle, voluntary.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Stage 1</div>
<h3 class="vn-h3">Standard Conformity Certification</h3>
<ol class="vn-loop">
<li><b>Identify the product and applicable standard</b>Scope • Type/category • Standard</li>
<li><b>Select the certification method</b>Characteristics • Production • Risk level</li>
<li><b>Apply for certification</b>Legal and technical documents</li>
<li><b>Sampling, testing and assessment</b>Samples • Testing • Process • Management system</li>
<li><b>Review and issue the certificate</b>Standard requirements met • Nonconformities resolved</li>
<li><b>Surveillance and maintenance of certification</b>Maintain conformity throughout the validity period</li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Stage 2</div>
<h3 class="vn-h3">Declaration of Conformity With Standards</h3>
<div class="vn-decl">
<div class="src"><span><b>A</b>Standard conformity certificate</span><span><b>B</b>Self-assessment results</span></div>
<ol>
<li><b><span>Step 1 · </span>Prepare the declaration notice</b>Clearly state the applied standard and the information on the product being declared</li>
<li><b><span>Step 2 · </span>Notify on the National Database</b>Receive a confirmation code; submit in person or by post if the system is not yet available</li>
</ol>
<div class="end">Keep records<br />Maintain control<br />Re-declare when changes occur</div>
</div>
<div class="vn-mark-note">
<b>Note on Use of the Mark</b>
<p>If the declaration of conformity with standards is based on self-assessment results, the business <strong>may not</strong> use the certification body''s standard conformity mark.</p>
<p>No standard conformity certification mark is issued under Method 1 (Article 6(10) of Circular 14/2026/TT-BKHCN).</p>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>Not sure whether to obtain certification or conduct self-assessment for a declaration of conformity with standards? CERINS provides information on the declaration mechanisms set out in the regulations and helps businesses complete their declaration dossiers in accordance with the regulations. Contact CERINS for assistance.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh-hopchuan' AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS의 강점</div><h2>베트남 기술규정 적합성 및 표준 적합성 인증.<b>CERINS가 원스톱으로 지원합니다.</b></h2></div>
<ul>
<li>호치민시 CERINS 사무소에서 베트남 고객을 직접 지원합니다.</li>
<li>새로운 법적 체계에 대한 최신 정보: 최신 법령을 지속적으로 반영하고 내부 전자 조회 시스템을 업데이트하여 고객 요청에 신속하게 대응합니다.</li>
<li>다국가 시장 경험, 다국어 지원 — CE, CCC, EAC 등에 익숙한 수출 기업은 베트남에 제품을 들여올 때 하나의 일관된 창구를 이용할 수 있습니다.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS 서비스</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>기술규정 적합성 인증</b><p>국내 생산품 및 수입품의 QCVN 적합성 인증 및 선언 서류 준비 지원, 올바른 평가 방식 적용.</p><a class="cl-more" href="/certification/vietnam/vietnam-lotrinh" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>표준 적합성 인증</b><p>기업이 필요하거나 법령에서 인용하는 경우 TCVN/사내표준 적합성 인증 및 선언 서류 준비 지원.</p><a class="cl-more" href="/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CR 적합성 마크</b><p>시행규칙 14/2026/TT-BKHCN 부록 I에 따른 CR 마크 사용 조건·절차, 형태 및 표시 위치 안내.</p><a class="cl-more" href="/certification/vietnam/vietnam-cr" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>전문 관리 부처 관련 절차</b><p>전문 관리 기관에 제출할 서류 준비 및 진행 상황 추적 지원.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>수입 허가 지원</b><p>전문 검사 및 수입 허가 서류 준비 지원.</p></div>
<div><span class="cl-ico cl-ico-train"></span><b>컴플라이언스 교육</b><p>새로운 법적 체계에 따른 인증, 적합성 선언 및 라벨링 요건에 대한 기업 교육.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>인증 <b>절차</b></h2>
<ol class="cl-tags">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>요구사항 파악</b><p>제품 검토, 적용 QCVN·전문 관리 부처·목록상 위험도 확인.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">02</span><b>서류 준비 및 시험</b><p>인정받은 인증기관과 협력하여 제품 인증 절차 수행.</p></li>
<li><span class="cl-ico cl-ico-gov"></span><span class="n">03</span><b>선언</b><p>온라인 포털에서 표준/기술규정 적합성 선언 지원</p></li>
<li><span class="cl-ico cl-ico-ship"></span><span class="n">04</span><b>통관 및 유지관리</b><p>전문 검사 및 통관 절차 지원, CR 마크 부착 및 라벨링 안내; 인증 후 사후관리 및 서류 갱신.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">규정</div>
<p class="cl-lead">2026년 1월 1일부터 제품·상품 품질 관리는 새로운 법적 체계에 따라 운영됩니다. 이는 2007년 제품·상품품질법 제정 이후 가장 큰 변화입니다.</p>
<h3>위험도 기반 관리</h3>
<div class="cl-risk">
<div class="lo"><b>저위험</b><em>적용 표준 자기선언</em>기업이 적용 표준(TCVN/TCCS)을 자율적으로 선언하고 책임을 지며, 국가는 주로 사후 검사와 시장 감시를 통해 관리합니다.</div>
<div class="mid"><b>중위험</b><em>자기선언 + 자체평가 또는 인증</em>적용 표준을 자기선언해야 하며, 동시에 자체평가(요건 충족 시)를 하거나 인정받은 인증기관으로부터 QCVN 적합성 인증을 받은 후 유통 전에 적합성을 선언해야 합니다.</div>
<div class="hi"><b>고위험</b><em>지정 제3자 인증 의무</em>적용 표준 자기선언 + 지정 인증기관의 QCVN 적합성 인증 의무. 수입품은 시행령 37/2026 제83조에 따라 수입 시 국가 품질검사를 추가로 받습니다.</div>
</div><p><a class="cl-more" href="/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self">관련 글 보기: 2026년 7월 1일부터 중위험·고위험 상품 ›</a></p>
<h3>추가 참고 자료</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>법적 체계</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>표준 적합성과 기술규정 적합성의 구분</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>제품은 어느 부처가 관리하는가?</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>법령</th><th>시기</th><th>주요 내용</th></tr></thead><tbody>
<tr><td>법률 제78/2025/QH15호<br>제품·상품품질법 개정</td><td>국회 통과 2025.06.18, 시행 2026.01.01</td><td>위험도 기반 관리로 전환; 2007년 법의 다수 규정 폐지; 기업 책임 강화: 피드백 접수 체계, 손해배상, 품질 데이터 갱신, 이력추적 협조.</td></tr>
<tr><td>시행령 제22/2026/ND-CP호</td><td>2026.01.16</td><td>표준 및 기술규정법 시행 지침: QCVN/QCĐP, TCVN의 제정·공포·수용·적용 절차; 적합성 표시의 신고 및 사용; 새로운 위험관리 체계에 따른 인증 및 표준·기술규정 적합성 선언 활동.</td></tr>
<tr><td>시행령 제37/2026/ND-CP호</td><td>2026.01.23</td><td>법률 시행 지침: 위험도 분류, 상품 라벨링, 전문 검사; 수입품 적합성 인증 절차를 위험도에 따라 2가지 경로로 구분.</td></tr>
<tr><td>시행규칙 제14/2026/TT-BKHCN호</td><td>2026.04.09</td><td>표준 적합성 및 기술규정 적합성 인증에 관한 완전히 새로운 체계: 08가지 적합성평가 방식; CR 마크의 형태; 국가 표준·계량·품질 데이터베이스에 선언 등록.</td></tr>
<tr><td>각 부처 시행규칙<br>중위험·고위험 제품 및 상품 목록 규정</td><td>2026년</td><td>각 전문 관리 부처(과학기술부, 산업무역부, 보건부, 건설부 등)는 소관 범위의 중위험·고위험 제품 및 상품 목록과 해당 품질관리 요건을 공포합니다. 이는 기업이 제품별 법적 의무를 판단하는 직접적인 근거입니다.</td></tr>
</tbody></table></div>
<div class="post-content">
<p>기업의 실수 대부분은 이 두 개념을 혼동하는 데서 비롯되며, 이로 인해 잘못된 QCVN이나 관리 부처를 선택하거나 절차를 누락하게 됩니다.</p>
<table class="tbl"><thead><tr><th>표준 적합성 (TCVN / 사내표준)</th><th>기술규정 적합성 (QCVN / QCĐP)</th></tr></thead><tbody><tr>
<td><ul><li>제품이 표준(TCVN 또는 사내표준 TCCS)에 적합함을 입증</li><li>원칙적으로 자율이며, 전문 법령에서 의무로 인용하는 경우는 예외</li><li>국내 생산자는 시장 신뢰 확보나 거래처 요청 시 표준 적합성 선언을 하는 경우가 많음</li><li>결과물: 표준 적합성 선언서(제3자 기관을 거친 경우 표준 적합성 인증서 포함)</li></ul></td>
<td><ul><li>제품이 기술규정(국가 QCVN 또는 지방 QCĐP)에 적합함을 입증</li><li>기술규정은 적용 범위에 속하는 제품군에 항상 의무적임</li><li>많은 수입품은 통관 전에 적합성을 선언해야 하며, 수입품 국가 품질검사도 받아야 함</li><li>적합성을 선언한 제품은 유통 전에 CR 마크를 부착</li></ul></td>
</tr></tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>전문 관리 부처</th><th>대표 제품군</th></tr></thead><tbody>
<tr><td>과학기술부 (MOST)</td><td>기계·장비, 건축자재, 헬멧, 전선 및 케이블, 온도계, 가정용품, 통신장비…</td></tr>
<tr><td>산업무역부 (MOIT)</td><td>석유·연료, LPG 및 가스기기, 도료, 화학물질, 건설용 강재, 섬유·의류, 태양광 발전…</td></tr>
<tr><td>보건부 (MOH)</td><td>의료기기, 화장품, 음료, 건강보조제품…</td></tr>
<tr><td>건설부 (MOC)</td><td>건축자재, 건설공사용 제품(QCVN 16:2023/BXD 등); 운송수단, 부품…</td></tr>
<tr><td>농업환경부 (MAE)</td><td>비료, 식물보호제; 광물·광산 채굴 장비…</td></tr>
<tr><td>공안부 (MPS)</td><td>소방·화재진압 및 구조 장비; 불꽃놀이 제품…</td></tr>
</tbody></table>
<p>하나의 제품이 여러 부처의 관리를 동시에 받을 수 있습니다(예: 가정용 전기기기 — 과학기술부의 전기안전 QCVN + 산업무역부의 에너지/화학물질 요건). 올바른 QCVN과 관리 부처를 파악하는 것이 가장 중요한 단계이며, 이 부분의 오류로 인해 대부분의 서류가 반려되거나 통관이 지연됩니다.</p>
</div>
</div>
</div>
</div></div>
<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">평가 방식</div>
<h3 class="vn-h3">8가지 적합성평가 방식</h3>
<div class="vn-pt-wrap">
<p class="vn-pt-lead">제품별 적용 방식은 해당 QCVN 또는 전문 법령에서 규정하며, 인증서에 명시되어야 합니다.</p>
<div class="vn-pt-legend"><span class="g1">제품 형식·종류별</span><span class="g2">경영시스템 기준</span><span class="g3">로트 또는 개별 제품별</span></div>
<table class="vn-pt">
<thead><tr><th>방식</th><th>샘플 시험</th><th>생산 공정 평가</th><th>경영시스템 평가</th><th>인증 후 감시</th><th>인증 효력</th></tr></thead>
<tbody>
<tr class="g1"><td><b><span>방식</span>1</b><small class="no-hi">고위험 상품에는 적용 불가</small></td><td><span class="m">샘플 시험</span><i class="y"></i>형식·종류 대표 샘플</td><td><span class="m">생산 공정</span><i class="n"></i></td><td><span class="m">경영시스템</span><i class="n"></i></td><td><span class="m">감시</span><i class="n"></i>감시 없음</td><td><span class="m">효력</span>샘플을 채취해 시험한 형식·종류</td></tr>
<tr class="g1"><td><b><span>방식</span>2</b></td><td><span class="m">샘플 시험</span><i class="y"></i>형식·종류 대표 샘플</td><td><span class="m">생산 공정</span><i class="n"></i></td><td><span class="m">경영시스템</span><i class="n"></i></td><td><span class="m">감시</span><i class="y"></i><em>시장에서</em> 채취한 샘플 시험</td><td><span class="m">효력</span>최대 5년</td></tr>
<tr class="g1"><td><b><span>방식</span>3</b></td><td><span class="m">샘플 시험</span><i class="y"></i>형식·종류 대표 샘플</td><td><span class="m">생산 공정</span><i class="y"></i></td><td><span class="m">경영시스템</span><i class="n"></i></td><td><span class="m">감시</span><i class="y"></i><em>생산 현장에서</em> 채취한 샘플 시험 + 생산 공정 평가</td><td><span class="m">효력</span>최대 5년</td></tr>
<tr class="g1"><td><b><span>방식</span>4</b></td><td><span class="m">샘플 시험</span><i class="y"></i>형식·종류 대표 샘플</td><td><span class="m">생산 공정</span><i class="y"></i></td><td><span class="m">경영시스템</span><i class="n"></i></td><td><span class="m">감시</span><i class="y"></i><em>생산 현장, 시장 또는 양쪽 모두에서</em> 채취한 샘플 시험 + 생산 공정 평가</td><td><span class="m">효력</span>최대 5년</td></tr>
<tr class="g1"><td><b><span>방식</span>5</b></td><td><span class="m">샘플 시험</span><i class="y"></i>형식·종류 대표 샘플</td><td colspan="2" class="or"><span class="m">평가</span><i class="y"></i>생산 공정 <u>또는</u> 경영시스템</td><td class="gs"><span class="m">감시</span><i class="y"></i><em>생산 현장, 시장 또는 양쪽 모두에서</em> 채취한 샘플 시험 + 최초와 동일한 평가</td><td><span class="m">효력</span>최대 5년</td></tr>
<tr class="g2"><td><b><span>방식</span>6</b><small class="no-hi">고위험 상품에는 적용 불가</small></td><td><span class="m">샘플 시험</span><i class="n"></i></td><td><span class="m">생산 공정</span><i class="n"></i></td><td><span class="m">경영시스템</span><i class="y"></i></td><td><span class="m">감시</span><i class="y"></i>경영시스템 평가, 12개월 이내마다 1회</td><td><span class="m">효력</span>최대 5년</td></tr>
<tr class="g3"><td><b><span>방식</span>7</b></td><td><span class="m">샘플 시험</span><i class="y"></i>로트를 대표하는 무작위 샘플</td><td><span class="m">생산 공정</span><i class="n"></i></td><td><span class="m">경영시스템</span><i class="n"></i></td><td><span class="m">감시</span><i class="n"></i>감시 없음</td><td><span class="m">효력</span>해당 로트에만 적용</td></tr>
<tr class="g3"><td><b><span>방식</span>8</b></td><td><span class="m">샘플 시험</span><i class="y"></i>제품 전수 시험 또는 검사</td><td><span class="m">생산 공정</span><i class="n"></i></td><td><span class="m">경영시스템</span><i class="n"></i></td><td><span class="m">감시</span><i class="n"></i>감시 없음</td><td><span class="m">효력</span>개별 단일 제품에만 적용</td></tr>
</tbody>
</table>
<div class="vn-freq">
<b>감시 주기 (방식 2–5)</b>
<div><span class="hi">고위험</span>12개월 이내마다 1회</div>
<div><span class="mid">중위험</span>최초 12개월 이내, 이후 24개월 이내마다 1회</div>
<div><span class="lo">저위험</span>인증기관과 기업 간 합의에 따름</div>
</div>
<p class="vn-src">근거: 시행규칙 14/2026/TT-BKHCN 제5조, 제6조 및 부록 II.</p>
</div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'ko' AND CHAR_LENGTH(CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END) = 7738;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w vn-cr-hero">
<div>
<div class="cl-k">CR 적합성 마크</div>
<h2 class="cl-h">CR 마크란?</h2>
<p class="cl-intro">CR 적합성 마크는 제품·상품이 적용 기술규정(QCVN)에 대한 적합성 평가를 받았음을 나타내는 표시입니다. 의무 관리 품목에 해당하는 제품의 경우, CR 마크 부착은 시장 출시 전에 반드시 완료해야 하는 단계입니다.</p>
<p class="vn-sub"><b>참고:</b> CR 마크는 독립적인 “인증서”가 아니라, 제품이 규정에 따른 적합성 평가 절차를 모두 완료했음을 나타내는 표시입니다. CR 마크를 올바르게 부착하려면 기업은 다음을 확인해야 합니다.</p>
<div class="vn-chips"><span>제품에 적용되는 QCVN</span><span>적합성 평가 방식(인증 또는 자체 평가)</span><span>적합성 공표 절차</span><span>관련 분야별 관리 요건</span></div>
</div>
<span class="cl-cr-big vn-cr-logo"></span>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">적용 범위</div>
<h3 class="vn-h3">기업은 언제 CR에 주의해야 하나요?</h3>
<div class="vn-when">
<div><span class="cl-ico cl-ico-doc"></span>제품이 현행 QCVN 또는 지방 기술규정의 적용 범위에 속하는 경우.</div>
<div><span class="cl-ico cl-ico-shield"></span>분야별 규정에 따라 적합성 인증, 적합성 공표 또는 품질 검사가 요구되는 경우.</div>
<div><span class="cl-ico cl-ico-chart"></span>제품이 중·고위험군에 속하여 그에 상응하는 관리 조치를 받는 경우.</div>
<div><span class="cl-ico cl-ico-ship"></span>기업이 베트남 시장 유통을 위해 국내 생산하거나 수입하는 경우.</div>
</div>
<p class="vn-link"><a href="/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self" rel="noopener noreferrer">관련 글 보기: 2026년 7월 1일부터 중위험·고위험 상품 ›</a></p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">형태 및 표시 방법</div>
<h3 class="vn-h3">CR 마크는 어떻게 표시하나요?</h3>
<div class="vn-shape">
<figure><img src="/uploads/mu2bp70s-9b918d187b52.png" alt="적합성 마크의 기본 형태 및 치수" /><figcaption>시행규칙 14/2026/TT-BKHCN 부록 I에 따른 기본 형태 및 치수: H = 1.5a; h = 0.5H; C = 7.5H</figcaption></figure>
<ol class="vn-rules">
<li><b>형태·비율 준수</b>확대·축소할 수 있으나 기본 치수 비율을 유지하고 육안으로 식별 가능해야 합니다.</li>
<li><b>올바른 위치</b>제품, 포장, 상품 라벨 또는 기술 문서에 직접 표시합니다.</li>
<li><b>가시성·내구성</b>잘 보이고 읽기 쉬운 위치에 표시하며, 쉽게 지워지지 않고 떼어 내 다시 붙일 수 없어야 합니다.</li>
<li><b>단일 색상</b>쉽게 식별할 수 있도록 하나의 색상으로 디자인하고 표시합니다.</li>
<li><b>복수 QCVN</b>여러 기술규정의 적용을 받는 제품은 해당 기술규정 모두에 적합한 경우에만 마크를 사용할 수 있습니다.</li>
<li><b>전자 라벨</b>전자 라벨에 마크를 표시할 수 있으며, 이 경우 위의 위치 및 내구성 요건은 필수가 아닙니다.</li>
</ol>
</div>
<p class="vn-src">근거: 시행규칙 14/2026/TT-BKHCN 제4조 제2항 및 부록 I.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">로드맵</div>
<h3 class="vn-h3">전체 준수 로드맵</h3>
<p class="vn-sub">CR 마크는 적합성 인증 로드맵의 7단계입니다. <a href="/certification/vietnam/vietnam-lotrinh" target="_self" rel="noopener noreferrer">단계별 자세히 보기 ›</a></p>
<ol class="vn-road vn-road-sm">
<li><b>제품 식별</b></li>
<li><b>QCVN 및 관리 법령 대조</b></li>
<li><b>위험 수준 및 방식 확인</b></li>
<li><b>시험, 평가</b></li>
<li><b>적합성 인증 또는 자체 평가</b></li>
<li><b>적합성 공표 등록</b></li>
<li class="cr"><b>CR 마크 부착 및 라벨 표시</b></li>
<li><b>적합성 유지</b></li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="vn-cta"><p><b>귀사 제품에 CR이 필요한지 확실하지 않으신가요?</b> 제품별로 적합한 QCVN, 평가 방식 및 공표 절차를 정확히 판단하는 것은 쉽지 않습니다. CERINS는 적용 요건 검토와 규정에 맞는 인증 및 적합성 공표 서류 준비를 지원하여 제품이 일정에 맞게 유통될 수 있도록 돕습니다. 제품별 상세 지원은 CERINS에 문의해 주십시오.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-cr' AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">기술규정 적합성 인증</div>
<h2 class="cl-h">적합성 인증 로드맵: QCVN 확인부터 CR 마크 사용까지</h2>
<p class="cl-intro">아래 로드맵은 적용 QCVN 범위 확인부터 CR 마크 사용 및 인증 후 적합성 유지까지 일반적인 단계를 기업이 쉽게 파악할 수 있도록 돕습니다. 적합성 공표는 기술규정의 적용 범위에 속하는 제품에 대해 의무 사항입니다.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">1단계</div>
<h3 class="vn-h3">기업은 언제 표준 적합성 또는 기술규정 적합성 인증이 필요한가요?</h3>
<p class="vn-sub">각 질문에 차례로 답하십시오. “아니요”이면 오른쪽 경로를 따릅니다.</p>
<ol class="vn-gate">
<li><span class="q">제품에 적용되는 QCVN, 지방 기술규정 또는 분야별 법령이 있습니까?</span><span class="go">예</span><span class="x"><em>아니요</em>법령, 계약 또는 고객이 요구하는 표준이나 인증이 있습니까? → <a href="/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self" rel="noopener noreferrer">표준 적합성</a>; 없으면 인증 의무는 없으며 표준을 자율적으로 적용할 수 있음</span></li>
<li><span class="q">제품이 해당 기술규정의 적용 범위에 정확히 속합니까?</span><span class="go">예</span><span class="x"><em>아니요</em>적용 QCVN이 없는 경우와 같이 검토(1번 질문의 “아니요” 경로)</span></li>
<li><span class="q">제품이 적합성 공표 면제 대상에 해당합니까?</span><span class="go">아니요</span><span class="x"><em>예</em>다른 관리 조치: 해당 분야별 품질 요건을 이행</span></li>
<li><span class="q">규정상 제3자 인증이 요구됩니까?</span><span class="go">예</span><span class="x"><em>아니요</em>자체 평가 또는 인정된 결과를 활용한 후 적합성 공표 등록</span></li>
<li class="end"><span class="q">QCVN이 규정한 방식에 따라 시험 및 적합성 인증 → 적합성 공표 등록 → CR 마크 부착, 라벨 표시, 시장 출시</span></li>
</ol>
<p class="vn-warn">HS 코드만으로 결론을 내리지 마십시오. 제품 설명, 구조, 기능, 사용 목적, QCVN 적용 범위 및 분야별 관리 법령을 함께 검토해야 합니다.</p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">2단계</div>
<h3 class="vn-h3">준수 로드맵</h3>
<ol class="vn-road">
<li><b>제품 식별</b>품명, 모델, 구조, 기술 사양, 용도 및 사용 대상</li>
<li><b>QCVN 및 관리 법령 대조</b>QCVN, 제품 목록, HS 코드 및 관련 분야별 규정</li>
<li><b>위험 수준 및 방식 확인</b>QCVN 또는 분야별 법령에 따른 적합성평가 체계</li>
<li><b>시험, 평가</b>방식에서 요구하는 경우 시험, 생산 공정 또는 경영시스템 평가</li>
<li><b>적합성 인증 또는 자체 평가</b>QCVN 또는 분야별 법령이 허용하는 체계에 따름</li>
<li><b>적합성 공표 등록</b>국가 표준·계량·품질 데이터베이스에 등록</li>
<li class="cr"><b>CR 마크 부착 및 라벨 표시</b>모든 요건을 충족한 후에만 실시</li>
<li><b>적합성 유지</b>유효기간 동안 품질 관리, 감시, 서류 보관 및 변경 사항 처리</li>
</ol>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">공표 근거</div>
<h3 class="vn-h3">적합성 공표는 어떤 결과를 근거로 하나요?</h3>
<div class="vn-basis">
<div><b>a</b>지정 인증기관의 적합성 인증</div>
<div><b>b</b>인정받은 인증기관의 적합성 인증</div>
<div><b>c</b>인정 또는 지정 시험기관의 시험 결과를 바탕으로 한 기업의 자체 평가</div>
<div><b>d</b>인정된 국제·지역·외국 기관의 적합성평가 결과</div>
</div>
<p class="vn-src">제품의 위험 수준에 따라 적용 근거가 달라집니다(시행규칙 14/2026/TT-BKHCN 제11조 제2항).</p>
</div></div>

<div class="cl-sec"><div class="cl-w vn-two">
<div>
<div class="cl-k">서류</div>
<h3 class="vn-h3">일반적으로 준비해야 하는 서류</h3>
<ul class="vn-check">
<li>기업 및 제조사의 법적 정보.</li>
<li>카탈로그, 제품 표준, 도면 또는 기술 설명서.</li>
<li>모델/형식 정보 및 제품 범위.</li>
<li>제품 라벨 및 상품에 표시할 예정인 정보.</li>
<li>생산 공정 또는 경영시스템 관련 문서(평가 방식에서 요구하는 경우).</li>
<li>시험용 샘플 및 관련 시험/인증 결과(있는 경우).</li>
</ul>
</div>
<div>
<div class="cl-k">유의사항</div>
<h3 class="vn-h3">세 가지 중요 유의사항</h3>
<ol class="vn-note">
<li><b>HS 코드에만 의존하지 마십시오.</b>해당 QCVN의 적용 범위와 제외 대상을 꼼꼼히 확인해야 합니다.</li>
<li><b>시험 결과만으로는 충분하지 않을 수 있습니다.</b>일부 평가 방식은 생산 공정 또는 경영시스템 평가도 요구합니다.</li>
<li><b>요건을 충족하기 전에 CR 마크를 부착하지 마십시오.</b>인증/공표 및 관련 요건을 완료한 후에만 사용하십시오.</li>
</ol>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>서류가 충분한지, 평가 방식이 올바른지 확실하지 않으신가요? CERINS는 QCVN 범위 검토와 서류 준비를 지원하고 인증 로드맵의 모든 단계를 함께합니다. 지원이 필요하시면 CERINS에 문의해 주십시오.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh' AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">표준 적합성 인증</div>
<h2 class="cl-h">표준 적합성 인증 및 공표 로드맵</h2>
<p class="cl-intro">표준 적합성은 기업이 선택한 표준에 제품이 부합함을 입증하는 데 도움이 됩니다. 표준 적합성 공표는 원칙적으로 자율 사항입니다.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">1단계</div>
<h3 class="vn-h3">표준 적합성 인증</h3>
<ol class="vn-loop">
<li><b>제품 및 적용 표준 확인</b>범위 • 형식/종류 • 표준</li>
<li><b>인증 방식 선택</b>특성 • 생산 • 위험 수준</li>
<li><b>인증 신청</b>법적 서류 및 기술 문서</li>
<li><b>샘플 채취, 시험 및 평가</b>샘플 • 시험 • 공정 • 경영시스템</li>
<li><b>검토 및 인증서 발급</b>표준 충족 • 부적합 사항 처리</li>
<li><b>감시 및 인증 유지</b>유효기간 동안 적합성 유지</li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">2단계</div>
<h3 class="vn-h3">표준 적합성 공표</h3>
<div class="vn-decl">
<div class="src"><span><b>A</b>표준 적합성 인증서</span><span><b>B</b>자체 평가 결과</span></div>
<ol>
<li><b><span>1단계 · </span>표준 적합성 공표서 작성</b>적용 표준과 공표할 제품 정보를 명확히 기재</li>
<li><b><span>2단계 · </span>국가 데이터베이스에 통보</b>확인 번호 수령; 시스템이 지원되지 않는 경우 직접 또는 우편으로 제출</li>
</ol>
<div class="end">서류 보관<br />관리 유지<br />변경 시 재공표</div>
</div>
<div class="vn-mark-note">
<b>마크 사용 관련 유의사항</b>
<p>자체 평가 결과를 근거로 표준 적합성을 공표하는 경우, 기업은 인증기관의 표준 적합성 마크를 <strong>사용할 수 없습니다</strong>.</p>
<p>방식 1에 대해서는 표준 적합성 인증 마크를 발급하지 않습니다(시행규칙 14/2026/TT-BKHCN 제6조 제10항).</p>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>표준 적합성 공표를 위해 인증을 받아야 할지 자체 평가를 해야 할지 고민되시나요? CERINS가 규정상 공표 방식에 관한 정보를 제공하고 규정에 맞는 공표 서류 완료를 지원합니다. 지원이 필요하시면 CERINS에 문의해 주십시오.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh-hopchuan' AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Почему CERINS</div><h2>Сертификация соответствия техническим регламентам и стандартам во Вьетнаме.<b>CERINS — поддержка под ключ.</b></h2></div>
<ul>
<li>Офис CERINS в Хошимине напрямую поддерживает клиентов во Вьетнаме.</li>
<li>В курсе новой правовой базы: мы постоянно отслеживаем последние нормативные акты и обновляем внутреннюю электронную справочную систему, что позволяет быстро отвечать на запросы клиентов.</li>
<li>Опыт на многих рынках, поддержка на нескольких языках — экспортёры, уже знакомые с CE, CCC, EAC…, получают единое контактное лицо при ввозе товаров во Вьетнам.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Услуги CERINS</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>Сертификация соответствия</b><p>Помощь в подготовке документов для сертификации и декларирования соответствия QCVN для продукции местного производства и импортных товаров с применением правильной схемы оценки.</p><a class="cl-more" href="/ru/certification/vietnam/vietnam-lotrinh" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Сертификация соответствия стандартам</b><p>Помощь в подготовке документов для сертификации и декларирования соответствия TCVN / стандартам организации, когда это нужно предприятию или требуется нормативными актами.</p><a class="cl-more" href="/ru/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>Знак CR</b><p>Разъяснение условий и порядка использования знака CR, его форме и месту нанесения согласно Приложению I Циркуляра 14/2026/TT-BKHCN.</p><a class="cl-more" href="/ru/certification/vietnam/vietnam-cr" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Процедуры в отраслевых министерствах</b><p>Помощь в подготовке документов и отслеживании их рассмотрения в отраслевых регулирующих органах.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>Содействие в получении импортных лицензий</b><p>Помощь в подготовке документов для специализированного контроля и импортных лицензий.</p></div>
<div><span class="cl-ico cl-ico-train"></span><b>Обучение по вопросам соответствия</b><p>Обучение предприятий требованиям к сертификации, декларированию соответствия и маркировке в рамках новой правовой базы.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>Процесс <b>сертификации</b></h2>
<ol class="cl-tags">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Определение требований</b><p>Анализ продукции; определение применимого QCVN, отраслевого министерства и уровня риска по перечням.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">02</span><b>Подготовка документов и испытания</b><p>Взаимодействие с аккредитованными органами по сертификации для проведения процедур сертификации продукции.</p></li>
<li><span class="cl-ico cl-ico-gov"></span><span class="n">03</span><b>Декларирование</b><p>Помощь в декларировании соответствия стандартам/техническим регламентам на электронном портале.</p></li>
<li><span class="cl-ico cl-ico-ship"></span><span class="n">04</span><b>Таможенное оформление и поддержание</b><p>Содействие в процедурах специализированного контроля и таможенного оформления, рекомендации по нанесению знака CR и маркировке; надзор и обновление документов после сертификации.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Регулирование</div>
<p class="cl-lead">С 01.01.2026 управление качеством продукции и товаров осуществляется в рамках новой правовой базы. Это крупнейшее преобразование со времени принятия Закона о качестве продукции и товаров 2007 года.</p>
<h3>Управление на основе уровня риска</h3>
<div class="cl-risk">
<div class="lo"><b>Низкий риск</b><em>Самостоятельное объявление применяемых стандартов</em>Предприятие само объявляет применяемые стандарты (TCVN/TCCS) и несёт ответственность; государство управляет в основном через последующий контроль и надзор за рынком.</div>
<div class="mid"><b>Средний риск</b><em>Самостоятельное объявление + самооценка или сертификация</em>Необходимо самостоятельно объявить применяемые стандарты, а также провести самооценку (при соблюдении условий) или получить сертификацию соответствия QCVN в аккредитованном органе, затем задекларировать соответствие до выпуска в обращение.</div>
<div class="hi"><b>Высокий риск</b><em>Обязательная сертификация назначенной третьей стороной</em>Самостоятельное объявление применяемых стандартов + обязательная сертификация соответствия QCVN назначенным органом по сертификации. Импортные товары дополнительно проходят государственный контроль качества при ввозе согласно статье 83 Постановления 37/2026.</div>
</div><p><a class="cl-more" href="/ru/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self">Читать статью: товары среднего и высокого риска с 01.07.2026 ›</a></p>
<h3>Дополнительная информация</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Правовая база</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Соответствие стандартам и соответствие техническим регламентам</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Какое министерство курирует продукцию?</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Документ</th><th>Дата</th><th>Основное содержание</th></tr></thead><tbody>
<tr><td>Закон № 78/2025/QH15<br>о внесении изменений в Закон о качестве продукции и товаров</td><td>Принят Национальным собранием 18.06.2025, вступает в силу 01.01.2026</td><td>Переход к управлению на основе уровня риска; отмена многих положений Закона 2007 года; повышение ответственности предприятий: системы приёма обратной связи, возмещение ущерба, обновление данных о качестве, содействие прослеживаемости.</td></tr>
<tr><td>Постановление 22/2026/ND-CP</td><td>16.01.2026</td><td>Порядок применения Закона о стандартах и технических регламентах: разработка, издание, принятие и применение QCVN/QCĐP и TCVN; декларирование и использование знака соответствия; сертификация и декларирование соответствия стандартам и техническим регламентам в рамках нового механизма управления рисками.</td></tr>
<tr><td>Постановление 37/2026/ND-CP</td><td>23.01.2026</td><td>Порядок применения Закона: классификация рисков, маркировка товаров, специализированный контроль; процедура сертификации соответствия импортных товаров разделена на 2 направления по уровню риска.</td></tr>
<tr><td>Циркуляр 14/2026/TT-BKHCN</td><td>09.04.2026</td><td>Полностью новая база для сертификации соответствия стандартам и техническим регламентам: 8 схем оценки соответствия; форма знака соответствия (знак CR); регистрация деклараций в Национальной базе данных по стандартам, метрологии и качеству.</td></tr>
<tr><td>Циркуляры министерств<br>с перечнями продукции и товаров среднего и высокого риска</td><td>2026</td><td>Каждое отраслевое министерство (МНТ, МПТ, Минздрав, Минстрой…) издаёт перечни продукции и товаров среднего и высокого риска в своей сфере вместе с соответствующими требованиями к управлению качеством — это прямое основание для определения правовых обязанностей предприятия по каждому продукту.</td></tr>
</tbody></table></div>
<div class="post-content">
<p>Большинство ошибок предприятий связано с путаницей этих двух понятий, из-за чего выбирается не тот QCVN, не то министерство или процедуры выполняются не полностью.</p>
<table class="tbl"><thead><tr><th>Соответствие стандартам (TCVN / стандарт организации)</th><th>Соответствие техническим регламентам (QCVN / QCĐP)</th></tr></thead><tbody><tr>
<td><ul><li>Подтверждает соответствие продукции стандарту — TCVN или стандарту организации (TCCS)</li><li>В принципе добровольно, если отраслевые нормативные акты не делают его обязательным</li><li>Местные производители обычно декларируют соответствие стандартам для укрепления доверия рынка или по запросу партнёра</li><li>Результат: декларация о соответствии стандартам (и сертификат соответствия стандартам, если через третью сторону)</li></ul></td>
<td><ul><li>Подтверждает соответствие продукции техническому регламенту — QCVN (национальному) или QCĐP (местному)</li><li>Технические регламенты всегда обязательны для продукции в сфере их действия</li><li>Многие импортные товары должны пройти декларирование соответствия до таможенного оформления, а также государственный контроль качества импорта</li><li>Продукция, прошедшая декларирование соответствия, маркируется знаком CR до выпуска в обращение</li></ul></td>
</tr></tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Отраслевое министерство</th><th>Типичные группы продукции</th></tr></thead><tbody>
<tr><td>Министерство науки и технологий (МНТ)</td><td>Машины и оборудование, строительные материалы, шлемы, электрические провода и кабели, термометры, бытовые приборы, телекоммуникационное оборудование…</td></tr>
<tr><td>Министерство промышленности и торговли (МПТ)</td><td>Нефтепродукты и топливо, СУГ и газовые приборы, краски, химикаты, строительная сталь, текстиль и одежда, солнечная энергетика…</td></tr>
<tr><td>Министерство здравоохранения</td><td>Медицинские изделия, косметика, напитки, БАДы…</td></tr>
<tr><td>Министерство строительства</td><td>Строительные материалы, продукция для строительных объектов (QCVN 16:2023/BXD…); транспортные средства, запасные части…</td></tr>
<tr><td>Министерство сельского хозяйства и окружающей среды</td><td>Удобрения, средства защиты растений; горнодобывающее оборудование…</td></tr>
<tr><td>Министерство общественной безопасности</td><td>Средства пожарной безопасности, пожаротушения и спасения; пиротехника…</td></tr>
</tbody></table>
<p>Продукция может одновременно курироваться несколькими министерствами (например, бытовые электроприборы: QCVN по электробезопасности МНТ + требования МПТ по энергоэффективности/химическим веществам). Правильное определение QCVN и министерства — самый важный шаг: ошибка здесь — главная причина отклонения документов и задержек таможенного оформления.</p>
</div>
</div>
</div>
</div></div>
<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Схемы оценки</div>
<h3 class="vn-h3">8 схем оценки соответствия</h3>
<div class="vn-pt-wrap">
<p class="vn-pt-lead">Схема для каждого продукта устанавливается соответствующим QCVN или отраслевым нормативным актом и должна быть указана в сертификате.</p>
<div class="vn-pt-legend"><span class="g1">По типу, виду продукции</span><span class="g2">По системе менеджмента</span><span class="g3">По партии или единице продукции</span></div>
<table class="vn-pt">
<thead><tr><th>Схема</th><th>Испытание образцов</th><th>Оценка производства</th><th>Оценка системы менеджмента</th><th>Надзор после сертификации</th><th>Действие сертификата</th></tr></thead>
<tbody>
<tr class="g1"><td><b><span>Схема</span>1</b><small class="no-hi">Не применяется к товарам высокого риска</small></td><td><span class="m">Испытание образцов</span><i class="y"></i>Типовой образец типа, вида</td><td><span class="m">Производство</span><i class="n"></i></td><td><span class="m">Система менеджмента</span><i class="n"></i></td><td><span class="m">Надзор</span><i class="n"></i>Без надзора</td><td><span class="m">Действие</span>Тип, вид, образцы которого испытаны</td></tr>
<tr class="g1"><td><b><span>Схема</span>2</b></td><td><span class="m">Испытание образцов</span><i class="y"></i>Типовой образец типа, вида</td><td><span class="m">Производство</span><i class="n"></i></td><td><span class="m">Система менеджмента</span><i class="n"></i></td><td><span class="m">Надзор</span><i class="y"></i>Испытание образцов, отобранных <em>на рынке</em></td><td><span class="m">Действие</span>Не более 5 лет</td></tr>
<tr class="g1"><td><b><span>Схема</span>3</b></td><td><span class="m">Испытание образцов</span><i class="y"></i>Типовой образец типа, вида</td><td><span class="m">Производство</span><i class="y"></i></td><td><span class="m">Система менеджмента</span><i class="n"></i></td><td><span class="m">Надзор</span><i class="y"></i>Испытание образцов, отобранных <em>на месте производства</em>, + оценка производства</td><td><span class="m">Действие</span>Не более 5 лет</td></tr>
<tr class="g1"><td><b><span>Схема</span>4</b></td><td><span class="m">Испытание образцов</span><i class="y"></i>Типовой образец типа, вида</td><td><span class="m">Производство</span><i class="y"></i></td><td><span class="m">Система менеджмента</span><i class="n"></i></td><td><span class="m">Надзор</span><i class="y"></i>Испытание образцов, отобранных <em>на месте производства, на рынке или и там, и там</em>, + оценка производства</td><td><span class="m">Действие</span>Не более 5 лет</td></tr>
<tr class="g1"><td><b><span>Схема</span>5</b></td><td><span class="m">Испытание образцов</span><i class="y"></i>Типовой образец типа, вида</td><td colspan="2" class="or"><span class="m">Оценка</span><i class="y"></i>Производство <u>или</u> система менеджмента</td><td class="gs"><span class="m">Надзор</span><i class="y"></i>Испытание образцов, отобранных <em>на месте производства, на рынке или и там, и там</em>, + оценка, как при первичной</td><td><span class="m">Действие</span>Не более 5 лет</td></tr>
<tr class="g2"><td><b><span>Схема</span>6</b><small class="no-hi">Не применяется к товарам высокого риска</small></td><td><span class="m">Испытание образцов</span><i class="n"></i></td><td><span class="m">Производство</span><i class="n"></i></td><td><span class="m">Система менеджмента</span><i class="y"></i></td><td><span class="m">Надзор</span><i class="y"></i>Оценка системы менеджмента не реже одного раза в 12 месяцев</td><td><span class="m">Действие</span>Не более 5 лет</td></tr>
<tr class="g3"><td><b><span>Схема</span>7</b></td><td><span class="m">Испытание образцов</span><i class="y"></i>Случайная выборка, представляющая партию</td><td><span class="m">Производство</span><i class="n"></i></td><td><span class="m">Система менеджмента</span><i class="n"></i></td><td><span class="m">Надзор</span><i class="n"></i>Без надзора</td><td><span class="m">Действие</span>Только для конкретной партии</td></tr>
<tr class="g3"><td><b><span>Схема</span>8</b></td><td><span class="m">Испытание образцов</span><i class="y"></i>Испытание или экспертиза всей продукции</td><td><span class="m">Производство</span><i class="n"></i></td><td><span class="m">Система менеджмента</span><i class="n"></i></td><td><span class="m">Надзор</span><i class="n"></i>Без надзора</td><td><span class="m">Действие</span>Только для отдельной единицы продукции</td></tr>
</tbody>
</table>
<div class="vn-freq">
<b>Периодичность надзора (схемы 2–5)</b>
<div><span class="hi">Высокий риск</span>Не реже одного раза в 12 месяцев</div>
<div><span class="mid">Средний риск</span>Первый раз — не позднее 12 месяцев, далее — не реже одного раза в 24 месяца</div>
<div><span class="lo">Низкий риск</span>По соглашению между органом по сертификации и предприятием</div>
</div>
<p class="vn-src">Основание: статьи 5, 6 и Приложение II Циркуляра 14/2026/TT-BKHCN.</p>
</div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'ru' AND CHAR_LENGTH(CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END) = 13432;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w vn-cr-hero">
<div>
<div class="cl-k">Знак соответствия CR</div>
<h2 class="cl-h">Что такое знак CR?</h2>
<p class="cl-intro">Знак соответствия CR показывает, что продукция или товар прошли оценку соответствия применимому техническому регламенту (QCVN). Для продукции, включённой в перечни обязательного контроля, нанесение знака CR является обязательным этапом, который необходимо завершить до выпуска продукции на рынок.</p>
<p class="vn-sub"><b>Примечание:</b> знак CR не является самостоятельным «сертификатом» — это обозначение того, что продукция прошла все этапы оценки соответствия в установленном порядке. Чтобы правильно нанести знак CR, предприятию необходимо определить:</p>
<div class="vn-chips"><span>QCVN, применимый к продукции</span><span>Схему оценки соответствия (сертификация или самооценка)</span><span>Процедуру декларирования соответствия</span><span>Соответствующие отраслевые требования регулирования</span></div>
</div>
<span class="cl-cr-big vn-cr-logo"></span>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Область применения</div>
<h3 class="vn-h3">Когда предприятию следует обратить внимание на CR?</h3>
<div class="vn-when">
<div><span class="cl-ico cl-ico-doc"></span>Продукция подпадает под действие QCVN или действующего местного технического регламента.</div>
<div><span class="cl-ico cl-ico-shield"></span>Для продукции требуется сертификация соответствия, декларирование соответствия или контроль качества согласно отраслевым нормам.</div>
<div><span class="cl-ico cl-ico-chart"></span>Продукция относится к группе среднего или высокого риска и подлежит соответствующим мерам контроля.</div>
<div><span class="cl-ico cl-ico-ship"></span>Предприятие производит продукцию внутри страны или импортирует её для обращения на рынке Вьетнама.</div>
</div>
<p class="vn-link"><a href="/ru/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self" rel="noopener noreferrer">Читать статью: товары среднего и высокого риска с 01.07.2026 ›</a></p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Форма и способ нанесения</div>
<h3 class="vn-h3">Как выглядит знак CR?</h3>
<div class="vn-shape">
<figure><img src="/uploads/mu2bp70s-9b918d187b52.png" alt="Форма и основные размеры знака соответствия" /><figcaption>Форма и основные размеры согласно Приложению I Циркуляра 14/2026/TT-BKHCN: H = 1,5a; h = 0,5H; C = 7,5H</figcaption></figure>
<ol class="vn-rules">
<li><b>Правильная форма и пропорции</b>Можно увеличивать или уменьшать с сохранением основных пропорций; знак должен быть различим невооружённым глазом.</li>
<li><b>Правильное место</b>Непосредственно на продукции, упаковке, этикетке товара или в технической документации.</li>
<li><b>Заметность и стойкость</b>На видном, легко читаемом месте; трудно стираемый, не может быть снят и наклеен повторно.</li>
<li><b>Один цвет</b>Выполняется в одном цвете, легко узнаваем.</li>
<li><b>Несколько QCVN</b>Продукция, подпадающая под несколько регламентов, может маркироваться знаком только при соответствии всем этим регламентам.</li>
<li><b>Электронная этикетка</b>Знак отображается в электронной этикетке; в этом случае указанные выше требования к месту и стойкости не обязательны.</li>
</ol>
</div>
<p class="vn-src">Основание: пункт 2 статьи 4 и Приложение I Циркуляра 14/2026/TT-BKHCN.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Порядок</div>
<h3 class="vn-h3">Общий порядок обеспечения соответствия</h3>
<p class="vn-sub">Знак CR — шаг 7 в порядке сертификации соответствия. <a href="/ru/certification/vietnam/vietnam-lotrinh" target="_self" rel="noopener noreferrer">Подробнее о каждом шаге ›</a></p>
<ol class="vn-road vn-road-sm">
<li><b>Идентификация продукции</b></li>
<li><b>Сопоставление с QCVN и нормативными актами</b></li>
<li><b>Определение уровня риска и схемы</b></li>
<li><b>Испытания, оценка</b></li>
<li><b>Сертификация соответствия или самооценка</b></li>
<li><b>Регистрация декларации о соответствии</b></li>
<li class="cr"><b>Нанесение знака CR и маркировка</b></li>
<li><b>Поддержание соответствия</b></li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="vn-cta"><p><b>Не уверены, нужен ли вашей продукции знак CR?</b> Правильно определить QCVN, схему оценки соответствия и процедуру декларирования для каждой продукции не всегда просто. CERINS помогает предприятиям проанализировать применимые требования и подготовить документы для сертификации и декларирования соответствия в установленном порядке, чтобы продукция была готова к обращению в срок. Свяжитесь с CERINS, чтобы получить помощь по вашей продукции.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-cr' AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">Сертификация соответствия</div>
<h2 class="cl-h">Порядок сертификации соответствия: от определения QCVN до использования знака CR</h2>
<p class="cl-intro">Приведённая ниже схема поможет предприятию представить типичные этапы — от определения области применения QCVN до использования знака CR и поддержания соответствия после сертификации. Декларирование соответствия обязательно для продукции, подпадающей под действие технического регламента.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Шаг 1</div>
<h3 class="vn-h3">Когда предприятию нужна сертификация соответствия стандартам или техническим регламентам?</h3>
<p class="vn-sub">Ответьте по очереди на каждый вопрос. Если «Нет» — следуйте по ветке справа.</p>
<ol class="vn-gate">
<li><span class="q">Применяется ли к продукции QCVN, местный технический регламент или отраслевой нормативный акт?</span><span class="go">Да</span><span class="x"><em>Нет</em>Есть ли стандарт или требование о сертификации со стороны законодательства, договора или клиента? → <a href="/ru/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self" rel="noopener noreferrer">Соответствие стандартам</a>; если нет: сертификация не обязательна, стандарты можно применять добровольно</span></li>
<li><span class="q">Подпадает ли продукция точно под область применения регламента?</span><span class="go">Да</span><span class="x"><em>Нет</em>Рассматривать как случай, когда QCVN не применяется (ветка «Нет» вопроса 1)</span></li>
<li><span class="q">Освобождена ли продукция от декларирования соответствия?</span><span class="go">Нет</span><span class="x"><em>Да</em>Иные меры контроля: выполнение соответствующих отраслевых требований к качеству</span></li>
<li><span class="q">Требуется ли по правилам сертификация третьей стороной?</span><span class="go">Да</span><span class="x"><em>Нет</em>Самооценка или использование признанных результатов, затем регистрация декларации о соответствии</span></li>
<li class="end"><span class="q">Испытания и сертификация соответствия по схеме, установленной QCVN → регистрация декларации о соответствии → нанесение знака CR, маркировка, выпуск на рынок</span></li>
</ol>
<p class="vn-warn">Не делайте вывод только по коду ТН ВЭД (HS). Необходимо одновременно учитывать описание, конструкцию, функции, назначение, область применения QCVN и отраслевые нормативные акты.</p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Шаг 2</div>
<h3 class="vn-h3">Порядок обеспечения соответствия</h3>
<ol class="vn-road">
<li><b>Идентификация продукции</b>Наименование, модель, конструкция, технические характеристики, назначение и пользователи</li>
<li><b>Сопоставление с QCVN и нормативными актами</b>QCVN, перечни продукции, код ТН ВЭД (HS) и соответствующие отраслевые нормы</li>
<li><b>Определение уровня риска и схемы</b>Механизм оценки соответствия по QCVN или отраслевому акту</li>
<li><b>Испытания, оценка</b>Испытания, оценка производства или системы менеджмента, если этого требует схема</li>
<li><b>Сертификация соответствия или самооценка</b>По механизму, допускаемому QCVN или отраслевым актом</li>
<li><b>Регистрация декларации о соответствии</b>В Национальной базе данных по стандартам, метрологии и качеству</li>
<li class="cr"><b>Нанесение знака CR и маркировка</b>Только после выполнения всех условий</li>
<li><b>Поддержание соответствия</b>Контроль качества, надзор, хранение документов и учёт изменений в период действия</li>
</ol>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Основание декларирования</div>
<h3 class="vn-h3">На каких результатах основано декларирование соответствия?</h3>
<div class="vn-basis">
<div><b>a</b>Сертификация соответствия назначенным органом по сертификации</div>
<div><b>b</b>Сертификация соответствия аккредитованным органом по сертификации</div>
<div><b>c</b>Самооценка предприятия на основе результатов испытаний аккредитованной или назначенной испытательной лаборатории</div>
<div><b>d</b>Признанные результаты оценки соответствия международных, региональных или иностранных организаций</div>
</div>
<p class="vn-src">Основание применяется в зависимости от уровня риска продукции (пункт 2 статьи 11 Циркуляра 14/2026/TT-BKHCN).</p>
</div></div>

<div class="cl-sec"><div class="cl-w vn-two">
<div>
<div class="cl-k">Документы</div>
<h3 class="vn-h3">Документы, которые обычно требуются</h3>
<ul class="vn-check">
<li>Юридическая информация о предприятии и производителе.</li>
<li>Каталог, стандарты на продукцию, чертежи или техническое описание.</li>
<li>Информация о модели/типе и номенклатуре продукции.</li>
<li>Этикетка продукции и информация, которую планируется наносить на товар.</li>
<li>Документы о производственном процессе или системе менеджмента (если этого требует схема оценки).</li>
<li>Образцы для испытаний и соответствующие результаты испытаний/сертификации (при наличии).</li>
</ul>
</div>
<div>
<div class="cl-k">Примечания</div>
<h3 class="vn-h3">Три важных замечания</h3>
<ol class="vn-note">
<li><b>Не полагайтесь только на код ТН ВЭД (HS).</b>Необходимо внимательно изучить область применения и исключения в соответствующем QCVN.</li>
<li><b>Результатов испытаний может быть недостаточно.</b>Некоторые схемы оценки также требуют проверки производственного процесса или системы менеджмента.</li>
<li><b>Не наносите знак CR до выполнения всех условий.</b>Используйте его только после завершения сертификации/декларирования и выполнения соответствующих требований.</li>
</ol>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>Не уверены, что ваш пакет документов полон или схема выбрана верно? CERINS поможет проверить область применения QCVN, подготовить документы и будет сопровождать вас на каждом этапе сертификации. Свяжитесь с CERINS за помощью.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh' AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">Сертификация соответствия стандартам</div>
<h2 class="cl-h">Порядок сертификации и декларирования соответствия стандартам</h2>
<p class="cl-intro">Подтверждение соответствия стандартам позволяет предприятию доказать, что продукция соответствует выбранному стандарту. Декларирование соответствия стандартам, как правило, является добровольным.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Этап 1</div>
<h3 class="vn-h3">Сертификация соответствия стандартам</h3>
<ol class="vn-loop">
<li><b>Определение продукции и применимого стандарта</b>Область • Тип/вид • Стандарт</li>
<li><b>Выбор схемы сертификации</b>Характеристики • Производство • Уровень риска</li>
<li><b>Заявка на сертификацию</b>Юридические документы и техническая документация</li>
<li><b>Отбор образцов, испытания и оценка</b>Образцы • Испытания • Производство • Система менеджмента</li>
<li><b>Рассмотрение и выдача сертификата</b>Соответствие стандарту • Устранение несоответствий</li>
<li><b>Надзор и поддержание сертификации</b>Поддержание соответствия в период действия</li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Этап 2</div>
<h3 class="vn-h3">Декларирование соответствия стандартам</h3>
<div class="vn-decl">
<div class="src"><span><b>A</b>Сертификат соответствия стандартам</span><span><b>B</b>Результаты самооценки</span></div>
<ol>
<li><b><span>Шаг 1 · </span>Составление уведомления о декларировании соответствия стандартам</b>Чётко указать применяемый стандарт и сведения о декларируемой продукции</li>
<li><b><span>Шаг 2 · </span>Уведомление в Национальной базе данных</b>Получение кода подтверждения; подача лично или почтой, если система ещё не позволяет</li>
</ol>
<div class="end">Хранение документов<br />Поддержание контроля<br />Повторное декларирование при изменениях</div>
</div>
<div class="vn-mark-note">
<b>Примечание об использовании знака</b>
<p>Если декларирование соответствия стандартам основано на результатах самооценки, предприятие <strong>не вправе</strong> использовать знак соответствия органа по сертификации.</p>
<p>Знак сертификации соответствия стандартам не выдаётся по схеме 1 (пункт 10 статьи 6 Циркуляра 14/2026/TT-BKHCN).</p>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>Не знаете, что выбрать для декларирования соответствия стандартам — сертификацию или самооценку? CERINS предоставит информацию о механизмах декларирования, предусмотренных правилами, и поможет подготовить пакет документов для декларирования в установленном порядке. Свяжитесь с CERINS за помощью.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh-hopchuan' AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Неліктен CERINS</div><h2>Вьетнамда техникалық регламенттер мен стандарттарға сәйкестікті сертификаттау.<b>CERINS — толық кешенді қолдау.</b></h2></div>
<ul>
<li>CERINS-тің Хошимин қаласындағы кеңсесі Вьетнамдағы клиенттерге тікелей қолдау көрсетеді.</li>
<li>Жаңа құқықтық базадан хабардармыз: соңғы нормативтік актілерді үнемі қадағалап, ішкі электрондық анықтамалық жүйемізді жаңартып отырамыз, бұл клиент сұрауларына жедел жауап беруге мүмкіндік береді.</li>
<li>Көптеген нарықтағы тәжірибе, көптілді қолдау — CE, CCC, EAC… таныс экспорттаушылар Вьетнамға тауар әкелгенде бірыңғай байланыс тұлғасына ие болады.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS қызметтері</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>Техникалық регламентке сәйкестікті сертификаттау</b><p>Отандық өндіріс өнімдері мен импорттық тауарлар үшін QCVN-ге сәйкестікті сертификаттау және жариялау құжаттарын дұрыс бағалау схемасы бойынша дайындауға көмек.</p><a class="cl-more" href="/kk/certification/vietnam/vietnam-lotrinh" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Стандарттарға сәйкестікті сертификаттау</b><p>Кәсіпорынға қажет болғанда немесе нормативтік актілер талап еткенде TCVN / ұйым стандарттарына сәйкестікті сертификаттау және жариялау құжаттарын дайындауға көмек.</p><a class="cl-more" href="/kk/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CR белгісі</b><p>14/2026/TT-BKHCN Циркулярының I қосымшасына сәйкес CR белгісін пайдалану шарттары мен тәртібі, оның пішіні мен орналасуы бойынша түсіндірме.</p><a class="cl-more" href="/kk/certification/vietnam/vietnam-cr" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Салалық министрліктердегі рәсімдер</b><p>Салалық реттеуші органдарға құжаттарды дайындауға және олардың қаралуын қадағалауға көмек.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>Импорттық лицензия алуға көмек</b><p>Мамандандырылған бақылау және импорттық лицензиялар құжаттарын дайындауға көмек.</p></div>
<div><span class="cl-ico cl-ico-train"></span><b>Сәйкестік бойынша оқыту</b><p>Кәсіпорындарды жаңа құқықтық база аясындағы сертификаттау, сәйкестікті жариялау және таңбалау талаптарына оқыту.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>Сертификаттау <b>процесі</b></h2>
<ol class="cl-tags">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Талаптарды анықтау</b><p>Өнімді талдау; тізбелер бойынша қолданылатын QCVN, салалық министрлік пен тәуекел деңгейін анықтау.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">02</span><b>Құжаттарды дайындау және сынақ</b><p>Өнімді сертификаттау рәсімдерін жүргізу үшін аккредиттелген сертификаттау органдарымен бірлесіп жұмыс істеу.</p></li>
<li><span class="cl-ico cl-ico-gov"></span><span class="n">03</span><b>Жариялау</b><p>Электрондық порталда стандарттарға/техникалық регламенттерге сәйкестікті жариялауға көмек.</p></li>
<li><span class="cl-ico cl-ico-ship"></span><span class="n">04</span><b>Кедендік ресімдеу және қолдау</b><p>Мамандандырылған бақылау және кедендік ресімдеу рәсімдеріне көмек, CR белгісін салу және таңбалау бойынша нұсқаулық; сертификаттаудан кейінгі қадағалау және құжаттарды жаңарту.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Реттеу</div>
<p class="cl-lead">01.01.2026 бастап өнімдер мен тауарлардың сапасын басқару жаңа құқықтық база аясында жүзеге асырылады. Бұл 2007 жылғы Өнімдер мен тауарлар сапасы туралы заңнан бергі ең ауқымды өзгеріс.</p>
<h3>Тәуекел деңгейіне негізделген басқару</h3>
<div class="cl-risk">
<div class="lo"><b>Төмен тәуекел</b><em>Қолданылатын стандарттарды өз бетінше жариялау</em>Кәсіпорын қолданылатын стандарттарды (TCVN/TCCS) өзі жариялап, жауапкершілікті өзі көтереді; мемлекет негізінен кейінгі бақылау және нарықты қадағалау арқылы басқарады.</div>
<div class="mid"><b>Орташа тәуекел</b><em>Өз бетінше жариялау + өзін-өзі бағалау немесе сертификаттау</em>Қолданылатын стандарттарды өз бетінше жариялау қажет, сондай-ақ өзін-өзі бағалау (шарттар орындалса) немесе аккредиттелген органда QCVN-ге сәйкестікті сертификаттау, содан кейін айналымға шығарар алдында сәйкестікті жариялау керек.</div>
<div class="hi"><b>Жоғары тәуекел</b><em>Тағайындалған үшінші тараптың міндетті сертификаттауы</em>Қолданылатын стандарттарды өз бетінше жариялау + тағайындалған сертификаттау органының QCVN-ге сәйкестікті міндетті сертификаттауы. Импорттық тауарлар 37/2026 Қаулысының 83-бабына сәйкес әкелу кезінде мемлекеттік сапа бақылауынан қосымша өтеді.</div>
</div><p><a class="cl-more" href="/kk/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self">Мақаланы оқу: 01.07.2026 бастап орташа және жоғары тәуекелді тауарлар ›</a></p>
<h3>Қосымша ақпарат</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Құқықтық база</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Стандарттарға сәйкестік пен техникалық регламенттерге сәйкестік</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Өнімді қай министрлік басқарады?</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Құжат</th><th>Күні</th><th>Негізгі мазмұны</th></tr></thead><tbody>
<tr><td>№ 78/2025/QH15 Заң<br>Өнімдер мен тауарлар сапасы туралы заңға өзгерістер енгізу туралы</td><td>Ұлттық жиналыс 18.06.2025 қабылдаған, 01.01.2026 бастап күшіне енеді</td><td>Тәуекел деңгейіне негізделген басқаруға көшу; 2007 жылғы Заңның көптеген ережелерінің күшін жою; кәсіпорындардың жауапкершілігін арттыру: кері байланыс жүйелері, зиянды өтеу, сапа деректерін жаңарту, қадағалауға көмектесу.</td></tr>
<tr><td>22/2026/ND-CP Қаулысы</td><td>16.01.2026</td><td>Стандарттар және техникалық регламенттер туралы заңды қолдану тәртібі: QCVN/QCĐP және TCVN әзірлеу, шығару, қабылдау және қолдану; сәйкестік белгісін жариялау және пайдалану; жаңа тәуекелдерді басқару тетігі аясында стандарттар мен техникалық регламенттерге сәйкестікті сертификаттау және жариялау.</td></tr>
<tr><td>37/2026/ND-CP Қаулысы</td><td>23.01.2026</td><td>Заңды қолдану тәртібі: тәуекелдерді жіктеу, тауарларды таңбалау, мамандандырылған бақылау; импорттық тауарлардың сәйкестігін сертификаттау рәсімі тәуекел деңгейі бойынша 2 бағытқа бөлінген.</td></tr>
<tr><td>14/2026/TT-BKHCN Циркуляры</td><td>09.04.2026</td><td>Стандарттар мен техникалық регламенттерге сәйкестікті сертификаттаудың мүлдем жаңа базасы: сәйкестікті бағалаудың 8 схемасы; сәйкестік белгісінің пішіні (CR белгісі); декларацияларды Стандарттар, метрология және сапа жөніндегі ұлттық дерекқорда тіркеу.</td></tr>
<tr><td>Министрліктердің циркулярлары<br>орташа және жоғары тәуекелді өнімдер мен тауарлар тізбелерімен</td><td>2026</td><td>Әр салалық министрлік (ҒТМ, ӨСМ, Денсаулық сақтау министрлігі, Құрылыс министрлігі…) өз саласындағы орташа және жоғары тәуекелді өнімдер мен тауарлар тізбелерін тиісті сапаны басқару талаптарымен бірге шығарады — бұл әр өнім бойынша кәсіпорынның құқықтық міндеттерін анықтаудың тікелей негізі.</td></tr>
</tbody></table></div>
<div class="post-content">
<p>Кәсіпорындардың көптеген қателері осы екі ұғымды шатастырудан туындайды, соның салдарынан қате QCVN, қате министрлік таңдалады немесе рәсімдер толық орындалмайды.</p>
<table class="tbl"><thead><tr><th>Стандарттарға сәйкестік (TCVN / ұйым стандарты)</th><th>Техникалық регламенттерге сәйкестік (QCVN / QCĐP)</th></tr></thead><tbody><tr>
<td><ul><li>Өнімнің стандартқа — TCVN немесе ұйым стандартына (TCCS) сәйкестігін растайды</li><li>Негізінен ерікті, егер салалық нормативтік актілер оны міндетті етпесе</li><li>Отандық өндірушілер әдетте нарық сенімін арттыру үшін немесе серіктестің талабы бойынша стандарттарға сәйкестікті жариялайды</li><li>Нәтиже: стандарттарға сәйкестік туралы декларация (үшінші тарап арқылы болса — стандарттарға сәйкестік сертификаты)</li></ul></td>
<td><ul><li>Өнімнің техникалық регламентке — QCVN (ұлттық) немесе QCĐP (жергілікті) сәйкестігін растайды</li><li>Техникалық регламенттер өз қолданылу аясындағы өнімдер үшін әрқашан міндетті</li><li>Көптеген импорттық тауарлар кедендік ресімдеуге дейін сәйкестікті жариялауы және импорттың мемлекеттік сапа бақылауынан өтуі тиіс</li><li>Сәйкестігі жарияланған өнімдер айналымға шығар алдында CR белгісімен таңбаланады</li></ul></td>
</tr></tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Салалық министрлік</th><th>Типтік өнім топтары</th></tr></thead><tbody>
<tr><td>Ғылым және технологиялар министрлігі (ҒТМ)</td><td>Машиналар мен жабдықтар, құрылыс материалдары, дулығалар, электр сымдары мен кабельдер, термометрлер, тұрмыстық техника, телекоммуникациялық жабдықтар…</td></tr>
<tr><td>Өнеркәсіп және сауда министрлігі (ӨСМ)</td><td>Мұнай өнімдері мен отын, сұйытылған газ және газ құрылғылары, бояулар, химиялық заттар, құрылыс болаты, тоқыма және киім, күн энергетикасы…</td></tr>
<tr><td>Денсаулық сақтау министрлігі</td><td>Медициналық бұйымдар, косметика, сусындар, биологиялық белсенді қоспалар…</td></tr>
<tr><td>Құрылыс министрлігі</td><td>Құрылыс материалдары, құрылыс объектілеріндегі өнімдер (QCVN 16:2023/BXD…); көлік құралдары, қосалқы бөлшектер…</td></tr>
<tr><td>Ауыл шаруашылығы және қоршаған орта министрлігі</td><td>Тыңайтқыштар, өсімдіктерді қорғау құралдары; тау-кен жабдықтары…</td></tr>
<tr><td>Қоғамдық қауіпсіздік министрлігі</td><td>Өрт қауіпсіздігі, өрт сөндіру және құтқару құралдары; пиротехника…</td></tr>
</tbody></table>
<p>Бір өнімді бір мезгілде бірнеше министрлік басқаруы мүмкін (мысалы, тұрмыстық электр құрылғылары: ҒТМ-нің электр қауіпсіздігі жөніндегі QCVN + ӨСМ-нің энергия тиімділігі/химиялық заттар талаптары). Дұрыс QCVN мен министрлікті анықтау — ең маңызды қадам: осындағы қате құжаттардың қайтарылуының және кедендік ресімдеудің кешігуінің басты себебі.</p>
</div>
</div>
</div>
</div></div>
<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Бағалау схемалары</div>
<h3 class="vn-h3">Сәйкестікті бағалаудың 8 схемасы</h3>
<div class="vn-pt-wrap">
<p class="vn-pt-lead">Әр өнімге қолданылатын схема тиісті QCVN немесе салалық нормативтік актіде белгіленеді және сертификатта нақты көрсетілуі тиіс.</p>
<div class="vn-pt-legend"><span class="g1">Өнім түрі, типі бойынша</span><span class="g2">Менеджмент жүйесі бойынша</span><span class="g3">Партия немесе жеке өнім бойынша</span></div>
<table class="vn-pt">
<thead><tr><th>Схема</th><th>Үлгіні сынау</th><th>Өндіріс процесін бағалау</th><th>Менеджмент жүйесін бағалау</th><th>Сертификаттаудан кейінгі қадағалау</th><th>Сертификаттың қолданылуы</th></tr></thead>
<tbody>
<tr class="g1"><td><b><span>Схема</span>1</b><small class="no-hi">Жоғары тәуекелді тауарларға қолданылмайды</small></td><td><span class="m">Үлгіні сынау</span><i class="y"></i>Түрдің, типтің өкілді үлгісі</td><td><span class="m">Өндіріс процесі</span><i class="n"></i></td><td><span class="m">Менеджмент жүйесі</span><i class="n"></i></td><td><span class="m">Қадағалау</span><i class="n"></i>Қадағалау жоқ</td><td><span class="m">Қолданылуы</span>Үлгісі сыналған түр, тип</td></tr>
<tr class="g1"><td><b><span>Схема</span>2</b></td><td><span class="m">Үлгіні сынау</span><i class="y"></i>Түрдің, типтің өкілді үлгісі</td><td><span class="m">Өндіріс процесі</span><i class="n"></i></td><td><span class="m">Менеджмент жүйесі</span><i class="n"></i></td><td><span class="m">Қадағалау</span><i class="y"></i>Үлгілер <em>нарықтан</em> алынып сыналады</td><td><span class="m">Қолданылуы</span>Ең көбі 5 жыл</td></tr>
<tr class="g1"><td><b><span>Схема</span>3</b></td><td><span class="m">Үлгіні сынау</span><i class="y"></i>Түрдің, типтің өкілді үлгісі</td><td><span class="m">Өндіріс процесі</span><i class="y"></i></td><td><span class="m">Менеджмент жүйесі</span><i class="n"></i></td><td><span class="m">Қадағалау</span><i class="y"></i>Үлгілер <em>өндіріс орнында</em> алынып сыналады + өндіріс процесін бағалау</td><td><span class="m">Қолданылуы</span>Ең көбі 5 жыл</td></tr>
<tr class="g1"><td><b><span>Схема</span>4</b></td><td><span class="m">Үлгіні сынау</span><i class="y"></i>Түрдің, типтің өкілді үлгісі</td><td><span class="m">Өндіріс процесі</span><i class="y"></i></td><td><span class="m">Менеджмент жүйесі</span><i class="n"></i></td><td><span class="m">Қадағалау</span><i class="y"></i>Үлгілер <em>өндіріс орнында, нарықта немесе екеуінде де</em> алынып сыналады + өндіріс процесін бағалау</td><td><span class="m">Қолданылуы</span>Ең көбі 5 жыл</td></tr>
<tr class="g1"><td><b><span>Схема</span>5</b></td><td><span class="m">Үлгіні сынау</span><i class="y"></i>Түрдің, типтің өкілді үлгісі</td><td colspan="2" class="or"><span class="m">Бағалау</span><i class="y"></i>Өндіріс процесі <u>немесе</u> менеджмент жүйесі</td><td class="gs"><span class="m">Қадағалау</span><i class="y"></i>Үлгілер <em>өндіріс орнында, нарықта немесе екеуінде де</em> алынып сыналады + алғашқыдай бағалау</td><td><span class="m">Қолданылуы</span>Ең көбі 5 жыл</td></tr>
<tr class="g2"><td><b><span>Схема</span>6</b><small class="no-hi">Жоғары тәуекелді тауарларға қолданылмайды</small></td><td><span class="m">Үлгіні сынау</span><i class="n"></i></td><td><span class="m">Өндіріс процесі</span><i class="n"></i></td><td><span class="m">Менеджмент жүйесі</span><i class="y"></i></td><td><span class="m">Қадағалау</span><i class="y"></i>Менеджмент жүйесін бағалау, 12 айда кемінде 1 рет</td><td><span class="m">Қолданылуы</span>Ең көбі 5 жыл</td></tr>
<tr class="g3"><td><b><span>Схема</span>7</b></td><td><span class="m">Үлгіні сынау</span><i class="y"></i>Партияны білдіретін, кездейсоқ алынған үлгі</td><td><span class="m">Өндіріс процесі</span><i class="n"></i></td><td><span class="m">Менеджмент жүйесі</span><i class="n"></i></td><td><span class="m">Қадағалау</span><i class="n"></i>Қадағалау жоқ</td><td><span class="m">Қолданылуы</span>Тек нақты тауар партиясына</td></tr>
<tr class="g3"><td><b><span>Схема</span>8</b></td><td><span class="m">Үлгіні сынау</span><i class="y"></i>Барлық өнімді сынау немесе сараптау</td><td><span class="m">Өндіріс процесі</span><i class="n"></i></td><td><span class="m">Менеджмент жүйесі</span><i class="n"></i></td><td><span class="m">Қадағалау</span><i class="n"></i>Қадағалау жоқ</td><td><span class="m">Қолданылуы</span>Тек әр жеке өнімге</td></tr>
</tbody>
</table>
<div class="vn-freq">
<b>Қадағалау жиілігі (2–5-схемалар)</b>
<div><span class="hi">Жоғары тәуекел</span>12 айда кемінде 1 рет</div>
<div><span class="mid">Орташа тәуекел</span>Алғашқысы 12 айдан кешіктірілмей, кейінгілері 24 айда кемінде 1 рет</div>
<div><span class="lo">Төмен тәуекел</span>Сертификаттау органы мен кәсіпорынның келісімі бойынша</div>
</div>
<p class="vn-src">Негіздеме: 14/2026/TT-BKHCN Циркулярының 5, 6-баптары және II қосымшасы.</p>
</div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'kk' AND CHAR_LENGTH(CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END) = 13113;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w vn-cr-hero">
<div>
<div class="cl-k">CR сәйкестік белгісі</div>
<h2 class="cl-h">CR белгісі дегеніміз не?</h2>
<p class="cl-intro">CR сәйкестік белгісі өнімнің, тауардың қолданылатын техникалық регламентке (QCVN) сәйкестігі бағаланғанын көрсетеді. Міндетті бақылау тізбесіне енгізілген өнімдер үшін CR белгісін салу — өнімді нарыққа шығармас бұрын міндетті түрде орындалатын кезең.</p>
<p class="vn-sub"><b>Ескерту:</b> CR белгісі дербес «сертификат» емес, ол өнімнің белгіленген тәртіппен сәйкестікті бағалаудың барлық кезеңінен өткенін білдіретін белгі. CR белгісін дұрыс салу үшін кәсіпорын мыналарды анықтауы қажет:</p>
<div class="vn-chips"><span>Өнімге қолданылатын QCVN</span><span>Сәйкестікті бағалау схемасы (сертификаттау немесе өзін-өзі бағалау)</span><span>Сәйкестікті жариялау рәсімі</span><span>Тиісті салалық реттеу талаптары</span></div>
</div>
<span class="cl-cr-big vn-cr-logo"></span>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Қолданылу аясы</div>
<h3 class="vn-h3">Кәсіпорын CR-ға қашан назар аударуы керек?</h3>
<div class="vn-when">
<div><span class="cl-ico cl-ico-doc"></span>Өнім қолданыстағы QCVN немесе жергілікті техникалық регламенттің қолданылу аясына кіреді.</div>
<div><span class="cl-ico cl-ico-shield"></span>Салалық нормаларға сәйкес өнімге сәйкестікті сертификаттау, сәйкестікті жариялау немесе сапаны тексеру талап етіледі.</div>
<div><span class="cl-ico cl-ico-chart"></span>Өнім орташа немесе жоғары тәуекел тобына жатады және тиісті бақылау шараларына жатады.</div>
<div><span class="cl-ico cl-ico-ship"></span>Кәсіпорын өнімді Вьетнам нарығында айналымға шығару үшін ел ішінде өндіреді немесе импорттайды.</div>
</div>
<p class="vn-link"><a href="/kk/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self" rel="noopener noreferrer">Мақаланы оқу: 01.07.2026 бастап орташа және жоғары тәуекелді тауарлар ›</a></p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">Пішіні және көрсетілуі</div>
<h3 class="vn-h3">CR белгісі қалай көрсетіледі?</h3>
<div class="vn-shape">
<figure><img src="/uploads/mu2bp70s-9b918d187b52.png" alt="Сәйкестік белгісінің негізгі пішіні мен өлшемдері" /><figcaption>14/2026/TT-BKHCN Циркулярының I қосымшасы бойынша негізгі пішіні мен өлшемдері: H = 1,5a; h = 0,5H; C = 7,5H</figcaption></figure>
<ol class="vn-rules">
<li><b>Дұрыс пішін мен пропорция</b>Үлкейтуге немесе кішірейтуге болады, бірақ негізгі өлшемдердің пропорциясы сақталып, жай көзбен анық көрінуі тиіс.</li>
<li><b>Дұрыс орын</b>Тікелей өнімге, қаптамаға, тауар жапсырмасына немесе техникалық құжаттамаға.</li>
<li><b>Көрнекі, берік</b>Көрнекі, оңай оқылатын жерде; оңай өшірілмейтін және алынып, қайта жапсырылмайтындай.</li>
<li><b>Бір түсті</b>Бір түсте жобаланып, көрсетіледі, оңай танылады.</li>
<li><b>Бірнеше QCVN</b>Бірнеше регламентке жататын өнім белгіні тиісті регламенттердің барлығына сәйкес болғанда ғана пайдалана алады.</li>
<li><b>Электрондық жапсырма</b>Белгі электрондық жапсырмада көрсетіледі; бұл жағдайда жоғарыдағы орын мен беріктік талаптары міндетті емес.</li>
</ol>
</div>
<p class="vn-src">Негіздеме: 14/2026/TT-BKHCN Циркулярының 4-бабының 2-тармағы және I қосымшасы.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Тәртіп</div>
<h3 class="vn-h3">Сәйкестікті қамтамасыз етудің жалпы тәртібі</h3>
<p class="vn-sub">CR белгісі — сәйкестікті сертификаттау тәртібінің 7-қадамы. <a href="/kk/certification/vietnam/vietnam-lotrinh" target="_self" rel="noopener noreferrer">Әр қадам туралы толығырақ ›</a></p>
<ol class="vn-road vn-road-sm">
<li><b>Өнімді сәйкестендіру</b></li>
<li><b>QCVN мен нормативтік актілерді салыстыру</b></li>
<li><b>Тәуекел деңгейі мен схеманы анықтау</b></li>
<li><b>Сынау, бағалау</b></li>
<li><b>Сәйкестікті сертификаттау немесе өзін-өзі бағалау</b></li>
<li><b>Сәйкестікті жариялауды тіркеу</b></li>
<li class="cr"><b>CR белгісін салу және таңбалау</b></li>
<li><b>Сәйкестікті сақтау</b></li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="vn-cta"><p><b>Өніміңізге CR қажет екеніне сенімді емессіз бе?</b> Әр өнім үшін QCVN-ды, бағалау схемасын және жариялау рәсімін дұрыс анықтау әрдайым оңай емес. CERINS кәсіпорындарға қолданылатын талаптарды талдауға және белгіленген тәртіппен сертификаттау және сәйкестікті жариялау құжаттарын дайындауға көмектеседі, осылайша өнім уақытында айналымға шығуға дайын болады. Өніміңіз бойынша нақты көмек алу үшін CERINS-ке хабарласыңыз.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-cr' AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">Техникалық регламентке сәйкестікті сертификаттау</div>
<h2 class="cl-h">Сәйкестікті сертификаттау тәртібі: QCVN-ды анықтаудан CR белгісін пайдалануға дейін</h2>
<p class="cl-intro">Төмендегі схема кәсіпорынға әдеттегі кезеңдерді — қолданылатын QCVN аясын анықтаудан бастап CR белгісін пайдалануға және сертификаттаудан кейін сәйкестікті сақтауға дейін — көрсетуге көмектеседі. Техникалық регламенттің қолданылу аясына кіретін өнімдер үшін сәйкестікті жариялау міндетті.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">1-қадам</div>
<h3 class="vn-h3">Стандарттарға немесе техникалық регламентке сәйкестікті сертификаттау қашан қажет?</h3>
<p class="vn-sub">Сұрақтарға кезекпен жауап беріңіз. Жауап «Жоқ» болса, оң жақтағы тармаққа өтіңіз.</p>
<ol class="vn-gate">
<li><span class="q">Өнімге QCVN, жергілікті техникалық регламент немесе салалық нормативтік акт қолданыла ма?</span><span class="go">Иә</span><span class="x"><em>Жоқ</em>Заңнама, шарт немесе тұтынушы стандартты не сертификаттауды талап ете ме? → <a href="/kk/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self" rel="noopener noreferrer">Стандарттарға сәйкестік</a>; егер жоқ болса: сертификаттау әзірге міндетті емес, стандартты ерікті түрде қолдануға болады</span></li>
<li><span class="q">Өнім регламенттің қолданылу аясына дәл кіре ме?</span><span class="go">Иә</span><span class="x"><em>Жоқ</em>Қолданылатын QCVN жоқ жағдай ретінде қаралады (1-сұрақтың «Жоқ» тармағы)</span></li>
<li><span class="q">Өнім сәйкестікті жариялаудан босатылатын жағдайларға жата ма?</span><span class="go">Жоқ</span><span class="x"><em>Иә</em>Басқа бақылау шаралары: тиісті салалық сапа талаптарын орындау</span></li>
<li><span class="q">Нормалар үшінші тараптың сертификаттауын талап ете ме?</span><span class="go">Иә</span><span class="x"><em>Жоқ</em>Өзін-өзі бағалау немесе танылған нәтижелерді пайдалану, содан кейін сәйкестікті жариялауды тіркеу</span></li>
<li class="end"><span class="q">QCVN белгілеген схема бойынша сынау және сәйкестікті сертификаттау → сәйкестікті жариялауды тіркеу → CR белгісін салу, таңбалау, нарыққа шығару</span></li>
</ol>
<p class="vn-warn">Тек HS кодына сүйеніп қорытынды жасамаңыз. Сипаттаманы, құрылымды, функцияларды, қолданылу мақсатын, QCVN аясын және салалық нормативтік актілерді бірге қарау қажет.</p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">2-қадам</div>
<h3 class="vn-h3">Сәйкестікті қамтамасыз ету тәртібі</h3>
<ol class="vn-road">
<li><b>Өнімді сәйкестендіру</b>Тауар атауы, модель, құрылымы, техникалық сипаттамалары, қолданылуы және пайдаланушылар</li>
<li><b>QCVN мен нормативтік актілерді салыстыру</b>QCVN, өнімдер тізбесі, HS коды және тиісті салалық нормалар</li>
<li><b>Тәуекел деңгейі мен схеманы анықтау</b>QCVN немесе салалық акт бойынша сәйкестікті бағалау тетігі</li>
<li><b>Сынау, бағалау</b>Схема талап етсе, сынау, өндіріс процесін немесе менеджмент жүйесін бағалау</li>
<li><b>Сәйкестікті сертификаттау немесе өзін-өзі бағалау</b>QCVN немесе салалық акт рұқсат еткен тетік бойынша</li>
<li><b>Сәйкестікті жариялауды тіркеу</b>Стандарттар, метрология және сапа жөніндегі ұлттық дерекқорда</li>
<li class="cr"><b>CR белгісін салу және таңбалау</b>Барлық шарттар орындалғаннан кейін ғана</li>
<li><b>Сәйкестікті сақтау</b>Қолданылу мерзімі ішінде сапаны бақылау, қадағалау, құжаттарды сақтау және өзгерістерді өңдеу</li>
</ol>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">Жариялау негізі</div>
<h3 class="vn-h3">Сәйкестікті жариялау қандай нәтижеге негізделеді?</h3>
<div class="vn-basis">
<div><b>a</b>Тағайындалған сертификаттау органының сәйкестік сертификаты</div>
<div><b>b</b>Аккредиттелген сертификаттау органының сәйкестік сертификаты</div>
<div><b>c</b>Аккредиттелген немесе тағайындалған сынақ зертханасының сынақ нәтижелері негізінде кәсіпорынның өзін-өзі бағалауы</div>
<div><b>d</b>Танылған халықаралық, өңірлік, шетелдік ұйымның сәйкестікті бағалау нәтижелері</div>
</div>
<p class="vn-src">Негіз өнімнің тәуекел деңгейіне қарай қолданылады (14/2026/TT-BKHCN Циркулярының 11-бабының 2-тармағы).</p>
</div></div>

<div class="cl-sec"><div class="cl-w vn-two">
<div>
<div class="cl-k">Құжаттар</div>
<h3 class="vn-h3">Әдетте дайындалатын құжаттар</h3>
<ul class="vn-check">
<li>Кәсіпорын мен өндірушінің заңды ақпараты.</li>
<li>Каталог, өнім стандарттары, сызбалар немесе техникалық сипаттама.</li>
<li>Модель/түр туралы ақпарат және өнім ауқымы.</li>
<li>Өнім жапсырмасы және тауарда көрсетілетін ақпарат.</li>
<li>Өндіріс процесі немесе менеджмент жүйесі туралы құжаттар (бағалау схемасы талап етсе).</li>
<li>Сынақ үлгілері және тиісті сынақ/сертификаттау нәтижелері (болса).</li>
</ul>
</div>
<div>
<div class="cl-k">Ескерту</div>
<h3 class="vn-h3">Үш маңызды ескерту</h3>
<ol class="vn-note">
<li><b>Тек HS кодына сүйенбеңіз.</b>Тиісті QCVN-дың қолданылу аясы мен ерекшеліктерін мұқият зерттеу қажет.</li>
<li><b>Сынақ нәтижелері жеткіліксіз болуы мүмкін.</b>Кейбір бағалау схемалары өндіріс процесін немесе менеджмент жүйесін тексеруді де талап етеді.</li>
<li><b>Шарттар орындалмайынша CR белгісін салмаңыз.</b>Оны тек сертификаттау/жариялау аяқталып, тиісті талаптар орындалғаннан кейін пайдаланыңыз.</li>
</ol>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>Құжаттарыңыздың толық екеніне немесе схеманың дұрыс таңдалғанына сенімді емессіз бе? CERINS QCVN аясын тексеруге, құжаттарды дайындауға көмектеседі және сертификаттаудың әр кезеңінде кәсіпорынмен бірге болады. Көмек алу үшін CERINS-ке хабарласыңыз.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh' AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">Стандарттарға сәйкестікті сертификаттау</div>
<h2 class="cl-h">Стандарттарға сәйкестікті сертификаттау және жариялау тәртібі</h2>
<p class="cl-intro">Стандарттарға сәйкестік кәсіпорынға өнімнің таңдалған стандартқа сай екенін дәлелдеуге мүмкіндік береді. Стандарттарға сәйкестікті жариялау, әдетте, ерікті болып табылады.</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">1-кезең</div>
<h3 class="vn-h3">Стандарттарға сәйкестікті сертификаттау</h3>
<ol class="vn-loop">
<li><b>Өнімді және қолданылатын стандартты анықтау</b>Аясы • Түрі/типі • Стандарт</li>
<li><b>Сертификаттау схемасын таңдау</b>Сипаттамалар • Өндіріс • Тәуекел деңгейі</li>
<li><b>Сертификаттауға өтінім беру</b>Заңды құжаттар және техникалық құжаттама</li>
<li><b>Үлгі алу, сынау және бағалау</b>Үлгі • Сынақ • Процесс • Менеджмент жүйесі</li>
<li><b>Қарау және сертификат беру</b>Стандартқа сәйкестік • Сәйкессіздіктерді жою</li>
<li><b>Сертификатты қадағалау және сақтау</b>Қолданылу мерзімі ішінде сәйкестікті сақтау</li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">2-кезең</div>
<h3 class="vn-h3">Стандарттарға сәйкестікті жариялау</h3>
<div class="vn-decl">
<div class="src"><span><b>A</b>Стандарттарға сәйкестік сертификаты</span><span><b>B</b>Өзін-өзі бағалау нәтижелері</span></div>
<ol>
<li><b><span>1-қадам · </span>Стандарттарға сәйкестікті жариялау хабарламасын дайындау</b>Қолданылатын стандартты және жарияланатын өнім туралы ақпаратты нақты анықтау</li>
<li><b><span>2-қадам · </span>Ұлттық дерекқорда хабарлау</b>Растау нөмірін алу; жүйе мүмкіндік бермесе, тікелей немесе пошта арқылы тапсыру</li>
</ol>
<div class="end">Құжаттарды сақтау<br />Бақылауды жүргізу<br />Өзгеріс болса, қайта жариялау</div>
</div>
<div class="vn-mark-note">
<b>Белгіні пайдалану туралы ескерту</b>
<p>Егер стандарттарға сәйкестікті жариялау өзін-өзі бағалау нәтижелеріне негізделсе, кәсіпорын сертификаттау органының стандарттарға сәйкестік белгісін <strong>пайдалана алмайды</strong>.</p>
<p>1-схема бойынша стандарттарға сәйкестікті сертификаттау белгісі берілмейді (14/2026/TT-BKHCN Циркулярының 6-бабының 10-тармағы).</p>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>Стандарттарға сәйкестікті жариялау үшін не таңдау керек екенін білмейсіз бе — сертификаттау ма, әлде өзін-өзі бағалау ма? CERINS ережелерде көзделген жариялау тетіктері туралы ақпарат береді және белгіленген тәртіппен жариялау құжаттарын дайындауға көмектеседі. Көмек алу үшін CERINS-ке хабарласыңыз.</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh-hopchuan' AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS的优势</div><h2>越南技术法规与标准合规认证。<b>CERINS提供一站式支持。</b></h2></div>
<ul>
<li>CERINS胡志明市办事处直接为越南客户提供支持。</li>
<li>紧跟新的法律框架：我们持续更新最新的法律规定及内部电子查询系统，从而快速响应客户的需求。</li>
<li>多市场经验、多语种支持——已熟悉CE、CCC、EAC等认证的出口企业，在将货物引入越南时可获得统一的一站式对接。</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS服务</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>技术法规符合性认证</b><p>协助国内生产和进口产品准备QCVN符合性认证与声明资料，采用正确的评定方式。</p><a class="cl-more" href="/zh/certification/vietnam/vietnam-lotrinh" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>标准符合性认证</b><p>在企业需要或法规引用时，协助准备TCVN/企业标准符合性认证与声明资料。</p><a class="cl-more" href="/zh/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CR合规标志</b><p>依据第14/2026/TT-BKHCN号通知附录I，就CR标志的使用条件和程序、形状及标示位置提供指引。</p><a class="cl-more" href="/zh/certification/vietnam/vietnam-cr" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>与各主管部委的手续</b><p>协助准备并跟进提交给各专业管理机关的文件。</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>进口许可支持</b><p>协助准备专项检验和进口许可资料。</p></div>
<div><span class="cl-ico cl-ico-train"></span><b>合规培训</b><p>就新法律框架下的认证、符合性声明及标签要求为企业提供培训。</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>认证<b>流程</b></h2>
<ol class="cl-tags">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>确定要求</b><p>审查产品，确定适用的QCVN、主管部委以及目录中的风险等级。</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">02</span><b>准备文件与检测</b><p>与获认可的认证机构合作办理产品认证手续。</p></li>
<li><span class="cl-ico cl-ico-gov"></span><span class="n">03</span><b>声明</b><p>协助在电子门户网站上进行标准/技术法规符合性声明</p></li>
<li><span class="cl-ico cl-ico-ship"></span><span class="n">04</span><b>清关与维护</b><p>协助办理专项检验和清关手续，指导加贴CR标志和标签；认证后的监督和档案更新。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">法规</div>
<p class="cl-lead">自2026年1月1日起，产品和货物质量管理按照新的法律框架运行。这是自2007年《产品和货物质量法》以来最大的一次变革。</p>
<h3>按风险等级管理</h3>
<div class="cl-risk">
<div class="lo"><b>低风险</b><em>自我声明适用标准</em>企业主动声明适用标准（TCVN/TCCS）并承担责任；国家主要通过事后检查和市场监督进行管理。</div>
<div class="mid"><b>中风险</b><em>自我声明 + 自我评估或认证</em>必须自我声明适用标准；同时进行自我评估（如符合条件）或由获认可的认证机构进行QCVN符合性认证，然后在流通前作符合性声明。</div>
<div class="hi"><b>高风险</b><em>强制由指定第三方认证</em>自我声明适用标准 + 必须由指定认证机构进行QCVN符合性认证。进口货物还须按照第37/2026号议定第83条接受进口国家质量检验。</div>
</div><p><a class="cl-more" href="/zh/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self">阅读文章：2026年7月1日起的中等风险和高风险货物 ›</a></p>
<h3>更多参考</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>法律框架</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>标准符合性与技术法规符合性的区别</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>产品由哪个部委管理？</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>文件</th><th>时间</th><th>主要内容</th></tr></thead><tbody>
<tr><td>第78/2025/QH15号法律<br>修订《产品和货物质量法》</td><td>国会于2025年6月18日通过，2026年1月1日起生效</td><td>转向基于风险等级的管理；废止2007年法律的大量规定；加重企业责任：反馈受理体系、损害赔偿、质量数据更新、配合溯源。</td></tr>
<tr><td>第22/2026/ND-CP号议定</td><td>2026年1月16日</td><td>《标准与技术法规法》实施指南：QCVN/QCĐP、TCVN的制定、颁布、接收和适用程序；合规标志的声明与使用；按新风险管理机制开展的认证及标准、技术法规符合性声明活动。</td></tr>
<tr><td>第37/2026/ND-CP号议定</td><td>2026年1月23日</td><td>法律实施指南：风险分类、商品标签、专项检验；进口货物合规认证程序按风险等级分为两条路径。</td></tr>
<tr><td>第14/2026/TT-BKHCN号通知</td><td>2026年4月9日</td><td>全新的标准符合性和技术法规符合性认证框架：08种合格评定方式；CR标志的形状；在国家标准、计量、质量数据库上登记声明。</td></tr>
<tr><td>各部委通知<br>规定中风险、高风险产品和货物目录</td><td>2026年</td><td>各主管部委（科技部、工贸部、卫生部、建设部等）发布其管理范围内的中风险和高风险产品及货物目录，并附相应的质量管理要求——这是企业确定每种产品法律义务的直接依据。</td></tr>
</tbody></table></div>
<div class="post-content">
<p>企业的大多数错误源于混淆这两个概念，导致选错QCVN、选错主管部委或手续不全。</p>
<table class="tbl"><thead><tr><th>标准符合性（TCVN / 企业标准）</th><th>技术法规符合性（QCVN / QCĐP）</th></tr></thead><tbody><tr>
<td><ul><li>证明产品符合标准——TCVN或企业标准（TCCS）</li><li>原则上为自愿性，除非专业法规将其引用为强制要求</li><li>国内生产企业通常在需要建立市场信任或应合作方要求时进行标准符合性声明</li><li>结果：标准符合性声明（如经第三方机构则另有标准符合性证书）</li></ul></td>
<td><ul><li>证明产品符合技术法规——QCVN（国家级）或QCĐP（地方级）</li><li>技术法规对其适用范围内的产品始终具有强制性</li><li>许多进口产品必须在清关前作符合性声明，同时接受进口货物国家质量检验</li><li>已作符合性声明的产品在流通前加贴CR标志</li></ul></td>
</tr></tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>主管部委</th><th>典型产品类别</th></tr></thead><tbody>
<tr><td>科技部（MOST）</td><td>机械设备、建筑材料、头盔、电线电缆、温度计、家用器具、电信设备……</td></tr>
<tr><td>工贸部（MOIT）</td><td>石油燃料、液化石油气及燃气设备、涂料、化学品、建筑用钢、纺织服装、太阳能发电……</td></tr>
<tr><td>卫生部（MOH）</td><td>医疗器械、化妆品、饮料、保健产品……</td></tr>
<tr><td>建设部（MOC）</td><td>建筑材料、建筑工程用产品（QCVN 16:2023/BXD等）；交通工具、零部件……</td></tr>
<tr><td>农业与环境部（MAE）</td><td>肥料、植物保护药品；矿产、矿山开采设备……</td></tr>
<tr><td>公安部（MPS）</td><td>消防、灭火及救援设备；烟花……</td></tr>
</tbody></table>
<p>一种产品可能同时受多个部委管理（例如家用电器：科技部的电气安全QCVN + 工贸部的能效/化学品要求）。确定正确的QCVN和主管部委是最重要的一步——这一错误导致大多数申请被退回或清关延误。</p>
</div>
</div>
</div>
</div></div>
<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">合格评定方式</div>
<h3 class="vn-h3">8种合格评定方式</h3>
<div class="vn-pt-wrap">
<p class="vn-pt-lead">每种产品适用的方式由相应QCVN或专业法规规定，并须在证书上注明。</p>
<div class="vn-pt-legend"><span class="g1">按产品型号、类别</span><span class="g2">按管理体系</span><span class="g3">按批次或单件产品</span></div>
<table class="vn-pt">
<thead><tr><th>方式</th><th>样品测试</th><th>生产过程评估</th><th>管理体系评估</th><th>认证后监督</th><th>证书效力</th></tr></thead>
<tbody>
<tr class="g1"><td><b><span>方式</span>1</b><small class="no-hi">不适用于高风险货物</small></td><td><span class="m">样品测试</span><i class="y"></i>型号、类别代表性样品</td><td><span class="m">生产过程</span><i class="n"></i></td><td><span class="m">管理体系</span><i class="n"></i></td><td><span class="m">监督</span><i class="n"></i>无监督</td><td><span class="m">效力</span>已抽样测试的型号、类别</td></tr>
<tr class="g1"><td><b><span>方式</span>2</b></td><td><span class="m">样品测试</span><i class="y"></i>型号、类别代表性样品</td><td><span class="m">生产过程</span><i class="n"></i></td><td><span class="m">管理体系</span><i class="n"></i></td><td><span class="m">监督</span><i class="y"></i>测试<em>在市场上</em>抽取的样品</td><td><span class="m">效力</span>最长5年</td></tr>
<tr class="g1"><td><b><span>方式</span>3</b></td><td><span class="m">样品测试</span><i class="y"></i>型号、类别代表性样品</td><td><span class="m">生产过程</span><i class="y"></i></td><td><span class="m">管理体系</span><i class="n"></i></td><td><span class="m">监督</span><i class="y"></i>测试<em>在生产现场</em>抽取的样品 + 生产过程评估</td><td><span class="m">效力</span>最长5年</td></tr>
<tr class="g1"><td><b><span>方式</span>4</b></td><td><span class="m">样品测试</span><i class="y"></i>型号、类别代表性样品</td><td><span class="m">生产过程</span><i class="y"></i></td><td><span class="m">管理体系</span><i class="n"></i></td><td><span class="m">监督</span><i class="y"></i>测试<em>在生产现场、市场或两者同时</em>抽取的样品 + 生产过程评估</td><td><span class="m">效力</span>最长5年</td></tr>
<tr class="g1"><td><b><span>方式</span>5</b></td><td><span class="m">样品测试</span><i class="y"></i>型号、类别代表性样品</td><td colspan="2" class="or"><span class="m">评估</span><i class="y"></i>生产过程<u>或</u>管理体系</td><td class="gs"><span class="m">监督</span><i class="y"></i>测试<em>在生产现场、市场或两者同时</em>抽取的样品 + 与初次相同的评估</td><td><span class="m">效力</span>最长5年</td></tr>
<tr class="g2"><td><b><span>方式</span>6</b><small class="no-hi">不适用于高风险货物</small></td><td><span class="m">样品测试</span><i class="n"></i></td><td><span class="m">生产过程</span><i class="n"></i></td><td><span class="m">管理体系</span><i class="y"></i></td><td><span class="m">监督</span><i class="y"></i>评估管理体系，每次间隔不超过12个月</td><td><span class="m">效力</span>最长5年</td></tr>
<tr class="g3"><td><b><span>方式</span>7</b></td><td><span class="m">样品测试</span><i class="y"></i>随机抽取、代表批次的样品</td><td><span class="m">生产过程</span><i class="n"></i></td><td><span class="m">管理体系</span><i class="n"></i></td><td><span class="m">监督</span><i class="n"></i>无监督</td><td><span class="m">效力</span>仅限特定批次货物</td></tr>
<tr class="g3"><td><b><span>方式</span>8</b></td><td><span class="m">样品测试</span><i class="y"></i>对全部产品进行测试或检验</td><td><span class="m">生产过程</span><i class="n"></i></td><td><span class="m">管理体系</span><i class="n"></i></td><td><span class="m">监督</span><i class="n"></i>无监督</td><td><span class="m">效力</span>仅限每件单件产品</td></tr>
</tbody>
</table>
<div class="vn-freq">
<b>监督频次（方式2–5）</b>
<div><span class="hi">高风险</span>每次间隔不超过12个月</div>
<div><span class="mid">中风险</span>首次不超过12个月，之后每次间隔不超过24个月</div>
<div><span class="lo">低风险</span>由认证机构与企业协商确定</div>
</div>
<p class="vn-src">依据：第14/2026/TT-BKHCN号通知第5条、第6条及附录II。</p>
</div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'zh' AND CHAR_LENGTH(CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END) = 6753;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w vn-cr-hero">
<div>
<div class="cl-k">CR合规标志</div>
<h2 class="cl-h">什么是CR标志？</h2>
<p class="cl-intro">CR合规标志表示产品、货物已通过适用技术法规（QCVN）的合规评估。对于列入强制管理目录的产品，加贴CR标志是投放市场前必须完成的步骤。</p>
<p class="vn-sub"><b>注意：</b>CR标志并非独立的“证书”，而是表明产品已按规定完成全部合规评估步骤的标识。为正确加贴CR标志，企业需要确定：</p>
<div class="vn-chips"><span>适用于产品的QCVN</span><span>合规评估方式（认证或自我评估）</span><span>合规公布程序</span><span>相关行业管理要求</span></div>
</div>
<span class="cl-cr-big vn-cr-logo"></span>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">适用范围</div>
<h3 class="vn-h3">企业何时需要关注CR？</h3>
<div class="vn-when">
<div><span class="cl-ico cl-ico-doc"></span>产品属于现行QCVN或地方技术法规的管辖范围。</div>
<div><span class="cl-ico cl-ico-shield"></span>根据行业规定，产品须进行合规认证、合规公布或质量检验。</div>
<div><span class="cl-ico cl-ico-chart"></span>产品属于中高风险类别，须接受相应的管理措施。</div>
<div><span class="cl-ico cl-ico-ship"></span>企业在越南国内生产或进口产品并在越南市场流通。</div>
</div>
<p class="vn-link"><a href="/zh/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self" rel="noopener noreferrer">阅读文章：2026年7月1日起的中等风险和高风险货物 ›</a></p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">形状与标示方式</div>
<h3 class="vn-h3">CR标志如何标示？</h3>
<div class="vn-shape">
<figure><img src="/uploads/mu2bp70s-9b918d187b52.png" alt="合规标志的形状和基本尺寸" /><figcaption>形状和基本尺寸依据第14/2026/TT-BKHCN号通知附录I：H = 1.5a；h = 0.5H；C = 7.5H</figcaption></figure>
<ol class="vn-rules">
<li><b>形状、比例正确</b>可放大或缩小，但须保持基本尺寸比例，并可用肉眼识别。</li>
<li><b>位置正确</b>直接标示在产品、包装、商品标签或技术文件上。</li>
<li><b>醒目、耐久</b>置于醒目、易读的位置；不易擦除，且不能揭下后重新粘贴。</li>
<li><b>单一颜色</b>采用同一种颜色设计和标示，便于识别。</li>
<li><b>多项QCVN</b>受多项技术法规约束的产品，须符合所有相应技术法规后方可使用标志。</li>
<li><b>电子标签</b>标志显示在电子标签中；此时上述位置和耐久性要求不作强制。</li>
</ol>
</div>
<p class="vn-src">依据：第14/2026/TT-BKHCN号通知第4条第2款及附录I。</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">路线图</div>
<h3 class="vn-h3">总体合规路线图</h3>
<p class="vn-sub">CR标志是合规认证路线图中的第7步。<a href="/zh/certification/vietnam/vietnam-lotrinh" target="_self" rel="noopener noreferrer">查看各步骤详情 ›</a></p>
<ol class="vn-road vn-road-sm">
<li><b>识别产品</b></li>
<li><b>对照QCVN及管理文件</b></li>
<li><b>确定风险等级和评定方式</b></li>
<li><b>测试、评估</b></li>
<li><b>合规认证或自我评估</b></li>
<li><b>登记合规公布</b></li>
<li class="cr"><b>加贴CR标志及标签</b></li>
<li><b>保持合规</b></li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="vn-cta"><p><b>不确定您的产品是否需要CR？</b>为每种产品准确确定适用的QCVN、评估方式及公布程序并非易事。CERINS协助企业审查适用要求并按规定准备认证及合规公布档案，帮助产品按时进入流通。欢迎联系CERINS，获取针对您产品的具体支持。</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-cr' AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">合规认证</div>
<h2 class="cl-h">合规认证路线图：从确定QCVN到使用CR标志</h2>
<p class="cl-intro">以下路线图帮助企业了解常见步骤——从确定适用的QCVN范围，到使用CR标志及认证后保持合规。对于属于技术法规管辖范围的产品，合规公布是强制性的。</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">第1步</div>
<h3 class="vn-h3">企业何时需要标准符合性认证或合规认证？</h3>
<p class="vn-sub">依次回答每个问题。如为“否”，请看右侧分支。</p>
<ol class="vn-gate">
<li><span class="q">是否有适用于该产品的QCVN、地方技术法规或专业法规？</span><span class="go">是</span><span class="x"><em>否</em>法律、合同或客户是否有标准或认证要求？→ <a href="/zh/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self" rel="noopener noreferrer">标准符合性</a>；如无：暂不强制认证，可自愿采用标准</span></li>
<li><span class="q">产品是否确切属于该技术法规的管辖范围？</span><span class="go">是</span><span class="x"><em>否</em>按无适用QCVN的情形处理（第1题的“否”分支）</span></li>
<li><span class="q">产品是否属于免于合规公布的情形？</span><span class="go">否</span><span class="x"><em>是</em>其他管理措施：执行相应的专业质量要求</span></li>
<li><span class="q">法规是否要求由第三方认证？</span><span class="go">是</span><span class="x"><em>否</em>自我评估或使用获承认的结果，然后登记合规公布</span></li>
<li class="end"><span class="q">按QCVN规定的方式进行测试和合规认证 → 登记合规公布 → 加贴CR标志、标签，投放市场</span></li>
</ol>
<p class="vn-warn">不能仅凭HS编码下结论。须同时考虑产品描述、结构、功能、用途、QCVN范围及专业管理文件。</p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">第2步</div>
<h3 class="vn-h3">合规路线图</h3>
<ol class="vn-road">
<li><b>识别产品</b>品名、型号、结构、技术参数、用途及使用对象</li>
<li><b>对照QCVN及管理文件</b>QCVN、产品目录、HS编码及相关专业规定</li>
<li><b>确定风险等级和评定方式</b>按QCVN或专业法规确定合格评定机制</li>
<li><b>测试、评估</b>测试；评定方式要求时，评估生产过程或管理体系</li>
<li><b>合规认证或自我评估</b>按QCVN或专业法规允许的机制</li>
<li><b>登记合规公布</b>在国家标准、计量、质量数据库上</li>
<li class="cr"><b>加贴CR标志及标签</b>仅在完全满足条件后进行</li>
<li><b>保持合规</b>在有效期内进行质量控制、监督、档案保存及变更处理</li>
</ol>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">公布依据</div>
<h3 class="vn-h3">合规公布基于哪些结果？</h3>
<div class="vn-basis">
<div><b>a</b>指定认证机构的合规认证</div>
<div><b>b</b>获认可认证机构的合规认证</div>
<div><b>c</b>企业自我评估，以获认可或指定测试机构的测试结果为基础</div>
<div><b>d</b>获承认的国际、区域、外国机构的合格评定结果</div>
</div>
<p class="vn-src">适用何种依据取决于产品的风险等级（第14/2026/TT-BKHCN号通知第11条第2款）。</p>
</div></div>

<div class="cl-sec"><div class="cl-w vn-two">
<div>
<div class="cl-k">资料</div>
<h3 class="vn-h3">通常需要准备的资料</h3>
<ul class="vn-check">
<li>企业及制造商的法律信息。</li>
<li>产品目录、产品标准、图纸或技术说明。</li>
<li>型号/类型信息及产品范围。</li>
<li>产品标签及拟在货物上标示的信息。</li>
<li>生产过程或管理体系相关文件（评估方式要求时）。</li>
<li>测试样品及相关测试/认证结果（如有）。</li>
</ul>
</div>
<div>
<div class="cl-k">注意</div>
<h3 class="vn-h3">三项重要注意事项</h3>
<ol class="vn-note">
<li><b>不要仅依赖HS编码。</b>需仔细查阅相应QCVN的适用范围及排除情形。</li>
<li><b>测试结果未必足够。</b>部分评估方式还要求评估生产过程或管理体系。</li>
<li><b>未满足条件前不得加贴CR标志。</b>只有在完成认证/公布及相关要求后方可使用。</li>
</ol>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>不确定您的资料是否齐全或评估方式是否正确？CERINS协助审查QCVN范围、准备资料，并在认证路线图的每个步骤中与企业同行。欢迎联系CERINS获取支持。</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh' AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">标准符合性认证</div>
<h2 class="cl-h">标准符合性认证及公布路线图</h2>
<p class="cl-intro">标准符合性帮助企业证明产品符合所选标准。原则上，标准符合性公布为自愿性质。</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">第1阶段</div>
<h3 class="vn-h3">标准符合性认证</h3>
<ol class="vn-loop">
<li><b>确定产品及适用标准</b>范围 • 型号/类别 • 标准</li>
<li><b>选择认证方式</b>特性 • 生产 • 风险等级</li>
<li><b>申请认证</b>法律资料及技术文件</li>
<li><b>抽样、测试和评估</b>样品 • 测试 • 过程 • 管理体系</li>
<li><b>审查并颁发证书</b>符合标准 • 处理不符合项</li>
<li><b>监督并保持认证</b>在有效期内保持符合性</li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">第2阶段</div>
<h3 class="vn-h3">标准符合性公布</h3>
<div class="vn-decl">
<div class="src"><span><b>A</b>标准符合性证书</span><span><b>B</b>自我评估结果</span></div>
<ol>
<li><b><span>第1步 · </span>编制标准符合性公布通知</b>明确适用标准及需公布的产品信息</li>
<li><b><span>第2步 · </span>在国家数据库上通报</b>获取确认编号；系统无法受理时，可直接或通过邮寄提交</li>
</ol>
<div class="end">保存档案<br />保持控制<br />发生变更时重新公布</div>
</div>
<div class="vn-mark-note">
<b>标志使用注意事项</b>
<p>如基于自我评估结果进行标准符合性公布，企业<strong>不得</strong>使用认证机构的标准符合性标志。</p>
<p>方式1不颁发标准符合性认证标志（第14/2026/TT-BKHCN号通知第6条第10款）。</p>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>不确定应通过认证还是自我评估来进行标准符合性公布？CERINS提供法规规定的公布机制相关信息，并协助企业按规定完成公布资料。欢迎联系CERINS获取支持。</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh-hopchuan' AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINSが選ばれる理由</div><h2>ベトナムにおける技術規則・規格への適合性認証。<b>CERINSがワンストップで支援します。</b></h2></div>
<ul>
<li>ホーチミン市のCERINS事務所が、ベトナムのお客様を直接サポートします。</li>
<li>新しい法的枠組みに精通：最新の法令を常に把握し、社内の電子検索システムを更新しているため、お客様のご要望に迅速に対応できます。</li>
<li>多市場での経験と多言語サポート — CE、CCC、EACなどに慣れた輸出企業は、ベトナムへ製品を輸入する際も一つの窓口で一貫した対応を受けられます。</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINSのサービス</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>適合性認証（技術規則）</b><p>国内生産品および輸入品のQCVN適合性認証・適合性公表の書類準備を、正しい評価方式に基づき支援します。</p><a class="cl-more" href="/ja/certification/vietnam/vietnam-lotrinh" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>適合性認証（規格）</b><p>企業が必要とする場合や法令で引用される場合に、TCVN／企業規格への適合性認証・公表の書類準備を支援します。</p><a class="cl-more" href="/ja/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CRマーク</b><p>通達14/2026/TT-BKHCN付録Iに基づくCRマークの使用条件・手続き、形状および表示位置について案内します。</p><a class="cl-more" href="/ja/certification/vietnam/vietnam-cr" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>各専門省庁での手続き</b><p>専門管理機関への提出書類の準備と進捗管理を支援します。</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>輸入許可の取得支援</b><p>専門検査および輸入許可の書類準備を支援します。</p></div>
<div><span class="cl-ico cl-ico-train"></span><b>コンプライアンス研修</b><p>新しい法的枠組みにおける認証、適合性公表、表示要件について企業向けに研修を行います。</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>認証<b>プロセス</b></h2>
<ol class="cl-tags">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>要件の特定</b><p>製品を確認し、リストに基づいて適用されるQCVN、管轄省庁、リスクレベルを特定します。</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">02</span><b>書類準備と試験</b><p>認定を受けた認証機関と連携し、製品認証の手続きを進めます。</p></li>
<li><span class="cl-ico cl-ico-gov"></span><span class="n">03</span><b>公表</b><p>電子ポータルでの規格／技術規則への適合性公表を支援します。</p></li>
<li><span class="cl-ico cl-ico-ship"></span><span class="n">04</span><b>通関と維持管理</b><p>専門検査と通関手続きを支援し、CRマークの表示とラベリングを案内します。認証後の監視と書類の更新も行います。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">規制</div>
<p class="cl-lead">2026年1月1日より、製品・商品の品質管理は新しい法的枠組みのもとで運用されています。これは2007年の製品・商品品質法以来、最大の変革です。</p>
<h3>リスクに基づく管理</h3>
<div class="cl-risk">
<div class="lo"><b>低リスク</b><em>適用規格の自己公表</em>企業が適用規格（TCVN/TCCS）を自ら公表し責任を負います。国は主に事後検査と市場監視によって管理します。</div>
<div class="mid"><b>中リスク</b><em>自己公表＋自己評価または認証</em>適用規格を自己公表したうえで、自己評価（条件を満たす場合）を行うか、認定認証機関によるQCVN適合性認証を受け、流通前に適合性を公表する必要があります。</div>
<div class="hi"><b>高リスク</b><em>指定第三者による認証が必須</em>適用規格の自己公表＋指定認証機関によるQCVN適合性認証が必須です。輸入品は、政令37/2026第83条に基づき輸入時の国家品質検査も受けます。</div>
</div><p><a class="cl-more" href="/ja/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self">記事を読む：2026年7月1日からの中リスク・高リスク商品 ›</a></p>
<h3>参考情報</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>法的枠組み</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>規格への適合と技術規則への適合の違い</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>製品を管轄する省庁は？</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>文書</th><th>日付</th><th>主な内容</th></tr></thead><tbody>
<tr><td>法律第78/2025/QH15号<br>製品・商品品質法の改正</td><td>2025年6月18日国会可決、2026年1月1日施行</td><td>リスクに基づく管理への移行；2007年法の多くの規定を廃止；企業の責任強化：フィードバック受付体制、損害賠償、品質データの更新、トレーサビリティへの協力。</td></tr>
<tr><td>政令22/2026/ND-CP</td><td>2026年1月16日</td><td>標準・技術規則法の施行細則：QCVN/QCĐPおよびTCVNの策定・公布・受入れ・適用の手続き；適合マークの公表と使用；新しいリスク管理の仕組みに基づく認証活動および規格・技術規則への適合性公表。</td></tr>
<tr><td>政令37/2026/ND-CP</td><td>2026年1月23日</td><td>法律の施行細則：リスク分類、商品表示、専門検査；輸入品の適合性認証手続きをリスクレベルにより2つのルートに区分。</td></tr>
<tr><td>通達14/2026/TT-BKHCN</td><td>2026年4月9日</td><td>規格・技術規則への適合性認証の全く新しい枠組み：8つの適合性評価方式；適合マーク（CRマーク）の形状；標準・計量・品質に関する国家データベースへの公表登録。</td></tr>
<tr><td>各省庁の通達<br>中リスク・高リスクの製品・商品リスト</td><td>2026年</td><td>各専門省庁（科学技術省、商工省、保健省、建設省など）が所管分野の中リスク・高リスク製品・商品のリストと対応する品質管理要件を公布 — 製品ごとの企業の法的義務を判断する直接の根拠となります。</td></tr>
</tbody></table></div>
<div class="post-content">
<p>企業のミスの多くはこの2つの概念の混同から生じ、誤ったQCVNや管轄省庁の選択、手続きの漏れにつながります。</p>
<table class="tbl"><thead><tr><th>規格への適合（TCVN／企業規格）</th><th>技術規則への適合（QCVN／QCĐP）</th></tr></thead><tbody><tr>
<td><ul><li>製品が規格（TCVNまたは企業規格TCCS）に適合していることを証明</li><li>原則として任意。ただし専門法令で義務として引用される場合を除く</li><li>国内メーカーは市場の信頼確保や取引先の要請により規格適合を公表することが多い</li><li>結果：規格適合公表書（第三者機関を通じた場合は規格適合認証書も）</li></ul></td>
<td><ul><li>製品が技術規則（国家QCVNまたは地方QCĐP）に適合していることを証明</li><li>技術規則は適用範囲内の製品に対して常に義務</li><li>多くの輸入品は通関前に適合性を公表し、輸入品の国家品質検査も受ける必要がある</li><li>適合性を公表した製品は流通前にCRマークを表示</li></ul></td>
</tr></tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>専門管轄省庁</th><th>代表的な製品群</th></tr></thead><tbody>
<tr><td>科学技術省</td><td>機械・設備、建設資材、ヘルメット、電線・ケーブル、温度計、家庭用品、通信機器など</td></tr>
<tr><td>商工省</td><td>石油・燃料、LPG・ガス機器、塗料、化学品、建設用鋼材、繊維・衣料、太陽光発電など</td></tr>
<tr><td>保健省</td><td>医療機器、化粧品、飲料、健康食品など</td></tr>
<tr><td>建設省</td><td>建設資材、建設工事で使用される製品（QCVN 16:2023/BXDなど）；車両、部品など</td></tr>
<tr><td>農業環境省</td><td>肥料、農薬；鉱山設備など</td></tr>
<tr><td>公安省</td><td>防火・消火・救助用機材；花火など</td></tr>
</tbody></table>
<p>一つの製品が複数の省庁の管理を同時に受けることがあります（例：家庭用電気製品 — 科学技術省の電気安全QCVN＋商工省のエネルギー／化学物質要件）。正しいQCVNと管轄省庁を特定することが最も重要なステップであり、ここでの誤りが書類差し戻しや通関遅延の主な原因となります。</p>
</div>
</div>
</div>
</div></div>
<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">評価方式</div>
<h3 class="vn-h3">8つの適合性評価方式</h3>
<div class="vn-pt-wrap">
<p class="vn-pt-lead">各製品に適用される方式は、該当するQCVNまたは専門法令で定められ、認証書に具体的に記載する必要があります。</p>
<div class="vn-pt-legend"><span class="g1">製品の型式・種類ごと</span><span class="g2">マネジメントシステムによる</span><span class="g3">ロットまたは個々の製品ごと</span></div>
<table class="vn-pt">
<thead><tr><th>方式</th><th>サンプル試験</th><th>生産工程の評価</th><th>マネジメントシステムの評価</th><th>認証後の監視</th><th>認証の有効性</th></tr></thead>
<tbody>
<tr class="g1"><td><b><span>方式</span>1</b><small class="no-hi">高リスク品には適用不可</small></td><td><span class="m">サンプル試験</span><i class="y"></i>型式・種類の代表サンプル</td><td><span class="m">生産工程</span><i class="n"></i></td><td><span class="m">マネジメントシステム</span><i class="n"></i></td><td><span class="m">監視</span><i class="n"></i>監視なし</td><td><span class="m">有効性</span>サンプルを採取して試験した型式・種類</td></tr>
<tr class="g1"><td><b><span>方式</span>2</b></td><td><span class="m">サンプル試験</span><i class="y"></i>型式・種類の代表サンプル</td><td><span class="m">生産工程</span><i class="n"></i></td><td><span class="m">マネジメントシステム</span><i class="n"></i></td><td><span class="m">監視</span><i class="y"></i><em>市場で</em>採取したサンプルの試験</td><td><span class="m">有効性</span>最長5年</td></tr>
<tr class="g1"><td><b><span>方式</span>3</b></td><td><span class="m">サンプル試験</span><i class="y"></i>型式・種類の代表サンプル</td><td><span class="m">生産工程</span><i class="y"></i></td><td><span class="m">マネジメントシステム</span><i class="n"></i></td><td><span class="m">監視</span><i class="y"></i><em>生産現場で</em>採取したサンプルの試験＋生産工程の評価</td><td><span class="m">有効性</span>最長5年</td></tr>
<tr class="g1"><td><b><span>方式</span>4</b></td><td><span class="m">サンプル試験</span><i class="y"></i>型式・種類の代表サンプル</td><td><span class="m">生産工程</span><i class="y"></i></td><td><span class="m">マネジメントシステム</span><i class="n"></i></td><td><span class="m">監視</span><i class="y"></i><em>生産現場、市場またはその両方で</em>採取したサンプルの試験＋生産工程の評価</td><td><span class="m">有効性</span>最長5年</td></tr>
<tr class="g1"><td><b><span>方式</span>5</b></td><td><span class="m">サンプル試験</span><i class="y"></i>型式・種類の代表サンプル</td><td colspan="2" class="or"><span class="m">評価</span><i class="y"></i>生産工程<u>または</u>マネジメントシステム</td><td class="gs"><span class="m">監視</span><i class="y"></i><em>生産現場、市場またはその両方で</em>採取したサンプルの試験＋初回と同様の評価</td><td><span class="m">有効性</span>最長5年</td></tr>
<tr class="g2"><td><b><span>方式</span>6</b><small class="no-hi">高リスク品には適用不可</small></td><td><span class="m">サンプル試験</span><i class="n"></i></td><td><span class="m">生産工程</span><i class="n"></i></td><td><span class="m">マネジメントシステム</span><i class="y"></i></td><td><span class="m">監視</span><i class="y"></i>マネジメントシステムの評価（12か月に1回以内）</td><td><span class="m">有効性</span>最長5年</td></tr>
<tr class="g3"><td><b><span>方式</span>7</b></td><td><span class="m">サンプル試験</span><i class="y"></i>ロットを代表する無作為抽出サンプル</td><td><span class="m">生産工程</span><i class="n"></i></td><td><span class="m">マネジメントシステム</span><i class="n"></i></td><td><span class="m">監視</span><i class="n"></i>監視なし</td><td><span class="m">有効性</span>当該ロットのみ</td></tr>
<tr class="g3"><td><b><span>方式</span>8</b></td><td><span class="m">サンプル試験</span><i class="y"></i>製品の全数試験または検査</td><td><span class="m">生産工程</span><i class="n"></i></td><td><span class="m">マネジメントシステム</span><i class="n"></i></td><td><span class="m">監視</span><i class="n"></i>監視なし</td><td><span class="m">有効性</span>個々の製品のみ</td></tr>
</tbody>
</table>
<div class="vn-freq">
<b>監視の頻度（方式2～5）</b>
<div><span class="hi">高リスク</span>12か月に1回以内</div>
<div><span class="mid">中リスク</span>初回は12か月以内、2回目以降は24か月に1回以内</div>
<div><span class="lo">低リスク</span>認証機関と企業との合意による</div>
</div>
<p class="vn-src">根拠：通達14/2026/TT-BKHCN第5条、第6条および付録II。</p>
</div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam' AND p.parent_id IS NULL AND pt.locale = 'ja' AND CHAR_LENGTH(CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END) = 7293;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w vn-cr-hero">
<div>
<div class="cl-k">CR適合マーク</div>
<h2 class="cl-h">CRマークとは？</h2>
<p class="cl-intro">CR適合マークは、製品・商品が適用される技術規則（QCVN）への適合性評価を受けたことを示す表示です。義務的管理品目に該当する製品の場合、CRマークの貼付は市場に出す前に必ず完了しなければならない手続きです。</p>
<p class="vn-sub"><b>注意：</b>CRマークは独立した「認証書」ではなく、製品が規定に従った適合性評価の手続きをすべて完了したことを示す表示です。CRマークを正しく貼付するために、企業は次の事項を確認する必要があります。</p>
<div class="vn-chips"><span>製品に適用されるQCVN</span><span>適合性評価方式（認証または自己評価）</span><span>適合性公表の手続き</span><span>関連する分野別の管理要件</span></div>
</div>
<span class="cl-cr-big vn-cr-logo"></span>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">対象</div>
<h3 class="vn-h3">企業はどのような場合にCRに注意すべきですか？</h3>
<div class="vn-when">
<div><span class="cl-ico cl-ico-doc"></span>製品が現行のQCVNまたは地方技術規則の適用範囲に含まれる場合。</div>
<div><span class="cl-ico cl-ico-shield"></span>分野別規定により、適合性認証、適合性公表または品質検査が求められる場合。</div>
<div><span class="cl-ico cl-ico-chart"></span>製品が中・高リスク群に属し、相応の管理措置の対象となる場合。</div>
<div><span class="cl-ico cl-ico-ship"></span>企業がベトナム市場で流通させるために国内生産または輸入する場合。</div>
</div>
<p class="vn-link"><a href="/ja/news/hang-rui-ro-trung-binh-rui-ro-cao-2026" target="_self" rel="noopener noreferrer">記事を読む：2026年7月1日からの中リスク・高リスク商品 ›</a></p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">形状と表示方法</div>
<h3 class="vn-h3">CRマークはどのように表示しますか？</h3>
<div class="vn-shape">
<figure><img src="/uploads/mu2bp70s-9b918d187b52.png" alt="適合マークの基本的な形状と寸法" /><figcaption>通達14/2026/TT-BKHCN付録Iに基づく基本的な形状と寸法：H = 1.5a、h = 0.5H、C = 7.5H</figcaption></figure>
<ol class="vn-rules">
<li><b>正しい形状と比率</b>拡大・縮小は可能ですが、基本寸法の比率を保ち、肉眼で識別できる必要があります。</li>
<li><b>正しい表示位置</b>製品、包装、商品ラベルまたは技術文書に直接表示します。</li>
<li><b>見やすく、消えにくい</b>見やすく読みやすい位置に表示し、容易に消えず、はがして貼り直せないものとします。</li>
<li><b>単色</b>単色で設計・表示し、識別しやすくします。</li>
<li><b>複数のQCVN</b>複数の技術規則の対象となる製品は、該当するすべての技術規則に適合した場合にのみマークを使用できます。</li>
<li><b>電子ラベル</b>電子ラベル上にマークを表示できます。その場合、上記の位置と耐久性の要件は必須ではありません。</li>
</ol>
</div>
<p class="vn-src">根拠：通達14/2026/TT-BKHCN第4条第2項および付録I。</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">ロードマップ</div>
<h3 class="vn-h3">全体的なコンプライアンスのロードマップ</h3>
<p class="vn-sub">CRマークは適合性認証ロードマップのステップ7です。<a href="/ja/certification/vietnam/vietnam-lotrinh" target="_self" rel="noopener noreferrer">各ステップの詳細を見る ›</a></p>
<ol class="vn-road vn-road-sm">
<li><b>製品の特定</b></li>
<li><b>QCVNと管理文書の照合</b></li>
<li><b>リスクレベルと方式の特定</b></li>
<li><b>試験・評価</b></li>
<li><b>適合性認証または自己評価</b></li>
<li><b>適合性公表の登録</b></li>
<li class="cr"><b>CRマークの貼付と表示</b></li>
<li><b>適合性の維持</b></li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="vn-cta"><p><b>自社製品にCRが必要か分からない場合は？</b>製品ごとに適切なQCVN、評価方式および公表手続きを正しく判断することは、必ずしも簡単ではありません。CERINSは適用要件の確認と規定に沿った認証および適合性公表書類の準備を支援し、製品を予定どおりに流通できるようサポートします。製品ごとの具体的なサポートはCERINSまでお問い合わせください。</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-cr' AND pt.locale = 'ja';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">適合性認証</div>
<h2 class="cl-h">適合性認証のロードマップ：QCVNの特定からCRマークの使用まで</h2>
<p class="cl-intro">以下のロードマップは、適用QCVNの範囲の特定からCRマークの使用、認証後の適合性維持まで、一般的なステップを企業が把握できるようにまとめたものです。適合性公表は、技術規則の適用範囲に含まれる製品に対して義務付けられています。</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">ステップ1</div>
<h3 class="vn-h3">企業はどのような場合に規格・技術規則への適合性認証が必要ですか？</h3>
<p class="vn-sub">質問に順番に答えてください。「いいえ」の場合は右側の分岐に進みます。</p>
<ol class="vn-gate">
<li><span class="q">製品に適用されるQCVN、地方技術規則または専門法令がありますか？</span><span class="go">はい</span><span class="x"><em>いいえ</em>法令、契約または顧客から規格や認証が求められていますか？ → <a href="/ja/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self" rel="noopener noreferrer">規格適合</a>；求められていない場合：認証は義務ではなく、任意で規格を適用できます</span></li>
<li><span class="q">製品は技術規則の適用範囲に正確に該当しますか？</span><span class="go">はい</span><span class="x"><em>いいえ</em>適用されるQCVNがない場合として検討します（質問1の「いいえ」の分岐）</span></li>
<li><span class="q">製品は適合性公表の免除対象に該当しますか？</span><span class="go">いいえ</span><span class="x"><em>はい</em>その他の管理措置：該当する分野別の品質要件を満たします</span></li>
<li><span class="q">規定で第三者による認証が求められていますか？</span><span class="go">はい</span><span class="x"><em>いいえ</em>自己評価または承認された結果を利用し、適合性公表を登録します</span></li>
<li class="end"><span class="q">QCVNが定める方式で試験および適合性認証 → 適合性公表の登録 → CRマークの貼付・表示、市場への出荷</span></li>
</ol>
<p class="vn-warn">HSコードだけで判断しないでください。製品の説明、構造、機能、使用目的、QCVNの適用範囲および専門管理文書を併せて確認する必要があります。</p>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">ステップ2</div>
<h3 class="vn-h3">コンプライアンスのロードマップ</h3>
<ol class="vn-road">
<li><b>製品の特定</b>品名、モデル、構造、技術仕様、用途および使用者</li>
<li><b>QCVNと管理文書の照合</b>QCVN、製品リスト、HSコードおよび関連する分野別規定</li>
<li><b>リスクレベルと方式の特定</b>QCVNまたは専門法令に基づく適合性評価の仕組み</li>
<li><b>試験・評価</b>試験、および方式で求められる場合は生産工程またはマネジメントシステムの評価</li>
<li><b>適合性認証または自己評価</b>QCVNまたは専門法令で認められた仕組みに従う</li>
<li><b>適合性公表の登録</b>標準・計量・品質に関する国家データベース上で</li>
<li class="cr"><b>CRマークの貼付と表示</b>条件をすべて満たした後にのみ実施</li>
<li><b>適合性の維持</b>有効期間中の品質管理、監視、記録の保管および変更への対応</li>
</ol>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">公表の根拠</div>
<h3 class="vn-h3">適合性公表はどの結果に基づきますか？</h3>
<div class="vn-basis">
<div><b>a</b>指定認証機関による適合性認証</div>
<div><b>b</b>認定認証機関による適合性認証</div>
<div><b>c</b>認定または指定を受けた試験機関の試験結果に基づく企業の自己評価</div>
<div><b>d</b>承認された国際・地域・外国の機関による適合性評価結果</div>
</div>
<p class="vn-src">適用される根拠は製品のリスクレベルによって異なります（通達14/2026/TT-BKHCN第11条第2項）。</p>
</div></div>

<div class="cl-sec"><div class="cl-w vn-two">
<div>
<div class="cl-k">書類</div>
<h3 class="vn-h3">一般的に準備が必要な書類</h3>
<ul class="vn-check">
<li>企業および製造者の法的情報。</li>
<li>カタログ、製品規格、図面または技術説明書。</li>
<li>モデル／型式の情報および製品の範囲。</li>
<li>製品ラベルおよび商品に表示する予定の情報。</li>
<li>生産工程またはマネジメントシステムに関する文書（評価方式で求められる場合）。</li>
<li>試験用サンプルおよび関連する試験／認証結果（ある場合）。</li>
</ul>
</div>
<div>
<div class="cl-k">注意点</div>
<h3 class="vn-h3">3つの重要な注意点</h3>
<ol class="vn-note">
<li><b>HSコードだけに頼らないでください。</b>該当するQCVNの適用範囲と除外対象をよく確認する必要があります。</li>
<li><b>試験結果だけでは不十分な場合があります。</b>評価方式によっては、生産工程またはマネジメントシステムの評価も求められます。</li>
<li><b>条件を満たす前にCRマークを貼付しないでください。</b>認証／公表および関連要件を完了した後にのみ使用してください。</li>
</ol>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>書類が十分か、評価方式が正しいか不安ですか？CERINSはQCVNの範囲確認と書類準備を支援し、認証ロードマップの各ステップに寄り添います。サポートが必要な場合はCERINSまでお問い合わせください。</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh' AND pt.locale = 'ja';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<div class="cl-sec vn-top"><div class="cl-w">
<div class="cl-k">規格適合性の認証</div>
<h2 class="cl-h">規格適合性の認証および公表のロードマップ</h2>
<p class="cl-intro">規格適合は、製品が選択した規格に適合していることを企業が証明するのに役立ちます。規格適合性の公表は、原則として任意です。</p>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="cl-k">段階1</div>
<h3 class="vn-h3">規格適合性の認証</h3>
<ol class="vn-loop">
<li><b>製品と適用規格の特定</b>範囲 • 型式／種類 • 規格</li>
<li><b>認証方式の選択</b>特性 • 生産 • リスクレベル</li>
<li><b>認証の申請</b>法的書類および技術文書</li>
<li><b>サンプリング、試験および評価</b>サンプル • 試験 • 工程 • マネジメントシステム</li>
<li><b>審査および認証書の発行</b>規格への適合 • 不適合事項への対応</li>
<li><b>監視と認証の維持</b>有効期間中の適合性の維持</li>
</ol>
</div></div>

<div class="cl-sec"><div class="cl-w">
<div class="cl-k">段階2</div>
<h3 class="vn-h3">規格適合性の公表</h3>
<div class="vn-decl">
<div class="src"><span><b>A</b>規格適合認証書</span><span><b>B</b>自己評価の結果</span></div>
<ol>
<li><b><span>ステップ1・</span>規格適合性公表の通知書の作成</b>適用規格と公表する製品の情報を明確にします</li>
<li><b><span>ステップ2・</span>国家データベースでの通知</b>確認番号を取得します。システムが対応していない場合は直接または郵送で提出します</li>
</ol>
<div class="end">記録の保管<br />管理の維持<br />変更時の再公表</div>
</div>
<div class="vn-mark-note">
<b>マーク使用に関する注意</b>
<p>自己評価の結果に基づいて規格適合性を公表する場合、企業は認証機関の規格適合マークを使用<strong>できません</strong>。</p>
<p>方式1については、規格適合認証マークは付与されません（通達14/2026/TT-BKHCN第6条第10項）。</p>
</div>
</div></div>

<div class="cl-sec vn-alt"><div class="cl-w">
<div class="vn-cta"><p>規格適合性の公表のために認証を受けるべきか、自己評価にすべきか迷っていますか？CERINSが規定上の公表方式に関する情報を提供し、規定に沿った公表書類の完成を支援します。サポートが必要な場合はCERINSまでお問い合わせください。</p></div>
</div></div>') WHERE p.template = 'certification' AND p.slug = 'vietnam-lotrinh-hopchuan' AND pt.locale = 'ja';
-- Kiem tra: moi dong landing = 1; trang vietnam co_ma_tran = 1, con_tab4 = 0
SELECT p.slug, pt.locale, (CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END LIKE '%cl-sec%') AS landing, (CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END LIKE '%vn-pt%') AS co_ma_tran, (CASE WHEN JSON_VALID(pt.content) AND JSON_TYPE(pt.content) = 'STRING' THEN JSON_UNQUOTE(pt.content) ELSE pt.content END LIKE '%id="tc4"%') AS con_tab4
  FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('vietnam', 'vietnam-cr', 'vietnam-lotrinh', 'vietnam-lotrinh-hopchuan') ORDER BY p.slug, pt.locale;
