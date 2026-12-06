-- 0077: Chung Nhan > Trung Quoc va An Do: bo cuc landing (tieng Viet) + banner cho moi ngon ngu.
--   Nguon HTML: db/content/china-vi.html, db/content/indiacerti-vi.html
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0077_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug IN ('china','indiacerti') AND p.template = 'certification' AND p.parent_id IS NULL;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Tại Sao Chọn CERINS</div><h2>Chứng nhận tại Trung Quốc.<b>Lộ trình CCC rõ ràng.</b></h2></div>
<ul><li>Văn phòng CERINS tại Thượng Hải hỗ trợ doanh nghiệp trực tiếp tại Trung Quốc.</li><li>Xác định đúng ngay từ đầu: sản phẩm có thuộc danh mục CCC hay không, áp dụng chứng nhận bên thứ ba hay tự công bố.</li><li>Hướng dẫn hồ sơ, chuẩn bị mẫu thử và đánh giá nhà máy, theo dõi hồ sơ đến khi có chứng nhận.</li><li>CERINS tư vấn; chứng nhận CCC do tổ chức chứng nhận được chỉ định tại Trung Quốc cấp.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Dịch Vụ Của CERINS</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-shield"></span><b>Tư Vấn Chứng Nhận CCC</b><p>Rà soát sản phẩm theo danh mục CCC, hướng dẫn hồ sơ, thử nghiệm mẫu và chuẩn bị đánh giá nhà máy.</p><a class="cl-more" href="/vi/certification/china/ccc" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-test"></span><b>Chuẩn Bị Thử Nghiệm Mẫu</b><p>Hướng dẫn chọn mẫu điển hình và làm việc với phòng thử nghiệm được chỉ định.</p></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Chuẩn Bị Đánh Giá Nhà Máy</b><p>Rà soát hệ thống bảo đảm chất lượng của nhà máy trước khi đánh giá.</p></div>
<div><span class="cl-ico cl-ico-folder"></span><b>Duy Trì Và Gia Hạn Chứng Chỉ</b><p>Hỗ trợ giám sát định kỳ sau chứng nhận và thủ tục gia hạn chứng chỉ.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Quy Trình <b>Tư Vấn</b></h2>
<ol class="cl-stairs">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Rà Soát Sản Phẩm</b><p>Xác định sản phẩm có thuộc danh mục CCC.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Hướng Dẫn Hồ Sơ</b><p>Danh mục tài liệu và cách chuẩn bị.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Chuẩn Bị Thử Nghiệm Và Đánh Giá Nhà Máy</b><p>Mẫu thử, phòng thử nghiệm, đánh giá nhà máy.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>Đồng Hành Đến Khi Cấp Chứng Nhận</b><p>Theo dõi hồ sơ đến khi có chứng nhận.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Quy Định</div>
<p class="cl-lead">CCC (China Compulsory Certification) là chế độ chứng nhận sản phẩm bắt buộc của Trung Quốc. Sản phẩm thuộc danh mục CCC phải có chứng nhận trước khi nhập khẩu, bán hoặc sử dụng tại Trung Quốc. Cơ quan quản lý: Tổng cục Quản lý Giám sát Thị trường Nhà nước (SAMR) và Ủy ban Quản lý Giám sát Chứng nhận và Công nhận (CNCA).</p>
<h3>Chứng Nhận Bên Thứ Ba Hay Tự Công Bố?</h3>
<div class="cl-duo"><div><b>Chứng nhận bên thứ ba</b><em>Do tổ chức chứng nhận được chỉ định cấp</em><ul><li>Thử nghiệm mẫu tại phòng thử nghiệm được chỉ định.</li><li>Đánh giá nhà máy (nếu áp dụng).</li><li>Cấp chứng chỉ CCC và gắn dấu CCC theo quy định.</li><li>Sau khi cấp có giám sát định kỳ.</li></ul></div><div><b>Tự công bố</b><em>Áp dụng cho một số sản phẩm trong danh mục CCC</em><ul><li>Thông báo số 44/2019 của SAMR chuyển 17 loại sản phẩm trong danh mục từ chứng nhận bên thứ ba sang tự công bố.</li><li>Doanh nghiệp báo cáo thông tin phù hợp trên hệ thống báo cáo tự công bố và gắn dấu trước khi xuất xưởng, bán hoặc nhập khẩu.</li><li>Bản công bố do hệ thống tạo ra được coi như đã có chứng chỉ CCC, chịu cùng yêu cầu giám sát sau đó.</li><li>Thử nghiệm mẫu điển hình tại phòng thử nghiệm tự chọn (chương trình A) hoặc phòng thử nghiệm được chỉ định (chương trình B).</li></ul></div></div>
<h3>Tra Cứu Thêm</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Văn bản pháp lý chính</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Sản phẩm thuộc diện áp dụng</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-folder"></span>Hiệu lực và gia hạn</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-shield"></span>Dấu CCC</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Văn bản</th><th>Nội dung chính</th></tr></thead><tbody>
<tr><td>Quy định quản lý chứng nhận sản phẩm bắt buộc (强制性产品认证管理规定)<br>Lệnh số 117/2009, sửa đổi theo Lệnh số 61/2022 của SAMR</td><td>Khung pháp lý của chế độ CCC: danh mục, thủ tục chứng nhận, chứng chỉ và dấu, giám sát.</td></tr>
<tr><td>Thông báo số 44/2019 của SAMR</td><td>Điều chỉnh danh mục và yêu cầu thực hiện CCC; chuyển 17 loại sản phẩm sang phương thức tự công bố.</td></tr>
<tr><td>Thông báo số 26/2019 của CNCA</td><td>Quy tắc thực hiện CCC – tự công bố (CNCA-00C-008:2019); chấp nhận chứng chỉ, báo cáo CB theo hệ thống IECEE-CB.</td></tr>
<tr><td>Thông báo số 26/2023 của CNCA</td><td>Tăng cường trách nhiệm chất lượng thử nghiệm của phòng thử nghiệm trong phương thức tự công bố.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>CCC không áp dụng cho mọi sản phẩm mà chỉ cho các nhóm hàng do Chính phủ Trung Quốc chỉ định. Các nhóm chính gồm:</p><ul><li>Thiết bị điện, điện tử và đồ gia dụng</li><li>Dây điện và cáp</li><li>Ô tô và phụ tùng ô tô</li><li>Linh kiện liên quan đến an toàn điện, điện tử</li><li>Một số máy móc, thiết bị và đồ bảo hộ</li></ul><p>Việc sản phẩm có thuộc diện chứng nhận hay không phụ thuộc vào chủng loại, thông số và quy định hiện hành của Trung Quốc.</p>
</div>
<div class="post-content">
<ul><li>Chứng chỉ CCC có thời hạn 5 năm.</li><li>Muốn tiếp tục sử dụng, người ủy thác chứng nhận phải xin gia hạn trong vòng 90 ngày trước khi chứng chỉ hết hạn.</li><li>Nếu không xin gia hạn, tổ chức chứng nhận hủy chứng chỉ và công bố công khai.</li><li>Chứng chỉ ghi địa chỉ website và số điện thoại để tra cứu tình trạng hiệu lực sau kiểm tra hằng năm.</li></ul>
</div>
<div class="post-content">
<ul><li>Tên chính thức: China Compulsory Certification – Chứng nhận sản phẩm bắt buộc Trung Quốc.</li><li>Dấu chứng nhận: dấu CCC (dấu 3C).</li><li>Sản phẩm được gắn dấu CCC sau khi hoàn thành thủ tục đánh giá sự phù hợp theo quy định.</li><li>Mục đích: bảo đảm an toàn sản phẩm, bảo vệ người tiêu dùng và tuân thủ quy định của Trung Quốc.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'china' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/china-greatwall.jpg'
 WHERE p.slug = 'china' AND p.template = 'certification' AND p.parent_id IS NULL;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Tại Sao Chọn CERINS</div><h2>Chứng nhận tại Ấn Độ.<b>Lộ trình BIS rõ ràng.</b></h2></div>
<ul><li>Văn phòng CERINS tại Gujarat hỗ trợ doanh nghiệp trực tiếp tại Ấn Độ.</li><li>Xác định đúng hình thức áp dụng: dấu ISI (Scheme-I) hay đăng ký CRS (Scheme-II), và các phê duyệt chuyên ngành khác.</li><li>Hướng dẫn hồ sơ, thử nghiệm và chuẩn bị đánh giá nhà máy, theo dõi hồ sơ đến khi có chứng nhận.</li><li>CERINS tư vấn; giấy phép BIS do Cục Tiêu chuẩn Ấn Độ (BIS) cấp.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Dịch Vụ Của CERINS</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>Tư Vấn BIS – Dấu ISI</b><p>Sản phẩm thuộc Lệnh kiểm soát chất lượng (QCO): hướng dẫn hồ sơ, thử nghiệm và chuẩn bị đánh giá nhà máy.</p><a class="cl-more" href="/vi/certification/indiacerti/india-bis-isi" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Tư Vấn BIS – Đăng Ký CRS</b><p>Sản phẩm điện tử, công nghệ thông tin: hướng dẫn thử nghiệm tại phòng thử nghiệm được BIS công nhận và đăng ký.</p><a class="cl-more" href="/vi/certification/indiacerti/india-bis-crs" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Phê Duyệt Chuyên Ngành</b><p>Xác định các phê duyệt chuyên ngành ngoài BIS, như thiết bị phòng nổ, thiết bị vô tuyến, viễn thông hoặc thiết bị y tế.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Quy Trình <b>Tư Vấn</b></h2>
<ol class="cl-rings">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Rà Soát Sản Phẩm</b><p>Xác định sản phẩm có thuộc diện chứng nhận bắt buộc.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Hướng Dẫn Hồ Sơ</b><p>Danh mục tài liệu và cách chuẩn bị.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Chuẩn Bị Thử Nghiệm Và Đánh Giá Nhà Máy</b><p>Mẫu thử, phòng thử nghiệm, đánh giá nhà máy.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>Đồng Hành Đến Khi Cấp Chứng Nhận</b><p>Theo dõi hồ sơ đến khi có chứng nhận.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Quy Định</div>
<p class="cl-lead">Ấn Độ ngày càng mở rộng danh mục sản phẩm phải có chứng nhận BIS theo các Lệnh kiểm soát chất lượng (QCO). Hàng thuộc diện này không được nhập khẩu hay bán nếu chưa có chứng nhận. Ngoài BIS, một số nhóm hàng còn cần phê duyệt chuyên ngành, như thiết bị phòng nổ, thiết bị vô tuyến, viễn thông hoặc thiết bị y tế.</p>
<h3>Dấu ISI Hay Đăng Ký CRS?</h3>
<div class="cl-duo"><div><b>Dấu ISI – Scheme-I</b><em>Chứng nhận sản phẩm</em><ul><li>Theo Scheme-I, Phụ lục II của Quy định BIS (Đánh giá sự phù hợp) 2018.</li><li>Bắt buộc với sản phẩm có tiêu chuẩn được Chính phủ quy định bắt buộc; các sản phẩm khác là tự nguyện.</li><li>Trước khi cấp giấy phép, BIS đánh giá nhà máy và có thể lấy mẫu thử nghiệm bên thứ ba; sau khi cấp có kiểm tra giám sát đột xuất.</li><li>Nhà sản xuất nước ngoài được cấp theo Chương trình chứng nhận nhà sản xuất nước ngoài (FMCS).</li></ul></div><div><b>Đăng ký CRS – Scheme-II</b><em>Chương trình đăng ký bắt buộc</em><ul><li>Theo Scheme-II, Phụ lục II của Quy định BIS (Đánh giá sự phù hợp) 2018.</li><li>Áp dụng cho sản phẩm thuộc Lệnh đăng ký bắt buộc (CRO) của MeitY, MNRE, Bộ Hóa chất và Phân bón, Bộ Dệt may.</li><li>Dựa trên tự công bố: thử nghiệm tại phòng thử nghiệm bên thứ ba, BIS xem xét hồ sơ rồi cấp đăng ký.</li><li>Sản phẩm phải mang Dấu tiêu chuẩn kèm số đăng ký duy nhất.</li></ul></div></div>
<h3>Tra Cứu Thêm</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Văn bản pháp lý chính</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Hàng thuộc diện bắt buộc</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Nhà sản xuất nước ngoài</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>Ghi nhãn CRS</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Văn bản</th><th>Nội dung chính</th></tr></thead><tbody>
<tr><td>Luật Cục Tiêu chuẩn Ấn Độ (BIS Act), 2016</td><td>Cơ sở pháp lý cho hoạt động tiêu chuẩn hóa và chứng nhận của BIS.</td></tr>
<tr><td>Quy định BIS (Đánh giá sự phù hợp), 2018</td><td>Các chương trình đánh giá sự phù hợp, trong đó Scheme-I (chứng nhận sản phẩm – dấu ISI) và Scheme-II (đăng ký bắt buộc – CRS).</td></tr>
<tr><td>Lệnh kiểm soát chất lượng (QCO)</td><td>Do các bộ ngành ban hành, quy định sản phẩm bắt buộc chứng nhận BIS.</td></tr>
<tr><td>Lệnh đăng ký bắt buộc (CRO)</td><td>Do MeitY, MNRE, Bộ Hóa chất và Phân bón, Bộ Dệt may ban hành, quy định sản phẩm phải đăng ký CRS.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>Theo các lệnh bắt buộc, không ai được sản xuất để bán, nhập khẩu, bán hoặc phân phối hàng hóa không phù hợp với tiêu chuẩn Ấn Độ được quy định trong lệnh và không mang Dấu tiêu chuẩn kèm số đăng ký.</p><p>Danh mục sản phẩm thay đổi theo các thông báo mới, cần đối chiếu danh mục hiện hành của BIS trước khi áp dụng.</p>
</div>
<div class="post-content">
<ul><li>Nhà sản xuất nước ngoài phải chỉ định Đại diện được ủy quyền tại Ấn Độ (AIR) khi nộp hồ sơ.</li><li>AIR phải là người cư trú tại Ấn Độ, cam kết chịu trách nhiệm tuân thủ Luật BIS và các điều khoản của giấy phép.</li><li>AIR hỗ trợ việc lấy mẫu trên thị trường đối với lô hàng nhập khẩu theo chứng nhận BIS.</li><li>Để cấp giấy phép ISI, BIS cử đoàn đánh giá nhà máy: cơ sở sản xuất, quy trình, kiểm soát chất lượng và năng lực thử nghiệm.</li></ul>
</div>
<div class="post-content">
<ul><li>Sản phẩm mang Dấu tiêu chuẩn kèm số đăng ký duy nhất do BIS cấp.</li><li>Yêu cầu ghi nhãn theo đoạn 6 của Scheme-II; người được cấp đăng ký phải tuân thủ.</li><li>Địa chỉ website www.bis.gov.in phải được ghi trên sản phẩm hoặc bao bì, kể cả khi dùng nhãn điện tử.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'indiacerti' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/india-tajmahal.jpg'
 WHERE p.slug = 'indiacerti' AND p.template = 'certification' AND p.parent_id IS NULL;
SELECT p.slug, pt.locale, pt.hero_image, (JSON_UNQUOTE(pt.content) LIKE '%cl-sec%') AS landing FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug IN ('china','indiacerti') AND p.template = 'certification' AND p.parent_id IS NULL;
