-- 0075: Chung Nhan > Viet Nam (7 ngon ngu): 2 luu do kieu moi (the dau mau; ghim tron) + muc 'Dau CR Duoc The Hien Nhu The Nao?' (lay tu trang con Dau CR).
--   Nguon HTML: db/content/vietnam-<ngon ngu>.html
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0075_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL;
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
</div>
<h3>Quy Trình Chứng Nhận &amp; Công Bố Hợp Quy</h3>
<ol class="cl-pins">
<li><span class="cl-ico cl-ico-doc"></span><div class="bx"><b>Xác định QCVN</b>áp dụng đúng quy chuẩn, đúng bộ quản lý</div><span class="n">01</span></li>
<li><span class="cl-ico cl-ico-chart"></span><div class="bx"><b>Phân loại mức rủi ro</b>theo danh mục mới 2026</div><span class="n">02</span></li>
<li><span class="cl-ico cl-ico-shield"></span><div class="bx"><b>Chứng nhận sản phẩm</b></div><span class="n">03</span></li>
<li><span class="cl-ico cl-ico-gov"></span><div class="bx"><b>Công bố hợp quy</b>trên CSDL quốc gia</div><span class="n">04</span></li>
<li><span class="cl-ico cl-ico-mark"></span><div class="bx"><b>Gắn dấu CR &amp; lưu thông</b>giữ hồ sơ cho hậu kiểm</div><span class="n">05</span></li>
</ol>
<h3>Dấu CR Được Thể Hiện Như Thế Nào?</h3>
<div class="cl-rule cl-cr-rule"><span class="cl-cr-big" role="img" aria-label="CR"></span><div class="post-content"><ul><li>Có hình dạng và tỷ lệ theo mẫu quy định; có thể phóng to, thu nhỏ nhưng phải giữ đúng tỷ lệ và nhận biết được bằng mắt thường.</li><li>Thể hiện trên sản phẩm, bao bì, nhãn hàng hóa hoặc tài liệu kỹ thuật, tùy theo quy định áp dụng cho từng sản phẩm.</li><li>Đặt ở vị trí dễ thấy, dễ đọc, một màu thống nhất, dễ nhận biết.</li><li>Với nhãn điện tử, dấu CR được thể hiện trong nhãn điện tử theo quy định áp dụng.</li></ul></div></div>
<h3>Tra Cứu Thêm</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Khung pháp lý</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Phân biệt hợp chuẩn và hợp quy</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Một sản phẩm chịu quản lý của ai?</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-chart"></span>Phương thức đánh giá sự phù hợp (Thông tư 14/2026/TT-BKHCN)</label>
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
<div class="post-content">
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
</tbody></table>
<p><a class="cl-more" href="/vi/certification/vietnam/vietnm-cr-methods" target="_self">Xem Chi Tiết ›</a></p></div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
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
<div><span class="cl-ico cl-ico-shield"></span><b>Technical Regulation Conformity Certification</b><p>Advice on certification and declaration of conformity with QCVN for domestically manufactured and imported products, using the correct assessment method.</p><a class="cl-more" href="/en/certification/vietnam/vietnam-lotrinh" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Standard Conformity Certification</b><p>Advice on certification and declaration of conformity with TCVN / company standards when needed by the business or required by regulations.</p><a class="cl-more" href="/en/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CR Conformity Mark</b><p>Advice on the conditions and procedure for using the CR mark, its shape and placement under Annex I of Circular 14/2026/TT-BKHCN.</p><a class="cl-more" href="/en/certification/vietnam/vietnam-cr" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Procedures With Line Ministries</b><p>Support preparing and tracking dossiers with the specialized regulatory authorities.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>Import Licence Support</b><p>Advice on specialized inspection procedures and import licences.</p></div>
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
</div>
<h3>Certification &amp; Declaration of Conformity Process</h3>
<ol class="cl-pins">
<li><span class="cl-ico cl-ico-doc"></span><div class="bx"><b>Identify the applicable QCVN</b>the right regulation, the right ministry</div><span class="n">01</span></li>
<li><span class="cl-ico cl-ico-chart"></span><div class="bx"><b>Classify the risk level</b>per the new 2026 lists</div><span class="n">02</span></li>
<li><span class="cl-ico cl-ico-shield"></span><div class="bx"><b>Product certification</b></div><span class="n">03</span></li>
<li><span class="cl-ico cl-ico-gov"></span><div class="bx"><b>Declare conformity</b>on the national database</div><span class="n">04</span></li>
<li><span class="cl-ico cl-ico-mark"></span><div class="bx"><b>Affix the CR mark &amp; place on market</b>keep records for post-market inspection</div><span class="n">05</span></li>
</ol>
<h3>How Should the CR Mark Be Displayed?</h3>
<div class="cl-rule cl-cr-rule"><span class="cl-cr-big" role="img" aria-label="CR"></span><div class="post-content"><ul><li>Its shape and proportions must follow the prescribed design. It may be enlarged or reduced, provided that the proportions are maintained and the mark remains identifiable to the naked eye.</li><li>It must be displayed on the product, packaging, product label or technical documentation, depending on the regulations applicable to the product.</li><li>It must be placed in a visible, legible location, in a single uniform colour, and be easily identifiable.</li><li>For electronic labels, the CR mark must be displayed within the electronic label in accordance with the applicable regulations.</li></ul></div></div>
<h3>Further Reference</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Legal framework</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Standard conformity vs. technical regulation conformity</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Which ministry manages a product?</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-chart"></span>Conformity assessment methods (Circular 14/2026/TT-BKHCN)</label>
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
<div class="post-content">
<p>The method applied to each product is specified in the corresponding QCVN or sector-specific regulation and must be stated on the certificate.</p>
<table class="tbl"><thead><tr><th>Method</th><th>Assessment content</th></tr></thead><tbody>
<tr><td>Method 1</td><td>Testing of representative samples of the product type.</td></tr>
<tr><td>Method 2</td><td>Representative sample testing; surveillance by testing samples taken from the market.</td></tr>
<tr><td>Method 3</td><td>Representative sample testing; surveillance by testing samples taken at the production site.</td></tr>
<tr><td>Method 4</td><td>Representative sample testing; assessment and surveillance of the quality management system (QMS).</td></tr>
<tr><td>Method 5</td><td>Representative sample testing; assessment of the production process/QMS; surveillance of both production and market samples.</td></tr>
<tr><td>Method 6</td><td>Assessment of the quality management system (no type sample testing).</td></tr>
<tr><td>Method 7</td><td>Testing and assessment of each batch of products/goods.</td></tr>
<tr><td>Method 8</td><td>Testing and assessment of each individual product.</td></tr>
</tbody></table>
<p><a class="cl-more" href="/en/certification/vietnam/vietnm-cr-methods" target="_self">View Details ›</a></p></div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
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
<div><span class="cl-ico cl-ico-shield"></span><b>기술규정 적합성 인증</b><p>국내 생산품 및 수입품의 QCVN 적합성 인증 및 선언 자문, 올바른 평가 방식 적용.</p><a class="cl-more" href="/certification/vietnam/vietnam-lotrinh" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>표준 적합성 인증</b><p>기업이 필요하거나 법령에서 인용하는 경우 TCVN/사내표준 적합성 인증 및 선언 자문.</p><a class="cl-more" href="/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CR 적합성 마크</b><p>시행규칙 14/2026/TT-BKHCN 부록 I에 따른 CR 마크 사용 조건·절차, 형태 및 표시 위치 자문.</p><a class="cl-more" href="/certification/vietnam/vietnam-cr" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>전문 관리 부처 관련 절차</b><p>전문 관리 기관에 제출할 서류 준비 및 진행 상황 추적 지원.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>수입 허가 지원</b><p>전문 검사 절차 및 수입 허가 자문.</p></div>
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
</div>
<h3>적합성 인증 및 선언 절차</h3>
<ol class="cl-pins">
<li><span class="cl-ico cl-ico-doc"></span><div class="bx"><b>적용 QCVN 확인</b>올바른 규정, 올바른 관리 부처</div><span class="n">01</span></li>
<li><span class="cl-ico cl-ico-chart"></span><div class="bx"><b>위험도 분류</b>2026년 신규 목록 기준</div><span class="n">02</span></li>
<li><span class="cl-ico cl-ico-shield"></span><div class="bx"><b>제품 인증</b></div><span class="n">03</span></li>
<li><span class="cl-ico cl-ico-gov"></span><div class="bx"><b>적합성 선언</b>국가 데이터베이스에 등록</div><span class="n">04</span></li>
<li><span class="cl-ico cl-ico-mark"></span><div class="bx"><b>CR 마크 부착 및 유통</b>사후 검사를 위한 서류 보관</div><span class="n">05</span></li>
</ol>
<h3>CR 마크는 어떻게 표시하나요?</h3>
<div class="cl-rule cl-cr-rule"><span class="cl-cr-big" role="img" aria-label="CR"></span><div class="post-content"><ul><li>규정된 양식의 형태와 비율을 따르며, 확대·축소할 수 있으나 비율을 유지하고 육안으로 식별 가능해야 합니다.</li><li>제품별 적용 규정에 따라 제품, 포장, 상품 라벨 또는 기술 문서에 표시합니다.</li><li>잘 보이고 읽기 쉬운 위치에 단일 색상으로, 쉽게 식별할 수 있도록 표시합니다.</li><li>전자 라벨의 경우, 적용 규정에 따라 전자 라벨에 CR 마크를 표시합니다.</li></ul></div></div>
<h3>추가 참고 자료</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>법적 체계</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>표준 적합성과 기술규정 적합성의 구분</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>제품은 어느 부처가 관리하는가?</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-chart"></span>적합성평가 방식 (시행규칙 14/2026/TT-BKHCN)</label>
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
<div class="post-content">
<p>제품별 적용 방식은 해당 QCVN 또는 전문 법령에서 규정하며, 인증서에 명시되어야 합니다.</p>
<table class="tbl"><thead><tr><th>방식</th><th>평가 내용</th></tr></thead><tbody>
<tr><td>방식 1</td><td>제품 형식을 대표하는 샘플 시험.</td></tr>
<tr><td>방식 2</td><td>대표 샘플 시험; 시장에서 채취한 샘플 시험으로 사후관리.</td></tr>
<tr><td>방식 3</td><td>대표 샘플 시험; 생산 현장에서 채취한 샘플 시험으로 사후관리.</td></tr>
<tr><td>방식 4</td><td>대표 샘플 시험; 품질경영시스템(QMS) 평가 및 사후관리.</td></tr>
<tr><td>방식 5</td><td>대표 샘플 시험; 생산공정/QMS 평가; 생산 샘플과 시장 샘플 모두 사후관리.</td></tr>
<tr><td>방식 6</td><td>품질경영시스템 평가(형식 샘플 시험 없음).</td></tr>
<tr><td>방식 7</td><td>제품·상품 로트별 시험 및 평가.</td></tr>
<tr><td>방식 8</td><td>개별 단일 제품별 시험 및 평가.</td></tr>
</tbody></table>
<p><a class="cl-more" href="/certification/vietnam/vietnm-cr-methods" target="_self">자세히 보기 ›</a></p></div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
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
<div><span class="cl-ico cl-ico-shield"></span><b>技术法规符合性认证</b><p>为国内生产和进口产品提供QCVN符合性认证与声明咨询，采用正确的评定方式。</p><a class="cl-more" href="/zh/certification/vietnam/vietnam-lotrinh" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>标准符合性认证</b><p>在企业需要或法规引用时，提供TCVN/企业标准符合性认证与声明咨询。</p><a class="cl-more" href="/zh/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CR合规标志</b><p>依据第14/2026/TT-BKHCN号通知附录I，就CR标志的使用条件和程序、形状及标示位置提供咨询。</p><a class="cl-more" href="/zh/certification/vietnam/vietnam-cr" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>与各主管部委的手续</b><p>协助准备并跟进提交给各专业管理机关的文件。</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>进口许可支持</b><p>就专项检验手续和进口许可提供咨询。</p></div>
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
</div>
<h3>合规认证与声明流程</h3>
<ol class="cl-pins">
<li><span class="cl-ico cl-ico-doc"></span><div class="bx"><b>确定适用的QCVN</b>正确的法规、正确的主管部委</div><span class="n">01</span></li>
<li><span class="cl-ico cl-ico-chart"></span><div class="bx"><b>风险等级分类</b>依据2026年新目录</div><span class="n">02</span></li>
<li><span class="cl-ico cl-ico-shield"></span><div class="bx"><b>产品认证</b></div><span class="n">03</span></li>
<li><span class="cl-ico cl-ico-gov"></span><div class="bx"><b>符合性声明</b>在国家数据库上</div><span class="n">04</span></li>
<li><span class="cl-ico cl-ico-mark"></span><div class="bx"><b>加贴CR标志并流通</b>保存档案以备事后检查</div><span class="n">05</span></li>
</ol>
<h3>CR标志如何标示？</h3>
<div class="cl-rule cl-cr-rule"><span class="cl-cr-big" role="img" aria-label="CR"></span><div class="post-content"><ul><li>形状和比例须符合规定样式；可放大或缩小，但须保持比例并可用肉眼识别。</li><li>根据各产品适用的规定，标示在产品、包装、商品标签或技术文件上。</li><li>置于醒目、易读的位置，采用单一颜色，便于识别。</li><li>对于电子标签，CR标志按适用规定显示在电子标签中。</li></ul></div></div>
<h3>更多参考</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>法律框架</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>标准符合性与技术法规符合性的区别</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>产品由哪个部委管理？</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-chart"></span>合格评定方式（第14/2026/TT-BKHCN号通知）</label>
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
<div class="post-content">
<p>每种产品适用的方式由相应QCVN或专业法规规定，并须在证书上注明。</p>
<table class="tbl"><thead><tr><th>方式</th><th>评定内容</th></tr></thead><tbody>
<tr><td>方式1</td><td>对代表产品型号的样品进行检测。</td></tr>
<tr><td>方式2</td><td>代表样品检测；通过检测从市场抽取的样品进行监督。</td></tr>
<tr><td>方式3</td><td>代表样品检测；通过检测在生产场所抽取的样品进行监督。</td></tr>
<tr><td>方式4</td><td>代表样品检测；对质量管理体系（QMS）进行评定和监督。</td></tr>
<tr><td>方式5</td><td>代表样品检测；评定生产过程/QMS；同时监督生产样品和市场样品。</td></tr>
<tr><td>方式6</td><td>评定质量管理体系（不进行型式样品检测）。</td></tr>
<tr><td>方式7</td><td>按批次对产品、货物进行检测和评定。</td></tr>
<tr><td>方式8</td><td>对每件单一产品进行检测和评定。</td></tr>
</tbody></table>
<p><a class="cl-more" href="/zh/certification/vietnam/vietnm-cr-methods" target="_self">查看详情 ›</a></p></div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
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
<div><span class="cl-ico cl-ico-shield"></span><b>Сертификация соответствия</b><p>Консультации по сертификации и декларированию соответствия QCVN для продукции местного производства и импортных товаров с применением правильной схемы оценки.</p><a class="cl-more" href="/ru/certification/vietnam/vietnam-lotrinh" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Сертификация соответствия стандартам</b><p>Консультации по сертификации и декларированию соответствия TCVN / стандартам организации, когда это нужно предприятию или требуется нормативными актами.</p><a class="cl-more" href="/ru/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>Знак CR</b><p>Консультации по условиям и порядку использования знака CR, его форме и месту нанесения согласно Приложению I Циркуляра 14/2026/TT-BKHCN.</p><a class="cl-more" href="/ru/certification/vietnam/vietnam-cr" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Процедуры в отраслевых министерствах</b><p>Помощь в подготовке документов и отслеживании их рассмотрения в отраслевых регулирующих органах.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>Содействие в получении импортных лицензий</b><p>Консультации по процедурам специализированного контроля и импортным лицензиям.</p></div>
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
</div>
<h3>Процесс сертификации и декларирования соответствия</h3>
<ol class="cl-pins">
<li><span class="cl-ico cl-ico-doc"></span><div class="bx"><b>Определение применимого QCVN</b>правильный регламент, правильное министерство</div><span class="n">01</span></li>
<li><span class="cl-ico cl-ico-chart"></span><div class="bx"><b>Классификация уровня риска</b>по новым перечням 2026 года</div><span class="n">02</span></li>
<li><span class="cl-ico cl-ico-shield"></span><div class="bx"><b>Сертификация продукции</b></div><span class="n">03</span></li>
<li><span class="cl-ico cl-ico-gov"></span><div class="bx"><b>Декларирование соответствия</b>в национальной базе данных</div><span class="n">04</span></li>
<li><span class="cl-ico cl-ico-mark"></span><div class="bx"><b>Нанесение знака CR и выпуск в обращение</b>хранение документов для последующего контроля</div><span class="n">05</span></li>
</ol>
<h3>Как выглядит знак CR?</h3>
<div class="cl-rule cl-cr-rule"><span class="cl-cr-big" role="img" aria-label="CR"></span><div class="post-content"><ul><li>Имеет форму и пропорции согласно установленному образцу; может увеличиваться или уменьшаться с сохранением пропорций и должен быть различим невооружённым глазом.</li><li>Наносится на продукцию, упаковку, этикетку товара или техническую документацию в зависимости от требований, применимых к конкретной продукции.</li><li>Размещается на видном, легко читаемом месте, в одном цвете, легко узнаваем.</li><li>При использовании электронной этикетки знак CR отображается в электронной этикетке согласно применимым требованиям.</li></ul></div></div>
<h3>Дополнительная информация</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Правовая база</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Соответствие стандартам и соответствие техническим регламентам</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Какое министерство курирует продукцию?</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-chart"></span>Схемы оценки соответствия (Циркуляр 14/2026/TT-BKHCN)</label>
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
<div class="post-content">
<p>Схема для каждого продукта устанавливается соответствующим QCVN или отраслевым нормативным актом и должна быть указана в сертификате.</p>
<table class="tbl"><thead><tr><th>Схема</th><th>Содержание оценки</th></tr></thead><tbody>
<tr><td>Схема 1</td><td>Испытания репрезентативных образцов типа продукции.</td></tr>
<tr><td>Схема 2</td><td>Испытания репрезентативных образцов; надзор путём испытаний образцов, отобранных на рынке.</td></tr>
<tr><td>Схема 3</td><td>Испытания репрезентативных образцов; надзор путём испытаний образцов, отобранных на производстве.</td></tr>
<tr><td>Схема 4</td><td>Испытания репрезентативных образцов; оценка и надзор за системой менеджмента качества (СМК).</td></tr>
<tr><td>Схема 5</td><td>Испытания репрезентативных образцов; оценка производственного процесса/СМК; надзор за образцами с производства и с рынка.</td></tr>
<tr><td>Схема 6</td><td>Оценка системы менеджмента качества (без испытаний образцов типа).</td></tr>
<tr><td>Схема 7</td><td>Испытания и оценка каждой партии продукции/товаров.</td></tr>
<tr><td>Схема 8</td><td>Испытания и оценка каждого единичного изделия.</td></tr>
</tbody></table>
<p><a class="cl-more" href="/ru/certification/vietnam/vietnm-cr-methods" target="_self">Подробнее ›</a></p></div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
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
<div><span class="cl-ico cl-ico-shield"></span><b>Техникалық регламентке сәйкестікті сертификаттау</b><p>Отандық өндіріс өнімдері мен импорттық тауарлар үшін QCVN-ге сәйкестікті сертификаттау және жариялау бойынша дұрыс бағалау схемасын қолдана отырып кеңес беру.</p><a class="cl-more" href="/kk/certification/vietnam/vietnam-lotrinh" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Стандарттарға сәйкестікті сертификаттау</b><p>Кәсіпорынға қажет болғанда немесе нормативтік актілер талап еткенде TCVN / ұйым стандарттарына сәйкестікті сертификаттау және жариялау бойынша кеңес беру.</p><a class="cl-more" href="/kk/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CR белгісі</b><p>14/2026/TT-BKHCN Циркулярының I қосымшасына сәйкес CR белгісін пайдалану шарттары мен тәртібі, оның пішіні мен орналасуы бойынша кеңес беру.</p><a class="cl-more" href="/kk/certification/vietnam/vietnam-cr" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Салалық министрліктердегі рәсімдер</b><p>Салалық реттеуші органдарға құжаттарды дайындауға және олардың қаралуын қадағалауға көмек.</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>Импорттық лицензия алуға көмек</b><p>Мамандандырылған бақылау рәсімдері мен импорттық лицензиялар бойынша кеңес беру.</p></div>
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
</div>
<h3>Сәйкестікті сертификаттау және жариялау процесі</h3>
<ol class="cl-pins">
<li><span class="cl-ico cl-ico-doc"></span><div class="bx"><b>Қолданылатын QCVN анықтау</b>дұрыс регламент, дұрыс министрлік</div><span class="n">01</span></li>
<li><span class="cl-ico cl-ico-chart"></span><div class="bx"><b>Тәуекел деңгейін жіктеу</b>2026 жылғы жаңа тізбелер бойынша</div><span class="n">02</span></li>
<li><span class="cl-ico cl-ico-shield"></span><div class="bx"><b>Өнімді сертификаттау</b></div><span class="n">03</span></li>
<li><span class="cl-ico cl-ico-gov"></span><div class="bx"><b>Сәйкестікті жариялау</b>ұлттық дерекқорда</div><span class="n">04</span></li>
<li><span class="cl-ico cl-ico-mark"></span><div class="bx"><b>CR белгісін салу және айналымға шығару</b>кейінгі бақылау үшін құжаттарды сақтау</div><span class="n">05</span></li>
</ol>
<h3>CR белгісі қалай көрсетіледі?</h3>
<div class="cl-rule cl-cr-rule"><span class="cl-cr-big" role="img" aria-label="CR"></span><div class="post-content"><ul><li>Белгіленген үлгідегі пішін мен пропорцияға ие; үлкейтуге немесе кішірейтуге болады, бірақ пропорция сақталып, жай көзбен анық көрінуі тиіс.</li><li>Әр өнімге қолданылатын талаптарға байланысты өнімге, қаптамаға, тауар жапсырмасына немесе техникалық құжаттамаға салынады.</li><li>Көрнекі, оңай оқылатын жерде, бір түсте, оңай танылатындай орналастырылады.</li><li>Электрондық жапсырма жағдайында CR белгісі қолданылатын талаптарға сәйкес электрондық жапсырмада көрсетіледі.</li></ul></div></div>
<h3>Қосымша ақпарат</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Құқықтық база</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Стандарттарға сәйкестік пен техникалық регламенттерге сәйкестік</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Өнімді қай министрлік басқарады?</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-chart"></span>Сәйкестікті бағалау схемалары (14/2026/TT-BKHCN Циркуляры)</label>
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
<div class="post-content">
<p>Әр өнімге қолданылатын схема тиісті QCVN немесе салалық нормативтік актіде белгіленеді және сертификатта көрсетілуі тиіс.</p>
<table class="tbl"><thead><tr><th>Схема</th><th>Бағалау мазмұны</th></tr></thead><tbody>
<tr><td>1-схема</td><td>Өнім түрінің өкілді үлгілерін сынау.</td></tr>
<tr><td>2-схема</td><td>Өкілді үлгілерді сынау; нарықтан алынған үлгілерді сынау арқылы қадағалау.</td></tr>
<tr><td>3-схема</td><td>Өкілді үлгілерді сынау; өндіріс орнынан алынған үлгілерді сынау арқылы қадағалау.</td></tr>
<tr><td>4-схема</td><td>Өкілді үлгілерді сынау; сапа менеджменті жүйесін (СМЖ) бағалау және қадағалау.</td></tr>
<tr><td>5-схема</td><td>Өкілді үлгілерді сынау; өндіріс процесін/СМЖ бағалау; өндірістен және нарықтан алынған үлгілерді қадағалау.</td></tr>
<tr><td>6-схема</td><td>Сапа менеджменті жүйесін бағалау (түр үлгілерін сынаусыз).</td></tr>
<tr><td>7-схема</td><td>Өнімдер/тауарлардың әр партиясын сынау және бағалау.</td></tr>
<tr><td>8-схема</td><td>Әр жеке бұйымды сынау және бағалау.</td></tr>
</tbody></table>
<p><a class="cl-more" href="/kk/certification/vietnam/vietnm-cr-methods" target="_self">Толығырақ ›</a></p></div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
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
<div><span class="cl-ico cl-ico-shield"></span><b>適合性認証（技術規則）</b><p>国内生産品および輸入品のQCVN適合性認証・適合性公表について、正しい評価方式に基づき助言します。</p><a class="cl-more" href="/ja/certification/vietnam/vietnam-lotrinh" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>適合性認証（規格）</b><p>企業が必要とする場合や法令で引用される場合に、TCVN／企業規格への適合性認証・公表について助言します。</p><a class="cl-more" href="/ja/certification/vietnam/vietnam-lotrinh-hopchuan" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-mark"></span><b>CRマーク</b><p>通達14/2026/TT-BKHCN付録Iに基づくCRマークの使用条件・手続き、形状および表示位置について助言します。</p><a class="cl-more" href="/ja/certification/vietnam/vietnam-cr" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>各専門省庁での手続き</b><p>専門管理機関への提出書類の準備と進捗管理を支援します。</p></div>
<div><span class="cl-ico cl-ico-ship"></span><b>輸入許可の取得支援</b><p>専門検査の手続きおよび輸入許可について助言します。</p></div>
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
</div>
<h3>適合性認証および公表のプロセス</h3>
<ol class="cl-pins">
<li><span class="cl-ico cl-ico-doc"></span><div class="bx"><b>適用QCVNの特定</b>正しい規則、正しい管轄省庁</div><span class="n">01</span></li>
<li><span class="cl-ico cl-ico-chart"></span><div class="bx"><b>リスクレベルの分類</b>2026年の新リストに基づく</div><span class="n">02</span></li>
<li><span class="cl-ico cl-ico-shield"></span><div class="bx"><b>製品認証</b></div><span class="n">03</span></li>
<li><span class="cl-ico cl-ico-gov"></span><div class="bx"><b>適合性公表</b>国家データベース上で</div><span class="n">04</span></li>
<li><span class="cl-ico cl-ico-mark"></span><div class="bx"><b>CRマーク表示と流通</b>事後検査に備えて書類を保管</div><span class="n">05</span></li>
</ol>
<h3>CRマークはどのように表示しますか？</h3>
<div class="cl-rule cl-cr-rule"><span class="cl-cr-big" role="img" aria-label="CR"></span><div class="post-content"><ul><li>規定の様式どおりの形状と比率で表示します。拡大・縮小は可能ですが、比率を保ち、肉眼で識別できる必要があります。</li><li>製品ごとに適用される規定に応じて、製品、包装、商品ラベルまたは技術文書に表示します。</li><li>見やすく読みやすい位置に、単色で、識別しやすいように表示します。</li><li>電子ラベルの場合は、適用規定に従い電子ラベル上にCRマークを表示します。</li></ul></div></div>
<h3>参考情報</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>法的枠組み</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>規格への適合と技術規則への適合の違い</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>製品を管轄する省庁は？</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-chart"></span>適合性評価方式（通達14/2026/TT-BKHCN）</label>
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
<div class="post-content">
<p>各製品に適用される方式は、該当するQCVNまたは専門法令で定められ、認証書に記載する必要があります。</p>
<table class="tbl"><thead><tr><th>方式</th><th>評価内容</th></tr></thead><tbody>
<tr><td>方式1</td><td>製品型式の代表サンプルの試験。</td></tr>
<tr><td>方式2</td><td>代表サンプルの試験；市場から採取したサンプルの試験による監視。</td></tr>
<tr><td>方式3</td><td>代表サンプルの試験；生産現場で採取したサンプルの試験による監視。</td></tr>
<tr><td>方式4</td><td>代表サンプルの試験；品質マネジメントシステム（QMS）の評価と監視。</td></tr>
<tr><td>方式5</td><td>代表サンプルの試験；生産工程／QMSの評価；生産サンプルと市場サンプルの両方の監視。</td></tr>
<tr><td>方式6</td><td>品質マネジメントシステムの評価（型式サンプル試験なし）。</td></tr>
<tr><td>方式7</td><td>製品・商品のロットごとの試験と評価。</td></tr>
<tr><td>方式8</td><td>個々の製品ごとの試験と評価。</td></tr>
</tbody></table>
<p><a class="cl-more" href="/ja/certification/vietnam/vietnm-cr-methods" target="_self">詳しく見る ›</a></p></div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ja';
SELECT pt.id, pt.locale, (JSON_UNQUOTE(pt.content) LIKE '%cl-pins%') AS moi FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'vietnam' AND p.template = 'certification' AND p.parent_id IS NULL;
