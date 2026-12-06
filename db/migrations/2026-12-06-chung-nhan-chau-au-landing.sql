-- 0071: Chung Nhan > Chau Au (tieng Viet) - bo cuc landing nhu trang Viet Nam:
--   Tai Sao Chon CERINS -> Dich Vu Cua CERINS (4 o) -> Quy Trinh Tu Van (luu do luon song) -> Quy Dinh
--   (Dau CE la gi + hinh dau CE, trinh tu 7 viec dang dong thoi gian, Tra Cuu Them dang the chon).
--   Banner anh EU. Chu lay tu file 'Mockup trang CE (da sua)' cua Brian. Nguon HTML: db/content/europe-vi.html
-- Sao luu ban cu vao bang bk_0071_page_translations (hoan tac bang file -hoantac).
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0071_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Tại Sao Chọn CERINS</div><h2>Một đối tác –<b>Lộ trình CE rõ ràng cho thị trường Châu Âu.</b></h2></div>
<ul>
<li>Đúng người, đúng việc: đội ngũ am hiểu văn bản EU và tiêu chuẩn hài hòa, cập nhật liên tục — kể cả chuyển đổi lớn hiệu lực 20/01/2027.</li>
<li>Một điểm liên lạc duy nhất: lộ trình được lập rõ từ đầu, doanh nghiệp không phải tự mò từ yêu cầu này sang yêu cầu khác.</li>
<li>Hồ sơ chuẩn cơ quan thị trường: biên soạn theo hướng các cơ quan giám sát EU tiếp cận, giảm thiểu rủi ro bị chất vấn ở cửa khẩu.</li>
<li>Không chỉ làm hộ, còn trao tay: doanh nghiệp nhận lại bộ hồ sơ hoàn chỉnh và được đào tạo để tự duy trì, cập nhật về sau.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Dịch Vụ Của CERINS</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-ce"></span><b>Tư Vấn Dấu CE</b><p>Xác định chỉ thị, quy định EU áp dụng (Quy định Máy, EMC, LVD, RoHS…) và lộ trình gắn dấu CE cho từng dòng sản phẩm.</p><a class="cl-more" href="/vi/certification/europe/cemark" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Hồ Sơ Kỹ Thuật &amp; EU DoC</b><p>Hướng dẫn lập Technical File và Tuyên bố Phù hợp EU đúng mẫu, đúng nội dung theo từng văn bản.</p><a class="cl-more" href="/vi/certification/europe/eu-technical-file" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Phối Hợp Notified Body</b><p>Làm việc với Tổ chức thông báo cho sản phẩm bắt buộc đánh giá bên thứ ba: từ chọn NB đến giải trình kết quả đánh giá.</p><a class="cl-more" href="/vi/certification/europe/eu-notified-body" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-train"></span><b>Đào Tạo CE</b><p>Khóa "Hiểu đúng CE marking" 2–3 giờ cho đội kỹ thuật và xuất khẩu, kèm trắc nghiệm và thực hành trên chính hồ sơ của doanh nghiệp.</p><a class="cl-more" href="/vi/certification/europe/eu-ce-training" target="_self">Xem Chi Tiết ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>Quy Trình <b>Tư Vấn</b></h2>
<ol class="cl-flow wave">
<li><span class="n">01</span><b>Xác Định Yêu Cầu</b><p>Rà soát sản phẩm, chốt các văn bản EU và tiêu chuẩn EN áp dụng, trình tự đánh giá phù hợp. Kết quả: lộ trình CE bằng văn bản.</p></li>
<li><span class="n">02</span><b>Đánh Giá Rủi Ro &amp; Hồ Sơ Kỹ Thuật</b><p>Phân tích rủi ro (tương thích ISO 12100), biên soạn Technical File đầy đủ: thiết kế, chứng cứ thử nghiệm, biện pháp giảm rủi ro.</p></li>
<li><span class="n">03</span><b>Phối Hợp Tổ Chức Thông Báo</b><p>Với sản phẩm bắt buộc bên thứ ba: chuẩn bị hồ sơ nộp, theo dõi thử nghiệm, đánh giá nhà máy, giải trình kết quả đến khi nhận chứng chỉ.</p></li>
<li><span class="n">04</span><b>Tuyên Bố Phù Hợp &amp; Gắn Dấu CE</b><p>Soạn EU DoC đúng văn bản, hướng dẫn gắn dấu đúng vị trí, đúng kích thước, bàn giao bộ hồ sơ hoàn chỉnh để lưu trữ.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Quy Định</div>
<h3>Dấu CE Là Gì?</h3>
<div class="cl-what"><p class="cl-lead">Dấu CE (Conformité Européenne) là tuyên bố của nhà sản xuất rằng sản phẩm tuân thủ mọi yêu cầu pháp lý liên quan của EU. Khi gắn dấu CE, nhà sản xuất ký vào một cam kết pháp lý: <i>"Tôi xác nhận sản phẩm này đáp ứng tất cả các yêu cầu của luật EU áp dụng, và tôi sẵn sàng chứng minh điều đó bằng hồ sơ khi cơ quan có thẩm quyền yêu cầu."</i></p><img class="cl-ce-mark" src="/marks/ce-mark.svg" alt="Dấu CE" width="140" height="100"></div>
<div class="cl-cmp">
<div class="ok"><b>✔ Dấu CE là…</b><ul><li>Điều kiện bắt buộc để lưu thông tự do trên toàn EU/EEA</li><li>Tuyên bố phù hợp do nhà sản xuất chịu trách nhiệm</li><li>Cam kết đã đáp ứng mọi văn bản áp dụng, không chỉ một</li><li>Kèm mã số 4 chữ số của Tổ chức thông báo khi văn bản bắt buộc</li></ul></div>
<div class="no"><b>✘ Dấu CE không phải là…</b><ul><li>Không phải nhãn chất lượng — không xếp hạng tốt/xấu</li><li>Không phải nhãn xuất xứ — không có nghĩa "made in Europe"</li><li>Không phải chứng nhận trong mọi trường hợp — phần lớn sản phẩm do nhà sản xuất tự đánh giá</li><li>Không phải dấu "kiểm duyệt an toàn" của EU — không có "văn phòng CE" nào cấp</li></ul></div>
</div>
<h3>Trình Tự Đánh Giá Sự Phù Hợp</h3>
<p>Dù sản phẩm đơn giản hay phức tạp, hành trình CE đều đi qua 7 việc sau (riêng việc 3 chỉ áp dụng với nhóm rủi ro cao).</p>
<ol class="cl-tl">
<li><span class="n">01</span><span class="cl-ico cl-ico-doc"></span><b>Xác định văn bản</b>rà tất cả chỉ thị/quy định liên quan</li>
<li><span class="n">02</span><span class="cl-ico cl-ico-list"></span><b>Xác định yêu cầu</b>từ văn bản và tiêu chuẩn EN</li>
<li><span class="n">03</span><span class="cl-ico cl-ico-gov"></span><b>Kiểm tra yêu cầu NB</b>có bắt buộc bên thứ ba không?</li>
<li><span class="n">04</span><span class="cl-ico cl-ico-test"></span><b>Đánh giá sản phẩm</b>thử nghiệm, phân tích rủi ro</li>
<li><span class="n">05</span><span class="cl-ico cl-ico-folder"></span><b>Lập hồ sơ kỹ thuật</b>lưu ≥ 10 năm theo văn bản</li>
<li><span class="n">06</span><span class="cl-ico cl-ico-sign"></span><b>Ký EU DoC</b>đúng mẫu, đúng nội dung</li>
<li><span class="n">07</span><span class="cl-ico cl-ico-ce"></span><b>Gắn dấu CE</b>kèm mã số NB nếu bắt buộc</li>
</ol>
<h3>Tra Cứu Thêm</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Cơ sở pháp lý: nguyên tắc hài hòa của EU</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-doc"></span>Các văn bản áp dụng chính</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Trách nhiệm trong chuỗi cung ứng</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-ce"></span>Quy tắc gắn dấu</label>
<div class="cl-panels">
<div class="post-content">
<p>Thay vì mỗi nước đặt ra tiêu chuẩn riêng tạo rào cản thương mại, EU ban hành các văn bản hài hòa nêu yêu cầu cơ bản về an toàn, sức khỏe, bảo vệ môi trường. Sản phẩm đáp ứng và gắn dấu CE hợp lệ thì các nước thành viên không được cấm, hạn chế hay đặt thêm yêu cầu kỹ thuật. Hai hình thức văn bản cần phân biệt:</p>
<table class="tbl"><thead><tr><th>Hình thức</th><th>Đặc điểm</th><th>Ví dụ</th></tr></thead><tbody>
<tr><td>Chỉ thị (Directive)</td><td>Phải được chuyển hóa thành pháp luật nội bộ từng nước trước khi áp dụng; là hình thức phổ biến của thế hệ văn bản trước.</td><td>Máy 2006/42/EC, LVD 2014/35/EU, EMC 2014/30/EU</td></tr>
<tr><td>Quy định (Regulation)</td><td>Áp dụng trực tiếp, đồng bộ trên toàn EU không cần chuyển hóa — xu hướng của thế hệ văn bản mới.</td><td>Máy (EU) 2023/1230, MDR (EU) 2017/745, CPR (EU) 305/2011</td></tr>
</tbody></table></div>
<div class="post-content">
<p>Một sản phẩm thường nằm trong phạm vi nhiều văn bản cùng lúc và phải đáp ứng tất cả — ví dụ một máy công nghiệp dùng điện có thể đồng thời thuộc Quy định Máy, EMC, LVD và RoHS.</p>
<table class="tbl"><thead><tr><th>Nhóm</th><th>Văn bản</th><th>Phạm vi / ví dụ sản phẩm</th></tr></thead><tbody>
<tr><td>Máy móc</td><td>Quy định Máy (EU) 2023/1230 (hiệu lực 20/01/2027)<br>Chỉ thị Máy 2006/42/EC (máy đưa ra thị trường trước mốc này)</td><td>Máy, linh kiện an toàn có chức năng an toàn, phụ kiện thay thế di chuyển, thiết bị hoàn thành.</td></tr>
<tr><td>An toàn điện</td><td>LVD 2014/35/EU<br>RoHS 2011/65/EU</td><td>LVD: thiết bị điện 50–1000 V AC / 75–1500 V DC. RoHS: giới hạn các chất độc hại (chì, thủy ngân, cadmium, Cr⁶⁺, PBB, PBDE, phthalate) trong thiết bị điện tử.</td></tr>
<tr><td>Nhiễu điện từ</td><td>EMC 2014/30/EU<br>RED 2014/53/EU</td><td>EMC: không phát nhiễu quá mức, hoạt động đúng trong môi trường có nhiễu. RED: sản phẩm có Wifi/Bluetooth/GSM.</td></tr>
<tr><td>Bảo hộ cá nhân</td><td>PPE (EU) 2016/425</td><td>Mũ, găng, kính, giày bảo hộ… (loại III bắt buộc tổ chức thông báo).</td></tr>
<tr><td>Áp lực</td><td>PED 2014/68/EU<br>SPVD 2014/29/EU</td><td>Nồi hơi, bình áp lực, đường ống — mức rủi ro càng cao thì yêu cầu bên thứ ba càng chặt.</td></tr>
<tr><td>Y tế</td><td>MDR (EU) 2017/745<br>IVDR (EU) 2017/746</td><td>Thiết bị y tế và thiết bị chẩn đoán in vitro.</td></tr>
<tr><td>Môi trường dễ cháy nổ</td><td>ATEX 2014/34/EU</td><td>Thiết bị dùng trong khu vực có khí hoặc bụi dễ cháy.</td></tr>
<tr><td>Xây dựng — đo lường — tiêu dùng</td><td>CPR (EU) 305/2011<br>MID 2014/32/EU<br>GPSR (EU) 2023/988</td><td>Vật liệu xây dựng; dụng cụ đo trong giao dịch thương mại; an toàn sản phẩm tiêu dùng nói chung.</td></tr>
</tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Vai trò</th><th>Nghĩa vụ chính theo Quy định (EU) 2019/1020</th></tr></thead><tbody>
<tr><td>Nhà sản xuất</td><td>Thiết kế, sản xuất theo yêu cầu; thực hiện đánh giá sự phù hợp; lập hồ sơ kỹ thuật; ký Tuyên bố Phù hợp EU; gắn dấu CE; lưu hồ sơ theo thời hạn quy định.</td></tr>
<tr><td>Nhà nhập khẩu</td><td>Kiểm tra nhà sản xuất đã làm đúng nghĩa vụ; giữ bản Tuyên bố Phù hợp; ghi tên và địa chỉ mình lên sản phẩm; không nhập hàng không hợp quy.</td></tr>
<tr><td>Người phân phối</td><td>Chỉ bán hàng đã hợp quy; không được thay đổi sản phẩm khi còn mang dấu CE nếu ảnh hưởng đến sự phù hợp.</td></tr>
<tr><td>Người đại diện tại EU</td><td>Được nhà sản xuất ngoài EU ủy quyền để giữ hồ sơ và phối hợp với cơ quan thị trường — nhiều văn bản yêu cầu bắt buộc.</td></tr>
</tbody></table></div>
<div class="post-content">
<div class="cl-rule"><img src="/marks/ce-mark-5mm.svg" alt="Dấu CE – chiều cao tối thiểu 5 mm" width="235" height="120"><ul><li>Rõ ràng, dễ đọc, không thể tẩy xóa; chiều cao tối thiểu 5 mm, giữ đúng tỷ lệ khi phóng/thu.</li><li>Gắn trên sản phẩm; nếu không thể — trên bảng dữ liệu kỹ thuật; nếu cũng không thể — trên bao bì và hồ sơ kèm theo.</li><li>Chỉ gắn khi tất cả các văn bản áp dụng đã được đáp ứng — gắn khi mới đáp ứng một phần là vi phạm.</li><li>Cấm thêm chữ, ký hiệu dễ gây nhầm lẫn với dấu CE hoặc làm giảm khả năng nhận thấy của dấu.</li></ul></div>
</div>
</div>
</div>
</div></div>
'),
       pt.hero_image = '/images/hero/europe-eu.jpg'
 WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
SELECT pt.id, pt.locale, pt.hero_image, (JSON_UNQUOTE(pt.content) LIKE '%cl-sec%') AS landing
  FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL;
