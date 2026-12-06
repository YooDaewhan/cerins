-- 0076: Chung Nhan > Nga va Kazakhstan: bo cuc landing (tieng Viet) + banner moi cho moi ngon ngu.
--   Nguon HTML: db/content/russia-vi.html, db/content/kazakhstan-vi.html
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0076_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug IN ('russia','kazakhstan') AND p.template = 'certification' AND p.parent_id IS NULL;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Tại Sao Chọn CERINS</div><h2>Chứng nhận tại Nga.<b>Tổ chức chứng nhận của chính CERINS.</b></h2></div>
<ul><li>Tổ chức chứng nhận được công nhận tại Moscow: Certification and Inspection LLC của CERINS có thẩm quyền cấp chứng nhận TR CU theo phạm vi được công nhận.</li><li>Điều phối thử nghiệm tại các phòng thử nghiệm được công nhận và đã hoàn tất nhiều hồ sơ đăng ký thiết bị y tế tại Roszdravnadzor.</li><li>Một đầu mối cho cả quy chuẩn EAEU và yêu cầu quốc gia của Nga: TR CU/EAC, GOST R, an toàn công nghiệp, phòng cháy chữa cháy, đo lường, vệ sinh dịch tễ, thiết bị y tế.</li><li>Kinh nghiệm chứng nhận tại Nga từ năm 1994.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Dịch Vụ Của CERINS</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>Chứng nhận và đăng ký công bố hợp chuẩn theo Quy chuẩn kỹ thuật EAEU, giúp sản phẩm lưu thông tại Nga và các nước thành viên EAEU.</p><a class="cl-more" href="/vi/certification/russia/russia-trcu" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>Chứng nhận thiết bị sử dụng trong môi trường có nguy cơ cháy nổ theo TR CU 012/2011.</p><a class="cl-more" href="/vi/certification/russia/russia-trcu-ex" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST R</b><p>Chứng nhận theo hệ thống tiêu chuẩn quốc gia Nga, gồm chứng nhận tự nguyện cho sản phẩm ngoài phạm vi TR CU.</p><a class="cl-more" href="/vi/certification/russia/russia-gost-r" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Thẩm Định An Toàn Công Nghiệp</b><p>Đánh giá, thẩm định an toàn cho thiết bị, máy móc và công trình thuộc diện quản lý an toàn công nghiệp.</p><a class="cl-more" href="/vi/certification/russia/russia-ise" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>Chứng Nhận An Toàn Phòng Cháy Chữa Cháy</b><p>Đánh giá và chứng nhận sự phù hợp với yêu cầu an toàn phòng cháy chữa cháy cho sản phẩm, thiết bị.</p><a class="cl-more" href="/vi/certification/russia/russia-fire-safety" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>Phê Duyệt Mẫu Phương Tiện Đo</b><p>Hỗ trợ phê duyệt mẫu và đăng ký phương tiện đo theo quy định đo lường của Nga.</p><a class="cl-more" href="/vi/certification/russia/russia-metrology" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>Đăng Ký Vệ Sinh Dịch Tễ</b><p>Đăng ký nhà nước (SGR) cho sản phẩm thuộc diện kiểm soát vệ sinh dịch tễ.</p><a class="cl-more" href="/vi/certification/russia/russia-hygiene" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-med"></span><b>Đăng Ký Trang Thiết Bị Y Tế</b><p>Hỗ trợ đăng ký thiết bị y tế tại Roszdravnadzor.</p><a class="cl-more" href="/vi/certification/russia/russia-medical" target="_self">Xem Chi Tiết ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Quy Trình <b>Chứng Nhận</b></h2>
<ol class="cl-hex">
<li><span class="cl-ico cl-ico-list"></span><b>Đánh Giá Yêu Cầu</b><div class="bx"><span class="n">01</span>Xác định quy chuẩn, tiêu chuẩn và thủ tục áp dụng</div></li>
<li><span class="cl-ico cl-ico-folder"></span><b>Chuẩn Bị Hồ Sơ</b><div class="bx"><span class="n">02</span>Hoàn thiện tài liệu kỹ thuật và hồ sơ đăng ký</div></li>
<li><span class="cl-ico cl-ico-test"></span><b>Thử Nghiệm Và Đánh Giá</b><div class="bx"><span class="n">03</span>Điều phối thử nghiệm tại phòng thử nghiệm được công nhận</div></li>
<li><span class="cl-ico cl-ico-eac"></span><b>Chứng Nhận</b><div class="bx"><span class="n">04</span>Cấp chứng nhận theo phạm vi được công nhận</div></li>
<li><span class="cl-ico cl-ico-shield"></span><b>Hỗ Trợ Sau Chứng Nhận</b><div class="bx"><span class="n">05</span>Sử dụng chứng chỉ và lưu thông sản phẩm</div></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Quy Định</div>
<p class="cl-lead">Nga là thành viên Liên minh Kinh tế Á-Âu (EAEU). Sản phẩm thuộc phạm vi Quy chuẩn kỹ thuật EAEU phải có chứng nhận hoặc đăng ký công bố hợp chuẩn EAC trước khi lưu thông, và được lưu thông tại tất cả các nước thành viên.</p>
<h3>TR CU Hay GOST R?</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>Hệ thống chứng nhận thống nhất của EAEU</em><ul><li>Áp dụng cho sản phẩm có trong Danh mục đánh giá sự phù hợp thống nhất của Liên minh Hải quan.</li><li>Một chứng chỉ dùng chung tại các nước thành viên: Nga, Kazakhstan, Belarus, Kyrgyzstan, Armenia.</li><li>Chứng chỉ mang dấu EAC; TR CU, CUTR và EAC là cùng một chứng chỉ.</li><li>Gồm 2 loại CoC và DoC, tùy dòng sản phẩm, mục đích sử dụng, môi trường, thông số kỹ thuật và rủi ro.</li></ul></div><div><b>GOST R</b><em>Hệ thống chứng nhận quốc gia của Nga</em><ul><li>Áp dụng cho sản phẩm chưa có (hoặc chưa được thống nhất) trong Danh mục đánh giá sự phù hợp thống nhất.</li><li>GOST R CoC – chứng nhận bắt buộc, do tổ chức chứng nhận được công nhận cấp.</li><li>GOST R DoC – tuyên bố sự phù hợp dựa trên hồ sơ do khách hàng cung cấp, khách hàng ký và tổ chức chứng nhận xác thực.</li><li>GOST R tự nguyện – theo Nghị quyết số 64 của GOSSTANDART, giúp tăng khả năng cạnh tranh khi vào thị trường Nga.</li></ul></div></div>
<p>Ngoài ra, tùy chủng loại sản phẩm và lĩnh vực quản lý, doanh nghiệp có thể phải đáp ứng thêm yêu cầu quốc gia của Nga như an toàn công nghiệp, phòng cháy chữa cháy, đo lường hoặc đăng ký thiết bị y tế. CERINS giúp xác định đúng các yêu cầu này ngay từ đầu, tránh thiếu hồ sơ và rút ngắn thời gian đưa sản phẩm ra thị trường.</p>
<h3>Tra Cứu Thêm</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Văn bản pháp lý chính</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-folder"></span>Thời hạn hiệu lực</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-list"></span>Lưu ý quan trọng</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-users"></span>Các nước thành viên EAEU</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Lĩnh vực</th><th>Văn bản</th></tr></thead><tbody>
<tr><td>TR CU Ex</td><td>TR CU 012/2011 về an toàn thiết bị dùng trong môi trường dễ cháy nổ; Quyết định số 825 ngày 18/10/2011 của Ủy ban Liên minh Hải quan<br>Cơ quan quản lý: Ủy ban Kinh tế Á-Âu</td></tr>
<tr><td>An toàn phòng cháy</td><td>Luật Liên bang số 123 ngày 22/06/2008 «Quy chuẩn kỹ thuật về an toàn phòng cháy» (hiệu lực 01/05/2009); Luật Liên bang số 241 ngày 17/03/2009</td></tr>
<tr><td>An toàn công nghiệp</td><td>Luật Liên bang số 116-ФЗ ngày 21/07/1997; Lệnh số 538 của Rostekhnadzor ngày 14/11/2013<br>Cơ quan quản lý: Rostekhnadzor</td></tr>
<tr><td>Đo lường</td><td>Luật Liên bang số 102-FZ ngày 13/07/2015 «Về bảo đảm tính thống nhất trong đo lường»<br>Cơ quan quản lý: Rosstandart</td></tr>
<tr><td>Vệ sinh dịch tễ</td><td>Quyết định số 299 của Ủy ban Liên minh Hải quan ngày 28/05/2010</td></tr>
<tr><td>Thiết bị y tế</td><td>Luật Liên bang số 323-ФЗ ngày 21/09/2011<br>Cơ quan quản lý: Roszdravnadzor</td></tr>
</tbody></table>
</div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Chứng nhận</th><th>Hiệu lực</th></tr></thead><tbody>
<tr><td>TR CU / EAC</td><td>Cấp cho một lô hàng hoặc cho sản xuất hàng loạt</td></tr>
<tr><td>GOST R</td><td>Lô hàng: một lần duy nhất; sản xuất hàng loạt: từ 1 tới 5 năm</td></tr>
<tr><td>An toàn phòng cháy chữa cháy</td><td>Theo lô hàng hoặc sản xuất hàng loạt, từ 1 năm đến tối đa 3 năm</td></tr>
<tr><td>Phê duyệt mẫu phương tiện đo</td><td>Tối đa 5 năm</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>Từ năm 2015, sản phẩm thuộc Danh mục đánh giá sự phù hợp thống nhất không dùng được chứng chỉ GOST cũ mà phải có chứng chỉ TR CU.</li><li>Chứng nhận an toàn phòng cháy phải được hoàn tất trước khi thực hiện đánh giá sự phù hợp GOST R hoặc TR CU.</li><li>Từ năm 2014, Giấy phép sử dụng do Rostekhnadzor cấp được thay bằng Báo cáo thẩm định an toàn công nghiệp (ISE) do chuyên gia đã đăng ký thực hiện.</li><li>Chứng nhận vệ sinh dịch tễ nay là Chứng nhận Đăng ký Nhà nước (SGR), dùng thống nhất tại các nước thành viên từ năm 2012.</li><li>Phê duyệt mẫu phương tiện đo thường mất khoảng 2–3 tháng kể từ khi nộp đầy đủ hồ sơ kỹ thuật và mẫu thử (nếu được yêu cầu).</li></ul>
</div>
<div class="post-content">
<ul class="cl-chips"><li>Nga</li><li>Kazakhstan</li><li>Belarus</li><li>Kyrgyzstan</li><li>Armenia</li></ul><p>Chứng chỉ TR CU được cấp theo quy trình chứng nhận thống nhất của Liên minh, có giá trị tại tất cả các nước thành viên, giúp doanh nghiệp không phải xin chứng chỉ riêng theo tiêu chuẩn của từng nước.</p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'russia' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/russia-kremlin.jpg'
 WHERE p.slug = 'russia' AND p.template = 'certification' AND p.parent_id IS NULL;
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Tại Sao Chọn CERINS</div><h2>Chứng nhận tại Kazakhstan.<b>Tổ chức chứng nhận và phòng thử nghiệm của CERINS.</b></h2></div>
<ul><li>Tổ chức chứng nhận được công nhận tại Almaty: Certification &amp; Inspection "CERINS" LLP có thẩm quyền cấp chứng nhận TR CU theo phạm vi được công nhận.</li><li>Phòng thử nghiệm của CERINS được công nhận theo ISO/IEC 17025: chủ động thử nghiệm và đánh giá ngay tại Kazakhstan.</li><li>Mạng lưới tại Almaty và Astana; đội ngũ chuyên gia am hiểu quy định kỹ thuật EAEU và yêu cầu quản lý quốc gia của Kazakhstan.</li><li>Một đầu mối cho cả TR CU/EAC, GOST K, an toàn công nghiệp, đo lường và các thủ tục chuyên ngành khác.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Dịch Vụ Của CERINS</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>Chứng nhận và đăng ký công bố hợp chuẩn theo Quy chuẩn kỹ thuật EAEU, giúp sản phẩm lưu thông tại Kazakhstan và các nước thành viên EAEU.</p><a class="cl-more" href="/vi/certification/kazakhstan/kazakhstan-trcu" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>Chứng nhận thiết bị sử dụng trong môi trường có nguy cơ cháy nổ theo TR CU 012/2011.</p><a class="cl-more" href="/vi/certification/kazakhstan/kazakhstan-trcu-ex" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST K</b><p>Chứng nhận theo hệ thống tiêu chuẩn quốc gia Kazakhstan cho các sản phẩm thuộc diện áp dụng.</p><a class="cl-more" href="/vi/certification/kazakhstan/kazakhstan-gost-k" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Thẩm Định An Toàn Công Nghiệp</b><p>Đánh giá, thẩm định an toàn cho thiết bị, máy móc và công trình thuộc diện quản lý an toàn công nghiệp.</p><a class="cl-more" href="/vi/certification/kazakhstan/kazakhstan-ise-k" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>Chứng Nhận An Toàn Phòng Cháy Chữa Cháy</b><p>Đánh giá và chứng nhận sự phù hợp với yêu cầu an toàn phòng cháy chữa cháy cho sản phẩm, thiết bị.</p><a class="cl-more" href="/vi/certification/kazakhstan/kazakhstan-fire-safety-k" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>Phê Duyệt Mẫu Phương Tiện Đo</b><p>Hỗ trợ phê duyệt mẫu và đăng ký phương tiện đo theo quy định đo lường của Kazakhstan.</p><a class="cl-more" href="/vi/certification/kazakhstan/kazakhstan-metrology-k" target="_self">Xem Chi Tiết ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>Thủ Tục Vệ Sinh Dịch Tễ</b><p>Hỗ trợ thủ tục vệ sinh dịch tễ (đăng ký nhà nước, kết luận chuyên môn).</p></div>
<div><span class="cl-ico cl-ico-leaf"></span><b>Thủ Tục Kiểm Soát Thú Y</b><p>Hỗ trợ thủ tục kiểm soát thú y cho sản phẩm thuộc diện quản lý.</p></div>
<div><span class="cl-ico cl-ico-list"></span><b>Tư Vấn Yêu Cầu Pháp Lý</b><p>Tư vấn xác định yêu cầu pháp lý và danh mục hồ sơ cho từng loại sản phẩm.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Quy Trình <b>Chứng Nhận</b></h2>
<ol class="cl-arrow">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Đánh Giá Yêu Cầu</b><p>Xác định quy chuẩn, tiêu chuẩn và thủ tục áp dụng.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Chuẩn Bị Hồ Sơ</b><p>Hoàn thiện tài liệu kỹ thuật và hồ sơ đăng ký.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Thử Nghiệm Và Đánh Giá</b><p>Thử nghiệm tại phòng thử nghiệm của CERINS được công nhận theo ISO/IEC 17025, kiểm tra, đánh giá sự phù hợp.</p></li>
<li><span class="cl-ico cl-ico-eac"></span><span class="n">04</span><b>Chứng Nhận</b><p>Tổ chức chứng nhận của CERINS cấp chứng nhận theo phạm vi được công nhận.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">05</span><b>Hỗ Trợ Sau Chứng Nhận</b><p>Sử dụng chứng chỉ và lưu thông sản phẩm.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Quy Định</div>
<p class="cl-lead">Kazakhstan là thành viên Liên minh Kinh tế Á-Âu (EAEU). Sản phẩm thuộc phạm vi Quy chuẩn kỹ thuật EAEU, sau khi được cấp chứng nhận hoặc đăng ký công bố hợp chuẩn, được lưu thông tại tất cả các nước thành viên.</p>
<h3>TR CU Hay GOST K?</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>Hệ thống chứng nhận thống nhất của EAEU</em><ul><li>Áp dụng cho sản phẩm có trong Danh mục đánh giá sự phù hợp thống nhất của Liên minh Hải quan.</li><li>Một chứng chỉ dùng chung tại các nước thành viên: Nga, Kazakhstan, Belarus, Kyrgyzstan, Armenia.</li><li>Chứng chỉ mang dấu EAC; TR CU, CUTR và EAC là cùng một chứng chỉ.</li><li>Gồm 2 loại CoC và DoC, tùy dòng sản phẩm, mục đích sử dụng, môi trường, thông số kỹ thuật và rủi ro.</li></ul></div><div><b>GOST K</b><em>Chứng nhận tiêu chuẩn kỹ thuật quốc gia của Kazakhstan</em><ul><li>Bắt buộc cho thủ tục thông quan nhập khẩu đối với sản phẩm chưa thuộc phạm vi điều chỉnh của TR CU.</li><li>Áp dụng cho sản phẩm thuộc Nghị định số 367 «Về xác nhận sự phù hợp bắt buộc của sản phẩm tại Cộng hòa Kazakhstan».</li><li>Gồm GOST K CoC – chứng nhận phù hợp bắt buộc và GOST K CoC tự nguyện.</li><li>Do tổ chức chứng nhận được Ủy ban Tiêu chuẩn hóa, Đo lường và Chứng nhận Kazakhstan phê duyệt cấp.</li></ul></div></div>
<p>Tuy nhiên, tùy chủng loại sản phẩm, mục đích sử dụng và lĩnh vực quản lý, doanh nghiệp có thể phải đáp ứng thêm các yêu cầu quốc gia của Kazakhstan, như chứng nhận, giấy phép hoặc hồ sơ chuyên ngành. CERINS giúp xác định đúng các yêu cầu này ngay từ đầu, tránh thiếu hồ sơ và rút ngắn thời gian đưa sản phẩm ra thị trường.</p>
<h3>Tra Cứu Thêm</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Văn bản pháp lý chính</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Sản phẩm phải chứng nhận GOST K</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-fire"></span>Thử nghiệm an toàn phòng cháy</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>Giấy phép sử dụng (GGTN)</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Lĩnh vực</th><th>Văn bản</th></tr></thead><tbody>
<tr><td>GOST K</td><td>Nghị định số 367 «Về xác nhận sự phù hợp bắt buộc của sản phẩm tại Cộng hòa Kazakhstan»</td></tr>
<tr><td>TR CU Ex</td><td>TR CU 012/2011 về an toàn thiết bị dùng trong môi trường dễ cháy nổ</td></tr>
<tr><td>Giấy phép sử dụng (GGTN)</td><td>Luật số 188-V ngày 11/04/2014 «Về phòng vệ dân sự», Điều 74; sửa đổi theo Luật số 26-VII ngày 01/04/2021</td></tr>
<tr><td>Thử nghiệm an toàn phòng cháy</td><td>ПР РК 64.1.01-97 «Quy trình hài hòa hóa các tài liệu quy chuẩn về tiêu chuẩn hóa với Cơ quan Dịch vụ Phòng cháy Nhà nước»</td></tr>
<tr><td>Đo lường</td><td>Luật số 53-II ngày 07/06/2000 «Về tính thống nhất trong đo lường»</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>Sản phẩm thuộc Nghị định số 367 «Về xác nhận sự phù hợp bắt buộc của sản phẩm tại Cộng hòa Kazakhstan».</li><li>Sản phẩm không thuộc Danh mục thống nhất các sản phẩm phải đánh giá (xác nhận) sự phù hợp trong Liên minh Hải quan.</li><li>Sản phẩm không nằm trong Danh mục đối tượng đánh giá sự phù hợp đã được các quốc gia thành viên Liên minh Hải quan thống nhất.</li></ul><p>Việc áp dụng bắt buộc hay tự nguyện phụ thuộc vào nhóm sản phẩm và quy định chi tiết liên quan.</p>
</div>
<div class="post-content">
<p>Tại Kazakhstan không có chứng nhận an toàn phòng cháy riêng biệt. Với sản phẩm thuộc diện phải thử nghiệm an toàn cháy nổ để cấp chứng nhận GOST K, báo cáo thử nghiệm an toàn phòng cháy là yêu cầu bắt buộc và chỉ có thể do phòng thí nghiệm được chỉ định tại Kazakhstan phát hành. Các nhóm sản phẩm chính:</p><ul><li>Chất lỏng và khí</li><li>Đồ nội thất mềm và các sản phẩm nội thất</li><li>Vật liệu xây dựng, vật liệu hoàn thiện nội thất, vật liệu cách nhiệt</li><li>Thiết bị và sản phẩm phòng cháy chữa cháy</li><li>Sản phẩm cáp điện</li><li>Thiết bị điện gia dụng và các thiết bị điện tương tự</li></ul>
</div>
<div class="post-content">
<p>Giấy phép sử dụng (GGTN) vẫn còn hiệu lực theo Điều 74 Luật số 188-V, cho phép sử dụng công nghệ tại cơ sở sản xuất nguy hiểm và thiết bị kỹ thuật nguy hiểm. Từ Luật số 26-VII ngày 01/04/2021, không cần giấy phép cho:</p><ul><li>Cụm, chi tiết, dụng cụ, linh kiện, phụ tùng nằm trong thiết bị kỹ thuật nguy hiểm;</li><li>Thiết bị kỹ thuật nguy hiểm đã qua thủ tục chứng nhận hợp chuẩn.</li></ul><p><a class="cl-more" href="/vi/news/kazakhstan-ggtn-giay-phep-su-dung" target="_self">Xem Chi Tiết ›</a></p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'kazakhstan' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.hero_image = '/images/hero/kazakhstan-astana.jpg'
 WHERE p.slug = 'kazakhstan' AND p.template = 'certification' AND p.parent_id IS NULL;
SELECT p.slug, pt.locale, pt.hero_image, (JSON_UNQUOTE(pt.content) LIKE '%cl-sec%') AS landing FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug IN ('russia','kazakhstan') AND p.template = 'certification' AND p.parent_id IS NULL;
