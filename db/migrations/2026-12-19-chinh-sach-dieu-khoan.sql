-- 0183 (Brian duyet 19/12/2026): trang Chinh Sach Bao Mat /privacy-policy + Dieu Khoan Su Dung /terms-of-use (7 ngon ngu, simple, banner mac dinh).
--   Chay lai nhieu lan khong sao (INSERT neu chua co + UPDATE). Hoan tac: 2026-12-19-chinh-sach-dieu-khoan-hoantac.sql
SET NAMES utf8mb4;

-- privacy-policy
SET @pid := (SELECT MAX(id) + 1 FROM pages);
INSERT INTO pages (id, slug, template, parent_id, is_published, sort_order)
  SELECT @pid, 'privacy-policy', 'simple', NULL, 1, 90 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'privacy-policy');
SET @pid := (SELECT id FROM pages WHERE slug = 'privacy-policy' AND template = 'simple' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'vi', 'Chính Sách Bảo Mật', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">Chính sách này cho biết CERINS thu thập những dữ liệu cá nhân nào qua website, dùng vào việc gì, chia sẻ với ai, lưu bao lâu và bạn có những quyền gì đối với dữ liệu của mình.</p>
<p><strong>Cập nhật lần cuối:</strong> 19/12/2026</p>

<h2>1. Phạm Vi Áp Dụng</h2>
<p>Chính sách áp dụng cho website CERINS ở tất cả các ngôn ngữ: tiếng Việt, tiếng Anh, tiếng Hàn, tiếng Nga, tiếng Kazakh, tiếng Trung và tiếng Nhật. Chính sách không áp dụng cho website, ứng dụng hoặc nền tảng của bên khác mà website có liên kết đến.</p>
<p>Website do nhóm công ty CERINS cùng sử dụng. Trong chính sách này, “CERINS”, “chúng tôi” là các công ty thuộc nhóm CERINS, có văn phòng tại Seoul (trụ sở chính), Moscow, Almaty, Tashkent, Thượng Hải, Gujarat và Thành phố Hồ Chí Minh. CERINS cung cấp dịch vụ chứng nhận, giám định, hỗ trợ thử nghiệm và lập hồ sơ kỹ thuật.</p>

<h2>2. Đơn Vị Chịu Trách Nhiệm Về Dữ Liệu</h2>
<p>Website do CERINS Co., Ltd., trụ sở tại Seoul, Hàn Quốc, vận hành và chịu trách nhiệm chung về dữ liệu thu thập qua website. Văn phòng CERINS phụ trách quốc gia hoặc dịch vụ bạn hỏi cùng tiếp nhận và xử lý yêu cầu của bạn.</p>
<ul>
<li>Mọi vấn đề về dữ liệu cá nhân: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>Liên hệ chung: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. Dữ Liệu Chúng Tôi Thu Thập</h2>
<p>Website chỉ thu thập dữ liệu bạn tự nhập vào biểu mẫu, cùng một số dữ liệu kỹ thuật cần thiết để website hoạt động. Website không thu thập số căn cước, dữ liệu sức khỏe, dữ liệu sinh trắc học hay thông tin thẻ ngân hàng.</p>
<table class="tbl">
<tr><th>Khi Bạn</th><th>Dữ Liệu</th><th>Bắt Buộc</th></tr>
<tr><td>Gửi biểu mẫu Liên Hệ hoặc Yêu Cầu Báo Giá</td><td>Họ tên, email, số điện thoại, nội dung tin nhắn; tùy chọn: tên công ty, dịch vụ quan tâm, thị trường, chủ đề, phân loại yêu cầu, tệp đính kèm (tối đa 5 tệp, mỗi tệp 10 MB: PDF, Word, Excel, hình ảnh)</td><td>Họ tên, email, số điện thoại, nội dung là bắt buộc; thiếu thì không gửi được</td></tr>
<tr><td>Đăng ký tài khoản</td><td>Tên đăng nhập, mật khẩu, email (được xác minh bằng mã 6 số gửi qua email, hiệu lực 5 phút), tên công ty, điện thoại công ty, địa chỉ công ty, chức danh, quốc gia, loại tài khoản cá nhân hoặc doanh nghiệp, lựa chọn có nhận email hay không</td><td>Tất cả, trừ lựa chọn nhận email</td></tr>
<tr><td>Gửi yêu cầu dịch vụ khi đã đăng nhập</td><td>Tên công ty, người liên hệ, điện thoại, email, tên sản phẩm, mã HS, công dụng, mô tả; tệp tài liệu như hướng dẫn sử dụng, bản vẽ, chứng nhận hiện có; với dịch vụ giám định: ngày giờ, địa điểm, tên và số điện thoại người liên hệ tại hiện trường, ghi chú</td><td>Tùy loại dịch vụ, các ô có dấu * là bắt buộc</td></tr>
<tr><td>Gửi đánh giá mức độ hài lòng khi đã đăng nhập</td><td>Họ tên, công ty, email, điểm đánh giá, nhận xét</td><td>Theo biểu mẫu</td></tr>
<tr><td>Truy cập website</td><td>Địa chỉ IP, dùng tạm thời trong bộ nhớ máy chủ để chặn gửi biểu mẫu hàng loạt; cookie và dữ liệu lưu trên trình duyệt nêu ở Mục 6; nhật ký kỹ thuật của máy chủ, chỉ dùng để vận hành và bảo đảm an toàn cho website</td><td>Tự động</td></tr>
</table>
<p>Vui lòng không gửi dữ liệu cá nhân của người khác nếu chưa được họ cho phép, và không gửi dữ liệu nhạy cảm không cần thiết trong tin nhắn hoặc tệp đính kèm.</p>

<h2>4. Mục Đích Sử Dụng Dữ Liệu</h2>
<ul>
<li>Trả lời câu hỏi, gửi báo giá và thông tin về dịch vụ bạn yêu cầu.</li>
<li>Tạo và quản lý tài khoản, cho phép bạn đăng nhập, gửi và theo dõi yêu cầu dịch vụ.</li>
<li>Thực hiện yêu cầu dịch vụ, gửi email thông báo tình trạng yêu cầu.</li>
<li>Ghi nhận ý kiến đánh giá để cải thiện chất lượng dịch vụ.</li>
<li>Gửi email thông tin cho người đã chọn đồng ý nhận email khi đăng ký.</li>
<li>Đo lường hiệu quả quảng cáo trên Google, chỉ khi bạn bấm “Đồng Ý” ở thông báo cookie.</li>
<li>Bảo vệ website, chống gửi biểu mẫu tự động và lạm dụng.</li>
<li>Thực hiện nghĩa vụ theo quy định của pháp luật.</li>
</ul>
<p>Chúng tôi không bán dữ liệu cá nhân và không dùng dữ liệu để ra quyết định tự động có ảnh hưởng pháp lý đến bạn.</p>

<h2>5. Căn Cứ Xử Lý Dữ Liệu</h2>
<ul>
<li><strong>Sự đồng ý của bạn:</strong> khi bạn gửi biểu mẫu, đăng ký tài khoản, chọn nhận email hoặc chấp nhận cookie quảng cáo.</li>
<li><strong>Thực hiện thỏa thuận với bạn:</strong> khi xử lý yêu cầu dịch vụ, báo giá và hợp đồng.</li>
<li><strong>Nghĩa vụ pháp lý:</strong> khi pháp luật yêu cầu lưu giữ hoặc cung cấp dữ liệu.</li>
<li><strong>Lợi ích chính đáng của CERINS:</strong> bảo vệ an toàn website và chống lạm dụng, ở mức tối thiểu cần thiết.</li>
</ul>

<h2>6. Cookie Và Dữ Liệu Lưu Trên Trình Duyệt</h2>
<table class="tbl">
<tr><th>Tên</th><th>Loại</th><th>Mục Đích</th><th>Thời Hạn</th></tr>
<tr><td>cerins_uid</td><td>Cookie cần thiết</td><td>Giữ trạng thái đăng nhập; chỉ tạo khi bạn đăng nhập</td><td>7 ngày hoặc đến khi đăng xuất</td></tr>
<tr><td>cerins-cookie</td><td>Lưu trữ trên trình duyệt</td><td>Ghi nhớ bạn đã chọn Đồng Ý hay Từ Chối cookie</td><td>Đến khi bạn xóa dữ liệu trình duyệt</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>Lưu trữ trên trình duyệt</td><td>Không hiện lại thông báo tin tức trong 1 ngày; ghi nhớ kiểu xem danh sách tin</td><td>Đến khi bạn xóa dữ liệu trình duyệt</td></tr>
<tr><td>Thẻ Google Ads</td><td>Cookie quảng cáo của Google</td><td>Đo lường hiệu quả quảng cáo; chỉ tải sau khi bạn bấm “Đồng Ý”</td><td>Theo chính sách của Google</td></tr>
</table>
<p>Nếu bạn bấm “Từ Chối”, thẻ Google Ads không được tải. Bạn có thể thay đổi lựa chọn bất cứ lúc nào bằng nút “Cài Đặt Cookie” ở chân trang.</p>
<p>Trang Mạng Lưới Văn Phòng hiển thị bản đồ Google Maps; khi bản đồ được tải, Google nhận địa chỉ IP và thông tin trình duyệt của bạn. Bản đồ văn phòng Thượng Hải dùng Baidu Maps và chỉ tải khi bạn bấm xem.</p>

<h2>7. Ai Được Nhận Dữ Liệu</h2>
<ul>
<li><strong>Nhân viên CERINS có thẩm quyền</strong> tại văn phòng phụ trách yêu cầu của bạn và, khi cần phối hợp, tại văn phòng CERINS ở nước khác, kể cả trụ sở chính tại Hàn Quốc.</li>
<li><strong>Nhà cung cấp dịch vụ cho CERINS:</strong> dịch vụ máy chủ và dịch vụ email dùng để chuyển nội dung biểu mẫu đến hộp thư của CERINS.</li>
<li><strong>Google:</strong> chỉ dữ liệu cookie quảng cáo khi bạn đồng ý, và dữ liệu kỹ thuật khi tải bản đồ Google Maps.</li>
<li><strong>Tổ chức chứng nhận, phòng thử nghiệm hoặc đối tác khác:</strong> ở bước gửi yêu cầu qua website, CERINS không chuyển dữ liệu của bạn cho bên ngoài. Nếu sau khi xem xét yêu cầu và trao đổi với bạn, việc thực hiện dịch vụ cần đến các bên này, CERINS sẽ thông báo cho bạn vào thời điểm đó.</li>
<li><strong>Cơ quan nhà nước có thẩm quyền</strong> khi pháp luật yêu cầu.</li>
</ul>

<h2>8. Chuyển Dữ Liệu Ra Nước Ngoài</h2>
<p>Website dùng chung cho các văn phòng CERINS ở nhiều nước. Dữ liệu bạn gửi được lưu trên máy chủ do CERINS vận hành đặt tại Hàn Quốc và có thể được nhân viên CERINS ở các nước có văn phòng CERINS truy cập để xử lý yêu cầu. Vì vậy dữ liệu của bạn có thể được chuyển ra ngoài quốc gia nơi bạn sinh sống.</p>
<p>Khi chuyển dữ liệu ra nước ngoài, CERINS thực hiện các thủ tục mà pháp luật nơi thu thập dữ liệu yêu cầu, ví dụ lập hồ sơ đánh giá tác động chuyển dữ liệu cá nhân xuyên biên giới theo pháp luật Việt Nam.</p>

<h2>9. Thời Gian Lưu Trữ</h2>
<p>Chúng tôi chỉ lưu dữ liệu trong thời gian cần cho mục đích đã nêu, trừ khi pháp luật yêu cầu lưu lâu hơn.</p>
<ul>
<li>Yêu cầu liên hệ, báo giá và tệp đính kèm: trong thời gian cần thiết để xử lý yêu cầu và các trao đổi liên quan; xóa khi bạn yêu cầu hoặc khi không còn cần thiết.</li>
<li>Tài khoản: đến khi bạn yêu cầu xóa tài khoản hoặc khi tài khoản không còn cần thiết.</li>
<li>Hồ sơ yêu cầu dịch vụ: theo thời hạn lưu hồ sơ của hợp đồng và pháp luật liên quan.</li>
<li>Mã xác minh email: hết hiệu lực sau 5 phút.</li>
<li>Địa chỉ IP dùng chống gửi hàng loạt: chỉ giữ trong bộ nhớ máy chủ khoảng 10 phút, không ghi vào cơ sở dữ liệu.</li>
</ul>

<h2>10. Bảo Vệ Dữ Liệu</h2>
<ul>
<li>Mật khẩu được lưu dưới dạng mã hóa một chiều, CERINS không xem được mật khẩu của bạn.</li>
<li>Tệp đính kèm được lưu ở vùng lưu trữ riêng, không công khai trên website; chỉ tải được khi đăng nhập.</li>
<li>Chỉ nhân viên có tài khoản được cấp quyền mới xem được yêu cầu và hồ sơ.</li>
<li>Website giới hạn số lần gửi biểu mẫu để chống gửi tự động.</li>
</ul>
<p>Không có hệ thống nào an toàn tuyệt đối. Nếu xảy ra sự cố ảnh hưởng đến dữ liệu cá nhân, CERINS sẽ thông báo cho cơ quan có thẩm quyền và người bị ảnh hưởng theo quy định của pháp luật.</p>

<h2>11. Quyền Của Bạn</h2>
<p>Theo pháp luật áp dụng, bạn có quyền:</p>
<ul>
<li>Được biết về việc xử lý dữ liệu cá nhân của mình.</li>
<li>Đồng ý hoặc không đồng ý, và rút lại sự đồng ý.</li>
<li>Xem, chỉnh sửa hoặc yêu cầu chỉnh sửa dữ liệu.</li>
<li>Yêu cầu cung cấp, xóa, hạn chế xử lý dữ liệu; phản đối việc xử lý dữ liệu.</li>
<li>Khiếu nại, tố cáo, khởi kiện và yêu cầu bồi thường thiệt hại theo quy định của pháp luật.</li>
<li>Yêu cầu áp dụng biện pháp bảo vệ dữ liệu cá nhân của mình.</li>
</ul>
<p>Nếu bạn ở Liên minh châu Âu, bạn còn có quyền nhận dữ liệu của mình ở định dạng thông dụng để chuyển cho đơn vị khác, và quyền khiếu nại với cơ quan bảo vệ dữ liệu nơi bạn sinh sống hoặc làm việc. Người dùng ở các nước khác có các quyền theo pháp luật về dữ liệu cá nhân của nước đó.</p>
<p>Một số quyền có thể bị giới hạn khi pháp luật cho phép, ví dụ khi CERINS phải lưu hồ sơ theo nghĩa vụ pháp lý.</p>

<h2>12. Cách Thực Hiện Quyền</h2>
<p>Gửi email đến <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> từ địa chỉ email bạn đã dùng với CERINS, ghi rõ yêu cầu. Chúng tôi có thể đề nghị bạn cung cấp thêm thông tin để xác minh danh tính trước khi thực hiện.</p>
<p>CERINS phản hồi và thực hiện yêu cầu trong thời hạn pháp luật quy định. Với dữ liệu thu thập tại Việt Nam, CERINS phản hồi trong 02 ngày làm việc, sau đó thực hiện trong thời hạn theo từng loại yêu cầu, ví dụ 10 ngày đối với yêu cầu xem hoặc chỉnh sửa, 15 ngày đối với yêu cầu rút lại sự đồng ý hoặc hạn chế xử lý, 20 ngày đối với yêu cầu xóa.</p>

<h2>13. Rút Lại Sự Đồng Ý</h2>
<p>Bạn có thể rút lại sự đồng ý bất cứ lúc nào bằng cách gửi email đến <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Với cookie quảng cáo, xem cách thay đổi lựa chọn ở Mục 6. Việc rút lại sự đồng ý không ảnh hưởng đến việc xử lý đã thực hiện trước đó.</p>

<h2>14. Trẻ Em</h2>
<p>Website dành cho doanh nghiệp và người làm việc trong lĩnh vực chứng nhận, giám định, không dành cho trẻ em. Chúng tôi không cố ý thu thập dữ liệu của trẻ em. Nếu cha mẹ hoặc người giám hộ biết trẻ em đã gửi dữ liệu qua website, vui lòng liên hệ để chúng tôi xóa.</p>

<h2>15. Nền Tảng Bên Ngoài</h2>
<p>Website có liên kết đến Zalo, WhatsApp, WeChat, Facebook, LinkedIn, cổng tra cứu chứng nhận và các website khác. Khi bạn bấm các liên kết này, hoặc gửi hồ sơ ứng tuyển qua email, Zalo hay WhatsApp, dữ liệu bạn chia sẻ được xử lý cả theo chính sách của nền tảng đó. CERINS không kiểm soát cách các nền tảng này xử lý dữ liệu.</p>

<h2>16. Thay Đổi Chính Sách</h2>
<p>Chúng tôi có thể cập nhật chính sách này khi website hoặc pháp luật thay đổi. Ngày cập nhật được ghi ở đầu trang. Nếu thay đổi làm ảnh hưởng đáng kể đến quyền của bạn, chúng tôi sẽ thông báo trên website.</p>

<h2>17. Liên Hệ</h2>
<p>Câu hỏi về dữ liệu cá nhân: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Các câu hỏi khác: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), 'Chính Sách Bảo Mật', 'CERINS thu thập dữ liệu cá nhân nào qua website, dùng vào việc gì, chia sẻ với ai, lưu bao lâu và quyền của bạn đối với dữ liệu.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'vi');
UPDATE page_translations SET title = 'Chính Sách Bảo Mật', content = JSON_QUOTE('<p class="lead">Chính sách này cho biết CERINS thu thập những dữ liệu cá nhân nào qua website, dùng vào việc gì, chia sẻ với ai, lưu bao lâu và bạn có những quyền gì đối với dữ liệu của mình.</p>
<p><strong>Cập nhật lần cuối:</strong> 19/12/2026</p>

<h2>1. Phạm Vi Áp Dụng</h2>
<p>Chính sách áp dụng cho website CERINS ở tất cả các ngôn ngữ: tiếng Việt, tiếng Anh, tiếng Hàn, tiếng Nga, tiếng Kazakh, tiếng Trung và tiếng Nhật. Chính sách không áp dụng cho website, ứng dụng hoặc nền tảng của bên khác mà website có liên kết đến.</p>
<p>Website do nhóm công ty CERINS cùng sử dụng. Trong chính sách này, “CERINS”, “chúng tôi” là các công ty thuộc nhóm CERINS, có văn phòng tại Seoul (trụ sở chính), Moscow, Almaty, Tashkent, Thượng Hải, Gujarat và Thành phố Hồ Chí Minh. CERINS cung cấp dịch vụ chứng nhận, giám định, hỗ trợ thử nghiệm và lập hồ sơ kỹ thuật.</p>

<h2>2. Đơn Vị Chịu Trách Nhiệm Về Dữ Liệu</h2>
<p>Website do CERINS Co., Ltd., trụ sở tại Seoul, Hàn Quốc, vận hành và chịu trách nhiệm chung về dữ liệu thu thập qua website. Văn phòng CERINS phụ trách quốc gia hoặc dịch vụ bạn hỏi cùng tiếp nhận và xử lý yêu cầu của bạn.</p>
<ul>
<li>Mọi vấn đề về dữ liệu cá nhân: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>Liên hệ chung: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. Dữ Liệu Chúng Tôi Thu Thập</h2>
<p>Website chỉ thu thập dữ liệu bạn tự nhập vào biểu mẫu, cùng một số dữ liệu kỹ thuật cần thiết để website hoạt động. Website không thu thập số căn cước, dữ liệu sức khỏe, dữ liệu sinh trắc học hay thông tin thẻ ngân hàng.</p>
<table class="tbl">
<tr><th>Khi Bạn</th><th>Dữ Liệu</th><th>Bắt Buộc</th></tr>
<tr><td>Gửi biểu mẫu Liên Hệ hoặc Yêu Cầu Báo Giá</td><td>Họ tên, email, số điện thoại, nội dung tin nhắn; tùy chọn: tên công ty, dịch vụ quan tâm, thị trường, chủ đề, phân loại yêu cầu, tệp đính kèm (tối đa 5 tệp, mỗi tệp 10 MB: PDF, Word, Excel, hình ảnh)</td><td>Họ tên, email, số điện thoại, nội dung là bắt buộc; thiếu thì không gửi được</td></tr>
<tr><td>Đăng ký tài khoản</td><td>Tên đăng nhập, mật khẩu, email (được xác minh bằng mã 6 số gửi qua email, hiệu lực 5 phút), tên công ty, điện thoại công ty, địa chỉ công ty, chức danh, quốc gia, loại tài khoản cá nhân hoặc doanh nghiệp, lựa chọn có nhận email hay không</td><td>Tất cả, trừ lựa chọn nhận email</td></tr>
<tr><td>Gửi yêu cầu dịch vụ khi đã đăng nhập</td><td>Tên công ty, người liên hệ, điện thoại, email, tên sản phẩm, mã HS, công dụng, mô tả; tệp tài liệu như hướng dẫn sử dụng, bản vẽ, chứng nhận hiện có; với dịch vụ giám định: ngày giờ, địa điểm, tên và số điện thoại người liên hệ tại hiện trường, ghi chú</td><td>Tùy loại dịch vụ, các ô có dấu * là bắt buộc</td></tr>
<tr><td>Gửi đánh giá mức độ hài lòng khi đã đăng nhập</td><td>Họ tên, công ty, email, điểm đánh giá, nhận xét</td><td>Theo biểu mẫu</td></tr>
<tr><td>Truy cập website</td><td>Địa chỉ IP, dùng tạm thời trong bộ nhớ máy chủ để chặn gửi biểu mẫu hàng loạt; cookie và dữ liệu lưu trên trình duyệt nêu ở Mục 6; nhật ký kỹ thuật của máy chủ, chỉ dùng để vận hành và bảo đảm an toàn cho website</td><td>Tự động</td></tr>
</table>
<p>Vui lòng không gửi dữ liệu cá nhân của người khác nếu chưa được họ cho phép, và không gửi dữ liệu nhạy cảm không cần thiết trong tin nhắn hoặc tệp đính kèm.</p>

<h2>4. Mục Đích Sử Dụng Dữ Liệu</h2>
<ul>
<li>Trả lời câu hỏi, gửi báo giá và thông tin về dịch vụ bạn yêu cầu.</li>
<li>Tạo và quản lý tài khoản, cho phép bạn đăng nhập, gửi và theo dõi yêu cầu dịch vụ.</li>
<li>Thực hiện yêu cầu dịch vụ, gửi email thông báo tình trạng yêu cầu.</li>
<li>Ghi nhận ý kiến đánh giá để cải thiện chất lượng dịch vụ.</li>
<li>Gửi email thông tin cho người đã chọn đồng ý nhận email khi đăng ký.</li>
<li>Đo lường hiệu quả quảng cáo trên Google, chỉ khi bạn bấm “Đồng Ý” ở thông báo cookie.</li>
<li>Bảo vệ website, chống gửi biểu mẫu tự động và lạm dụng.</li>
<li>Thực hiện nghĩa vụ theo quy định của pháp luật.</li>
</ul>
<p>Chúng tôi không bán dữ liệu cá nhân và không dùng dữ liệu để ra quyết định tự động có ảnh hưởng pháp lý đến bạn.</p>

<h2>5. Căn Cứ Xử Lý Dữ Liệu</h2>
<ul>
<li><strong>Sự đồng ý của bạn:</strong> khi bạn gửi biểu mẫu, đăng ký tài khoản, chọn nhận email hoặc chấp nhận cookie quảng cáo.</li>
<li><strong>Thực hiện thỏa thuận với bạn:</strong> khi xử lý yêu cầu dịch vụ, báo giá và hợp đồng.</li>
<li><strong>Nghĩa vụ pháp lý:</strong> khi pháp luật yêu cầu lưu giữ hoặc cung cấp dữ liệu.</li>
<li><strong>Lợi ích chính đáng của CERINS:</strong> bảo vệ an toàn website và chống lạm dụng, ở mức tối thiểu cần thiết.</li>
</ul>

<h2>6. Cookie Và Dữ Liệu Lưu Trên Trình Duyệt</h2>
<table class="tbl">
<tr><th>Tên</th><th>Loại</th><th>Mục Đích</th><th>Thời Hạn</th></tr>
<tr><td>cerins_uid</td><td>Cookie cần thiết</td><td>Giữ trạng thái đăng nhập; chỉ tạo khi bạn đăng nhập</td><td>7 ngày hoặc đến khi đăng xuất</td></tr>
<tr><td>cerins-cookie</td><td>Lưu trữ trên trình duyệt</td><td>Ghi nhớ bạn đã chọn Đồng Ý hay Từ Chối cookie</td><td>Đến khi bạn xóa dữ liệu trình duyệt</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>Lưu trữ trên trình duyệt</td><td>Không hiện lại thông báo tin tức trong 1 ngày; ghi nhớ kiểu xem danh sách tin</td><td>Đến khi bạn xóa dữ liệu trình duyệt</td></tr>
<tr><td>Thẻ Google Ads</td><td>Cookie quảng cáo của Google</td><td>Đo lường hiệu quả quảng cáo; chỉ tải sau khi bạn bấm “Đồng Ý”</td><td>Theo chính sách của Google</td></tr>
</table>
<p>Nếu bạn bấm “Từ Chối”, thẻ Google Ads không được tải. Bạn có thể thay đổi lựa chọn bất cứ lúc nào bằng nút “Cài Đặt Cookie” ở chân trang.</p>
<p>Trang Mạng Lưới Văn Phòng hiển thị bản đồ Google Maps; khi bản đồ được tải, Google nhận địa chỉ IP và thông tin trình duyệt của bạn. Bản đồ văn phòng Thượng Hải dùng Baidu Maps và chỉ tải khi bạn bấm xem.</p>

<h2>7. Ai Được Nhận Dữ Liệu</h2>
<ul>
<li><strong>Nhân viên CERINS có thẩm quyền</strong> tại văn phòng phụ trách yêu cầu của bạn và, khi cần phối hợp, tại văn phòng CERINS ở nước khác, kể cả trụ sở chính tại Hàn Quốc.</li>
<li><strong>Nhà cung cấp dịch vụ cho CERINS:</strong> dịch vụ máy chủ và dịch vụ email dùng để chuyển nội dung biểu mẫu đến hộp thư của CERINS.</li>
<li><strong>Google:</strong> chỉ dữ liệu cookie quảng cáo khi bạn đồng ý, và dữ liệu kỹ thuật khi tải bản đồ Google Maps.</li>
<li><strong>Tổ chức chứng nhận, phòng thử nghiệm hoặc đối tác khác:</strong> ở bước gửi yêu cầu qua website, CERINS không chuyển dữ liệu của bạn cho bên ngoài. Nếu sau khi xem xét yêu cầu và trao đổi với bạn, việc thực hiện dịch vụ cần đến các bên này, CERINS sẽ thông báo cho bạn vào thời điểm đó.</li>
<li><strong>Cơ quan nhà nước có thẩm quyền</strong> khi pháp luật yêu cầu.</li>
</ul>

<h2>8. Chuyển Dữ Liệu Ra Nước Ngoài</h2>
<p>Website dùng chung cho các văn phòng CERINS ở nhiều nước. Dữ liệu bạn gửi được lưu trên máy chủ do CERINS vận hành đặt tại Hàn Quốc và có thể được nhân viên CERINS ở các nước có văn phòng CERINS truy cập để xử lý yêu cầu. Vì vậy dữ liệu của bạn có thể được chuyển ra ngoài quốc gia nơi bạn sinh sống.</p>
<p>Khi chuyển dữ liệu ra nước ngoài, CERINS thực hiện các thủ tục mà pháp luật nơi thu thập dữ liệu yêu cầu, ví dụ lập hồ sơ đánh giá tác động chuyển dữ liệu cá nhân xuyên biên giới theo pháp luật Việt Nam.</p>

<h2>9. Thời Gian Lưu Trữ</h2>
<p>Chúng tôi chỉ lưu dữ liệu trong thời gian cần cho mục đích đã nêu, trừ khi pháp luật yêu cầu lưu lâu hơn.</p>
<ul>
<li>Yêu cầu liên hệ, báo giá và tệp đính kèm: trong thời gian cần thiết để xử lý yêu cầu và các trao đổi liên quan; xóa khi bạn yêu cầu hoặc khi không còn cần thiết.</li>
<li>Tài khoản: đến khi bạn yêu cầu xóa tài khoản hoặc khi tài khoản không còn cần thiết.</li>
<li>Hồ sơ yêu cầu dịch vụ: theo thời hạn lưu hồ sơ của hợp đồng và pháp luật liên quan.</li>
<li>Mã xác minh email: hết hiệu lực sau 5 phút.</li>
<li>Địa chỉ IP dùng chống gửi hàng loạt: chỉ giữ trong bộ nhớ máy chủ khoảng 10 phút, không ghi vào cơ sở dữ liệu.</li>
</ul>

<h2>10. Bảo Vệ Dữ Liệu</h2>
<ul>
<li>Mật khẩu được lưu dưới dạng mã hóa một chiều, CERINS không xem được mật khẩu của bạn.</li>
<li>Tệp đính kèm được lưu ở vùng lưu trữ riêng, không công khai trên website; chỉ tải được khi đăng nhập.</li>
<li>Chỉ nhân viên có tài khoản được cấp quyền mới xem được yêu cầu và hồ sơ.</li>
<li>Website giới hạn số lần gửi biểu mẫu để chống gửi tự động.</li>
</ul>
<p>Không có hệ thống nào an toàn tuyệt đối. Nếu xảy ra sự cố ảnh hưởng đến dữ liệu cá nhân, CERINS sẽ thông báo cho cơ quan có thẩm quyền và người bị ảnh hưởng theo quy định của pháp luật.</p>

<h2>11. Quyền Của Bạn</h2>
<p>Theo pháp luật áp dụng, bạn có quyền:</p>
<ul>
<li>Được biết về việc xử lý dữ liệu cá nhân của mình.</li>
<li>Đồng ý hoặc không đồng ý, và rút lại sự đồng ý.</li>
<li>Xem, chỉnh sửa hoặc yêu cầu chỉnh sửa dữ liệu.</li>
<li>Yêu cầu cung cấp, xóa, hạn chế xử lý dữ liệu; phản đối việc xử lý dữ liệu.</li>
<li>Khiếu nại, tố cáo, khởi kiện và yêu cầu bồi thường thiệt hại theo quy định của pháp luật.</li>
<li>Yêu cầu áp dụng biện pháp bảo vệ dữ liệu cá nhân của mình.</li>
</ul>
<p>Nếu bạn ở Liên minh châu Âu, bạn còn có quyền nhận dữ liệu của mình ở định dạng thông dụng để chuyển cho đơn vị khác, và quyền khiếu nại với cơ quan bảo vệ dữ liệu nơi bạn sinh sống hoặc làm việc. Người dùng ở các nước khác có các quyền theo pháp luật về dữ liệu cá nhân của nước đó.</p>
<p>Một số quyền có thể bị giới hạn khi pháp luật cho phép, ví dụ khi CERINS phải lưu hồ sơ theo nghĩa vụ pháp lý.</p>

<h2>12. Cách Thực Hiện Quyền</h2>
<p>Gửi email đến <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> từ địa chỉ email bạn đã dùng với CERINS, ghi rõ yêu cầu. Chúng tôi có thể đề nghị bạn cung cấp thêm thông tin để xác minh danh tính trước khi thực hiện.</p>
<p>CERINS phản hồi và thực hiện yêu cầu trong thời hạn pháp luật quy định. Với dữ liệu thu thập tại Việt Nam, CERINS phản hồi trong 02 ngày làm việc, sau đó thực hiện trong thời hạn theo từng loại yêu cầu, ví dụ 10 ngày đối với yêu cầu xem hoặc chỉnh sửa, 15 ngày đối với yêu cầu rút lại sự đồng ý hoặc hạn chế xử lý, 20 ngày đối với yêu cầu xóa.</p>

<h2>13. Rút Lại Sự Đồng Ý</h2>
<p>Bạn có thể rút lại sự đồng ý bất cứ lúc nào bằng cách gửi email đến <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Với cookie quảng cáo, xem cách thay đổi lựa chọn ở Mục 6. Việc rút lại sự đồng ý không ảnh hưởng đến việc xử lý đã thực hiện trước đó.</p>

<h2>14. Trẻ Em</h2>
<p>Website dành cho doanh nghiệp và người làm việc trong lĩnh vực chứng nhận, giám định, không dành cho trẻ em. Chúng tôi không cố ý thu thập dữ liệu của trẻ em. Nếu cha mẹ hoặc người giám hộ biết trẻ em đã gửi dữ liệu qua website, vui lòng liên hệ để chúng tôi xóa.</p>

<h2>15. Nền Tảng Bên Ngoài</h2>
<p>Website có liên kết đến Zalo, WhatsApp, WeChat, Facebook, LinkedIn, cổng tra cứu chứng nhận và các website khác. Khi bạn bấm các liên kết này, hoặc gửi hồ sơ ứng tuyển qua email, Zalo hay WhatsApp, dữ liệu bạn chia sẻ được xử lý cả theo chính sách của nền tảng đó. CERINS không kiểm soát cách các nền tảng này xử lý dữ liệu.</p>

<h2>16. Thay Đổi Chính Sách</h2>
<p>Chúng tôi có thể cập nhật chính sách này khi website hoặc pháp luật thay đổi. Ngày cập nhật được ghi ở đầu trang. Nếu thay đổi làm ảnh hưởng đáng kể đến quyền của bạn, chúng tôi sẽ thông báo trên website.</p>

<h2>17. Liên Hệ</h2>
<p>Câu hỏi về dữ liệu cá nhân: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Các câu hỏi khác: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), meta_title = 'Chính Sách Bảo Mật', meta_description = 'CERINS thu thập dữ liệu cá nhân nào qua website, dùng vào việc gì, chia sẻ với ai, lưu bao lâu và quyền của bạn đối với dữ liệu.'
  WHERE page_id = @pid AND locale = 'vi';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'en', 'Privacy Policy', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">This policy explains what personal data CERINS collects through this website, what it is used for, who it is shared with, how long it is kept and what rights you have over your data.</p>
<p><strong>Last updated:</strong> 19 December 2026</p>

<h2>1. Scope</h2>
<p>This policy applies to the CERINS website in all of its languages: Vietnamese, English, Korean, Russian, Kazakh, Chinese and Japanese. It does not apply to websites, applications or platforms of other parties that this website links to.</p>
<p>The website is shared by the CERINS group of companies. In this policy, “CERINS”, “we” and “us” mean the companies of the CERINS group, with offices in Seoul (head office), Moscow, Almaty, Tashkent, Shanghai, Gujarat and Ho Chi Minh City. CERINS provides certification, inspection, testing support and technical documentation services.</p>

<h2>2. Who is responsible for your data</h2>
<p>The website is operated by CERINS Co., Ltd., headquartered in Seoul, Republic of Korea, which is generally responsible for the data collected through the website. The CERINS office in charge of the country or service you ask about also receives and handles your request.</p>
<ul>
<li>All personal data matters: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>General enquiries: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. Data we collect</h2>
<p>The website only collects the data you enter in forms yourself, together with some technical data needed for the website to work. The website does not collect identity card numbers, health data, biometric data or bank card details.</p>
<table class="tbl">
<tr><th>When you</th><th>Data</th><th>Required</th></tr>
<tr><td>Submit the Contact or Request a Quote form</td><td>Full name, email, phone number, message; optional: company name, service of interest, market, subject, request category, attachments (up to 5 files, 10 MB each: PDF, Word, Excel, images)</td><td>Full name, email, phone number and message are required; the form cannot be sent without them</td></tr>
<tr><td>Register an account</td><td>Username, password, email (verified with a 6-digit code sent by email, valid for 5 minutes), company name, company phone, company address, job title, country, account type (individual or business), choice of whether to receive emails</td><td>All, except the choice to receive emails</td></tr>
<tr><td>Submit a service request while logged in</td><td>Company name, contact person, phone, email, product name, HS code, intended use, description; documents such as user manuals, drawings, existing certificates; for inspection services: date and time, location, name and phone number of the on-site contact person, notes</td><td>Depends on the service; fields marked * are required</td></tr>
<tr><td>Submit a satisfaction survey while logged in</td><td>Full name, company, email, rating, comments</td><td>As shown on the form</td></tr>
<tr><td>Visit the website</td><td>IP address, used temporarily in server memory to block bulk form submissions; cookies and browser storage described in Section 6; server technical logs, used only to operate the website and keep it secure</td><td>Automatic</td></tr>
</table>
<p>Please do not send other people’s personal data without their permission, and do not include unnecessary sensitive data in messages or attachments.</p>

<h2>4. How we use your data</h2>
<ul>
<li>To answer your questions and send quotations and information about the services you request.</li>
<li>To create and manage your account and allow you to log in, submit and track service requests.</li>
<li>To carry out service requests and send email notifications about the status of your request.</li>
<li>To record your feedback in order to improve the quality of our services.</li>
<li>To send information emails to users who chose to receive emails when registering.</li>
<li>To measure the effectiveness of advertising on Google, only if you click “Accept” on the cookie notice.</li>
<li>To protect the website and prevent automated form submissions and abuse.</li>
<li>To comply with legal obligations.</li>
</ul>
<p>We do not sell personal data and do not use it for automated decision-making that has legal effects on you.</p>

<h2>5. Legal basis for processing</h2>
<ul>
<li><strong>Your consent:</strong> when you submit a form, register an account, choose to receive emails or accept advertising cookies.</li>
<li><strong>Performance of an agreement with you:</strong> when handling service requests, quotations and contracts.</li>
<li><strong>Legal obligation:</strong> when the law requires us to retain or disclose data.</li>
<li><strong>Legitimate interests of CERINS:</strong> keeping the website secure and preventing abuse, to the minimum extent necessary.</li>
</ul>

<h2>6. Cookies and browser storage</h2>
<table class="tbl">
<tr><th>Name</th><th>Type</th><th>Purpose</th><th>Duration</th></tr>
<tr><td>cerins_uid</td><td>Strictly necessary cookie</td><td>Keeps you logged in; created only when you log in</td><td>7 days or until you log out</td></tr>
<tr><td>cerins-cookie</td><td>Browser storage</td><td>Remembers whether you chose Accept or Reject for cookies</td><td>Until you clear your browser data</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>Browser storage</td><td>Prevents the news notice from showing again for 1 day; remembers your news list view</td><td>Until you clear your browser data</td></tr>
<tr><td>Google Ads tag</td><td>Google advertising cookie</td><td>Measures advertising effectiveness; loaded only after you click “Accept”</td><td>According to Google’s policies</td></tr>
</table>
<p>If you click “Reject”, the Google Ads tag is not loaded. You can change your choice at any time using the “Cookie Settings” button in the footer.</p>
<p>The Network page displays a Google Maps map; when the map loads, Google receives your IP address and browser information. The map of the Shanghai office uses Baidu Maps and is loaded only when you click to view it.</p>

<h2>7. Who receives your data</h2>
<ul>
<li><strong>Authorised CERINS staff</strong> at the office handling your request and, where coordination is needed, at CERINS offices in other countries, including the head office in Korea.</li>
<li><strong>Service providers to CERINS:</strong> server hosting and the email service used to deliver form submissions to CERINS mailboxes.</li>
<li><strong>Google:</strong> only advertising cookie data when you consent, and technical data when the Google Maps map loads.</li>
<li><strong>Certification bodies, testing laboratories or other partners:</strong> at the stage of submitting a request through the website, CERINS does not transfer your data to any outside party. If, after reviewing your request and discussing it with you, the service requires these parties, CERINS will inform you at that time.</li>
<li><strong>Competent public authorities</strong> when required by law.</li>
</ul>

<h2>8. International data transfers</h2>
<p>The website is shared by CERINS offices in several countries. The data you submit is stored on a server operated by CERINS in the Republic of Korea and may be accessed by CERINS staff in the countries where CERINS has offices in order to handle your request. Your data may therefore be transferred outside the country where you live.</p>
<p>When transferring data abroad, CERINS carries out the procedures required by the law of the place where the data is collected, for example preparing a cross-border personal data transfer impact assessment dossier under Vietnamese law.</p>

<h2>9. How long we keep your data</h2>
<p>We keep data only for as long as needed for the purposes described, unless the law requires a longer period.</p>
<ul>
<li>Contact requests, quotation requests and attachments: for as long as needed to handle the request and related communication; deleted at your request or when no longer needed.</li>
<li>Accounts: until you request deletion of your account or the account is no longer needed.</li>
<li>Service request records: for the record retention period under the contract and applicable law.</li>
<li>Email verification codes: expire after 5 minutes.</li>
<li>IP addresses used to prevent bulk submissions: kept in server memory only for about 10 minutes and not written to the database.</li>
</ul>

<h2>10. How we protect your data</h2>
<ul>
<li>Passwords are stored using one-way encryption; CERINS cannot see your password.</li>
<li>Attachments are stored in a separate storage area that is not publicly accessible on the website; they can only be downloaded after logging in.</li>
<li>Only staff with authorised accounts can view requests and records.</li>
<li>The website limits the number of form submissions to prevent automated sending.</li>
</ul>
<p>No system is completely secure. If an incident affects personal data, CERINS will notify the competent authorities and the affected individuals as required by law.</p>

<h2>11. Your rights</h2>
<p>Under applicable law, you have the right to:</p>
<ul>
<li>Be informed about the processing of your personal data.</li>
<li>Give or refuse consent, and withdraw your consent.</li>
<li>Access and correct your data, or request its correction.</li>
<li>Request the provision or deletion of your data or the restriction of its processing; object to the processing of your data.</li>
<li>Lodge complaints and denunciations, bring legal action and claim compensation for damage as provided by law.</li>
<li>Request the application of measures to protect your personal data.</li>
</ul>
<p>If you are in the European Union, you also have the right to receive your data in a commonly used format in order to transfer it to another organisation, and the right to lodge a complaint with the data protection authority where you live or work. Users in other countries have the rights provided by the personal data laws of their country.</p>
<p>Some rights may be limited where the law allows, for example when CERINS must retain records to meet a legal obligation.</p>

<h2>12. How to exercise your rights</h2>
<p>Send an email to <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> from the email address you have used with CERINS, clearly stating your request. We may ask you for additional information to verify your identity before acting on it.</p>
<p>CERINS responds to and carries out requests within the time limits set by law. For data collected in Vietnam, CERINS responds within 02 working days and then carries out the request within the time limit for each type of request, for example 10 days for requests to access or correct data, 15 days for requests to withdraw consent or restrict processing, and 20 days for deletion requests.</p>

<h2>13. Withdrawing consent</h2>
<p>You can withdraw your consent at any time by sending an email to <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. For advertising cookies, see Section 6 for how to change your choice. Withdrawing consent does not affect processing carried out before the withdrawal.</p>

<h2>14. Children</h2>
<p>The website is intended for businesses and people working in certification and inspection, not for children. We do not knowingly collect data from children. If a parent or guardian becomes aware that a child has submitted data through the website, please contact us so that we can delete it.</p>

<h2>15. External platforms</h2>
<p>The website contains links to Zalo, WhatsApp, WeChat, Facebook, LinkedIn, the certificate verification portal and other websites. When you click these links, or send a job application by email, Zalo or WhatsApp, the data you share is also processed under the policies of that platform. CERINS does not control how these platforms process data.</p>

<h2>16. Changes to this policy</h2>
<p>We may update this policy when the website or the law changes. The date of the latest update is shown at the top of the page. If a change significantly affects your rights, we will announce it on the website.</p>

<h2>17. Contact</h2>
<p>Questions about personal data: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Other questions: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), 'Privacy Policy', 'What personal data CERINS collects through its website, how it is used and shared, how long it is kept and your rights over your data.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'en');
UPDATE page_translations SET title = 'Privacy Policy', content = JSON_QUOTE('<p class="lead">This policy explains what personal data CERINS collects through this website, what it is used for, who it is shared with, how long it is kept and what rights you have over your data.</p>
<p><strong>Last updated:</strong> 19 December 2026</p>

<h2>1. Scope</h2>
<p>This policy applies to the CERINS website in all of its languages: Vietnamese, English, Korean, Russian, Kazakh, Chinese and Japanese. It does not apply to websites, applications or platforms of other parties that this website links to.</p>
<p>The website is shared by the CERINS group of companies. In this policy, “CERINS”, “we” and “us” mean the companies of the CERINS group, with offices in Seoul (head office), Moscow, Almaty, Tashkent, Shanghai, Gujarat and Ho Chi Minh City. CERINS provides certification, inspection, testing support and technical documentation services.</p>

<h2>2. Who is responsible for your data</h2>
<p>The website is operated by CERINS Co., Ltd., headquartered in Seoul, Republic of Korea, which is generally responsible for the data collected through the website. The CERINS office in charge of the country or service you ask about also receives and handles your request.</p>
<ul>
<li>All personal data matters: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>General enquiries: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. Data we collect</h2>
<p>The website only collects the data you enter in forms yourself, together with some technical data needed for the website to work. The website does not collect identity card numbers, health data, biometric data or bank card details.</p>
<table class="tbl">
<tr><th>When you</th><th>Data</th><th>Required</th></tr>
<tr><td>Submit the Contact or Request a Quote form</td><td>Full name, email, phone number, message; optional: company name, service of interest, market, subject, request category, attachments (up to 5 files, 10 MB each: PDF, Word, Excel, images)</td><td>Full name, email, phone number and message are required; the form cannot be sent without them</td></tr>
<tr><td>Register an account</td><td>Username, password, email (verified with a 6-digit code sent by email, valid for 5 minutes), company name, company phone, company address, job title, country, account type (individual or business), choice of whether to receive emails</td><td>All, except the choice to receive emails</td></tr>
<tr><td>Submit a service request while logged in</td><td>Company name, contact person, phone, email, product name, HS code, intended use, description; documents such as user manuals, drawings, existing certificates; for inspection services: date and time, location, name and phone number of the on-site contact person, notes</td><td>Depends on the service; fields marked * are required</td></tr>
<tr><td>Submit a satisfaction survey while logged in</td><td>Full name, company, email, rating, comments</td><td>As shown on the form</td></tr>
<tr><td>Visit the website</td><td>IP address, used temporarily in server memory to block bulk form submissions; cookies and browser storage described in Section 6; server technical logs, used only to operate the website and keep it secure</td><td>Automatic</td></tr>
</table>
<p>Please do not send other people’s personal data without their permission, and do not include unnecessary sensitive data in messages or attachments.</p>

<h2>4. How we use your data</h2>
<ul>
<li>To answer your questions and send quotations and information about the services you request.</li>
<li>To create and manage your account and allow you to log in, submit and track service requests.</li>
<li>To carry out service requests and send email notifications about the status of your request.</li>
<li>To record your feedback in order to improve the quality of our services.</li>
<li>To send information emails to users who chose to receive emails when registering.</li>
<li>To measure the effectiveness of advertising on Google, only if you click “Accept” on the cookie notice.</li>
<li>To protect the website and prevent automated form submissions and abuse.</li>
<li>To comply with legal obligations.</li>
</ul>
<p>We do not sell personal data and do not use it for automated decision-making that has legal effects on you.</p>

<h2>5. Legal basis for processing</h2>
<ul>
<li><strong>Your consent:</strong> when you submit a form, register an account, choose to receive emails or accept advertising cookies.</li>
<li><strong>Performance of an agreement with you:</strong> when handling service requests, quotations and contracts.</li>
<li><strong>Legal obligation:</strong> when the law requires us to retain or disclose data.</li>
<li><strong>Legitimate interests of CERINS:</strong> keeping the website secure and preventing abuse, to the minimum extent necessary.</li>
</ul>

<h2>6. Cookies and browser storage</h2>
<table class="tbl">
<tr><th>Name</th><th>Type</th><th>Purpose</th><th>Duration</th></tr>
<tr><td>cerins_uid</td><td>Strictly necessary cookie</td><td>Keeps you logged in; created only when you log in</td><td>7 days or until you log out</td></tr>
<tr><td>cerins-cookie</td><td>Browser storage</td><td>Remembers whether you chose Accept or Reject for cookies</td><td>Until you clear your browser data</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>Browser storage</td><td>Prevents the news notice from showing again for 1 day; remembers your news list view</td><td>Until you clear your browser data</td></tr>
<tr><td>Google Ads tag</td><td>Google advertising cookie</td><td>Measures advertising effectiveness; loaded only after you click “Accept”</td><td>According to Google’s policies</td></tr>
</table>
<p>If you click “Reject”, the Google Ads tag is not loaded. You can change your choice at any time using the “Cookie Settings” button in the footer.</p>
<p>The Network page displays a Google Maps map; when the map loads, Google receives your IP address and browser information. The map of the Shanghai office uses Baidu Maps and is loaded only when you click to view it.</p>

<h2>7. Who receives your data</h2>
<ul>
<li><strong>Authorised CERINS staff</strong> at the office handling your request and, where coordination is needed, at CERINS offices in other countries, including the head office in Korea.</li>
<li><strong>Service providers to CERINS:</strong> server hosting and the email service used to deliver form submissions to CERINS mailboxes.</li>
<li><strong>Google:</strong> only advertising cookie data when you consent, and technical data when the Google Maps map loads.</li>
<li><strong>Certification bodies, testing laboratories or other partners:</strong> at the stage of submitting a request through the website, CERINS does not transfer your data to any outside party. If, after reviewing your request and discussing it with you, the service requires these parties, CERINS will inform you at that time.</li>
<li><strong>Competent public authorities</strong> when required by law.</li>
</ul>

<h2>8. International data transfers</h2>
<p>The website is shared by CERINS offices in several countries. The data you submit is stored on a server operated by CERINS in the Republic of Korea and may be accessed by CERINS staff in the countries where CERINS has offices in order to handle your request. Your data may therefore be transferred outside the country where you live.</p>
<p>When transferring data abroad, CERINS carries out the procedures required by the law of the place where the data is collected, for example preparing a cross-border personal data transfer impact assessment dossier under Vietnamese law.</p>

<h2>9. How long we keep your data</h2>
<p>We keep data only for as long as needed for the purposes described, unless the law requires a longer period.</p>
<ul>
<li>Contact requests, quotation requests and attachments: for as long as needed to handle the request and related communication; deleted at your request or when no longer needed.</li>
<li>Accounts: until you request deletion of your account or the account is no longer needed.</li>
<li>Service request records: for the record retention period under the contract and applicable law.</li>
<li>Email verification codes: expire after 5 minutes.</li>
<li>IP addresses used to prevent bulk submissions: kept in server memory only for about 10 minutes and not written to the database.</li>
</ul>

<h2>10. How we protect your data</h2>
<ul>
<li>Passwords are stored using one-way encryption; CERINS cannot see your password.</li>
<li>Attachments are stored in a separate storage area that is not publicly accessible on the website; they can only be downloaded after logging in.</li>
<li>Only staff with authorised accounts can view requests and records.</li>
<li>The website limits the number of form submissions to prevent automated sending.</li>
</ul>
<p>No system is completely secure. If an incident affects personal data, CERINS will notify the competent authorities and the affected individuals as required by law.</p>

<h2>11. Your rights</h2>
<p>Under applicable law, you have the right to:</p>
<ul>
<li>Be informed about the processing of your personal data.</li>
<li>Give or refuse consent, and withdraw your consent.</li>
<li>Access and correct your data, or request its correction.</li>
<li>Request the provision or deletion of your data or the restriction of its processing; object to the processing of your data.</li>
<li>Lodge complaints and denunciations, bring legal action and claim compensation for damage as provided by law.</li>
<li>Request the application of measures to protect your personal data.</li>
</ul>
<p>If you are in the European Union, you also have the right to receive your data in a commonly used format in order to transfer it to another organisation, and the right to lodge a complaint with the data protection authority where you live or work. Users in other countries have the rights provided by the personal data laws of their country.</p>
<p>Some rights may be limited where the law allows, for example when CERINS must retain records to meet a legal obligation.</p>

<h2>12. How to exercise your rights</h2>
<p>Send an email to <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> from the email address you have used with CERINS, clearly stating your request. We may ask you for additional information to verify your identity before acting on it.</p>
<p>CERINS responds to and carries out requests within the time limits set by law. For data collected in Vietnam, CERINS responds within 02 working days and then carries out the request within the time limit for each type of request, for example 10 days for requests to access or correct data, 15 days for requests to withdraw consent or restrict processing, and 20 days for deletion requests.</p>

<h2>13. Withdrawing consent</h2>
<p>You can withdraw your consent at any time by sending an email to <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. For advertising cookies, see Section 6 for how to change your choice. Withdrawing consent does not affect processing carried out before the withdrawal.</p>

<h2>14. Children</h2>
<p>The website is intended for businesses and people working in certification and inspection, not for children. We do not knowingly collect data from children. If a parent or guardian becomes aware that a child has submitted data through the website, please contact us so that we can delete it.</p>

<h2>15. External platforms</h2>
<p>The website contains links to Zalo, WhatsApp, WeChat, Facebook, LinkedIn, the certificate verification portal and other websites. When you click these links, or send a job application by email, Zalo or WhatsApp, the data you share is also processed under the policies of that platform. CERINS does not control how these platforms process data.</p>

<h2>16. Changes to this policy</h2>
<p>We may update this policy when the website or the law changes. The date of the latest update is shown at the top of the page. If a change significantly affects your rights, we will announce it on the website.</p>

<h2>17. Contact</h2>
<p>Questions about personal data: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Other questions: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), meta_title = 'Privacy Policy', meta_description = 'What personal data CERINS collects through its website, how it is used and shared, how long it is kept and your rights over your data.'
  WHERE page_id = @pid AND locale = 'en';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'ko', '개인정보처리방침', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">본 방침은 CERINS가 웹사이트를 통해 어떤 개인정보를 수집하는지, 어떤 목적으로 이용하는지, 누구와 공유하는지, 얼마 동안 보관하는지, 그리고 정보주체인 귀하가 자신의 개인정보에 대해 어떤 권리를 가지는지 안내합니다.</p>
<p><strong>최종 업데이트:</strong> 2026년 12월 19일</p>

<h2>1. 적용 범위</h2>
<p>본 방침은 베트남어, 영어, 한국어, 러시아어, 카자흐어, 중국어, 일본어 등 모든 언어로 제공되는 CERINS 웹사이트에 적용됩니다. 웹사이트에서 링크된 다른 사업자의 웹사이트, 애플리케이션 또는 플랫폼에는 적용되지 않습니다.</p>
<p>본 웹사이트는 CERINS 그룹 회사들이 공동으로 사용합니다. 본 방침에서 “CERINS” 또는 “당사”는 서울(본사), 모스크바, 알마티, 타슈켄트, 상하이, 구자라트, 호치민시에 사무소를 둔 CERINS 그룹 소속 회사를 말합니다. CERINS는 인증, 검사, 시험 지원 및 기술문서 작성 서비스를 제공합니다.</p>

<h2>2. 개인정보 책임 주체</h2>
<p>본 웹사이트는 대한민국 서울에 본사를 둔 CERINS Co., Ltd.가 운영하며, 웹사이트를 통해 수집된 개인정보에 대해 총괄적인 책임을 집니다. 귀하가 문의한 국가 또는 서비스를 담당하는 CERINS 사무소도 귀하의 요청을 함께 접수하고 처리합니다.</p>
<ul>
<li>개인정보 관련 모든 문의: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>일반 문의: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. 수집하는 개인정보</h2>
<p>웹사이트는 귀하가 양식에 직접 입력한 정보와 웹사이트 운영에 필요한 일부 기술 정보만 수집합니다. 웹사이트는 신분증 번호, 건강정보, 생체정보 또는 은행 카드 정보를 수집하지 않습니다.</p>
<table class="tbl">
<tr><th>수집 시점</th><th>수집 항목</th><th>필수 여부</th></tr>
<tr><td>문의 또는 견적 요청 양식 제출 시</td><td>성명, 이메일, 전화번호, 메시지 내용; 선택: 회사명, 관심 서비스, 시장, 제목, 문의 유형, 첨부파일(최대 5개, 파일당 10 MB: PDF, Word, Excel, 이미지)</td><td>성명, 이메일, 전화번호, 내용은 필수이며, 누락 시 제출할 수 없음</td></tr>
<tr><td>회원가입 시</td><td>아이디, 비밀번호, 이메일(이메일로 발송되는 6자리 코드로 인증, 유효시간 5분), 회사명, 회사 전화번호, 회사 주소, 직책, 국가, 계정 유형(개인 또는 기업), 이메일 수신 여부 선택</td><td>이메일 수신 여부 선택을 제외한 전 항목</td></tr>
<tr><td>로그인 후 서비스 요청 제출 시</td><td>회사명, 담당자, 전화번호, 이메일, 제품명, HS 코드, 용도, 설명; 사용설명서, 도면, 기존 인증서 등 문서 파일; 검사 서비스의 경우: 일시, 장소, 현장 담당자 성명 및 전화번호, 비고</td><td>서비스 유형에 따라 다르며, * 표시 항목은 필수</td></tr>
<tr><td>로그인 후 만족도 평가 제출 시</td><td>성명, 회사, 이메일, 평가 점수, 의견</td><td>양식에 따름</td></tr>
<tr><td>웹사이트 방문 시</td><td>IP 주소(양식 대량 제출 차단을 위해 서버 메모리에서 일시적으로 사용); 제6조의 쿠키 및 브라우저 저장 데이터; 웹사이트 운영 및 보안 목적으로만 사용하는 서버 기술 로그</td><td>자동 수집</td></tr>
</table>
<p>다른 사람의 개인정보는 본인의 허락 없이 보내지 마시고, 메시지나 첨부파일에 불필요한 민감정보를 포함하지 마십시오.</p>

<h2>4. 개인정보의 이용 목적</h2>
<ul>
<li>문의에 대한 답변, 견적 및 요청하신 서비스 관련 정보 제공.</li>
<li>계정 생성 및 관리, 로그인과 서비스 요청 제출 및 진행 상황 확인 기능 제공.</li>
<li>서비스 요청 이행 및 요청 처리 상태 안내 이메일 발송.</li>
<li>서비스 품질 개선을 위한 평가 의견 기록.</li>
<li>회원가입 시 이메일 수신에 동의한 회원에게 정보성 이메일 발송.</li>
<li>쿠키 안내에서 “동의”를 클릭한 경우에 한해 Google 광고 효과 측정.</li>
<li>웹사이트 보호, 자동화된 양식 제출 및 남용 방지.</li>
<li>법령상 의무 이행.</li>
</ul>
<p>당사는 개인정보를 판매하지 않으며, 귀하에게 법적 영향을 미치는 자동화된 결정에 개인정보를 이용하지 않습니다.</p>

<h2>5. 개인정보 처리의 근거</h2>
<ul>
<li><strong>정보주체의 동의:</strong> 양식 제출, 회원가입, 이메일 수신 선택 또는 광고 쿠키 허용 시.</li>
<li><strong>귀하와의 계약 이행:</strong> 서비스 요청, 견적 및 계약 처리 시.</li>
<li><strong>법적 의무:</strong> 법령에 따라 개인정보의 보관 또는 제공이 요구되는 경우.</li>
<li><strong>CERINS의 정당한 이익:</strong> 필요한 최소한의 범위에서 웹사이트 보안 유지 및 남용 방지.</li>
</ul>

<h2>6. 쿠키 및 브라우저 저장 데이터</h2>
<table class="tbl">
<tr><th>이름</th><th>유형</th><th>목적</th><th>보관 기간</th></tr>
<tr><td>cerins_uid</td><td>필수 쿠키</td><td>로그인 상태 유지; 로그인 시에만 생성</td><td>7일 또는 로그아웃 시까지</td></tr>
<tr><td>cerins-cookie</td><td>브라우저 저장소</td><td>쿠키에 대해 동의 또는 거부 중 무엇을 선택했는지 기억</td><td>브라우저 데이터를 삭제할 때까지</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>브라우저 저장소</td><td>뉴스 알림을 1일 동안 다시 표시하지 않음; 뉴스 목록 보기 방식 기억</td><td>브라우저 데이터를 삭제할 때까지</td></tr>
<tr><td>Google Ads 태그</td><td>Google 광고 쿠키</td><td>광고 효과 측정; “동의”를 클릭한 후에만 로드</td><td>Google 정책에 따름</td></tr>
</table>
<p>“거부”를 클릭하면 Google Ads 태그는 로드되지 않습니다. 하단의 “쿠키 설정” 버튼으로 언제든지 선택을 변경할 수 있습니다.</p>
<p>네트워크 페이지에는 Google Maps 지도가 표시되며, 지도가 로드되면 Google이 귀하의 IP 주소와 브라우저 정보를 수신합니다. 상하이 사무소 지도는 Baidu Maps를 사용하며, 보기를 클릭할 때만 로드됩니다.</p>

<h2>7. 개인정보를 제공받는 자</h2>
<ul>
<li><strong>권한이 있는 CERINS 직원:</strong> 귀하의 요청을 담당하는 사무소 및 협업이 필요한 경우 한국 본사를 포함한 다른 국가의 CERINS 사무소.</li>
<li><strong>CERINS의 서비스 제공업체:</strong> 서버 서비스 및 양식 내용을 CERINS 메일함으로 전달하는 이메일 서비스.</li>
<li><strong>Google:</strong> 귀하가 동의한 경우의 광고 쿠키 데이터, 그리고 Google Maps 지도 로드 시의 기술 정보에 한함.</li>
<li><strong>인증기관, 시험기관 또는 기타 협력사:</strong> 웹사이트를 통해 요청을 제출하는 단계에서 CERINS는 귀하의 개인정보를 외부에 제공하지 않습니다. 요청을 검토하고 귀하와 협의한 후 서비스 수행에 이들 기관이 필요한 경우, CERINS는 그 시점에 귀하에게 알려드립니다.</li>
<li><strong>관할 국가기관:</strong> 법령에 따라 요구되는 경우.</li>
</ul>

<h2>8. 개인정보의 국외 이전</h2>
<p>본 웹사이트는 여러 국가의 CERINS 사무소가 공동으로 사용합니다. 귀하가 제출한 정보는 대한민국에 위치하고 CERINS가 운영하는 서버에 저장되며, 요청 처리를 위해 CERINS 사무소가 있는 국가의 CERINS 직원이 접근할 수 있습니다. 따라서 귀하의 개인정보는 귀하가 거주하는 국가 밖으로 이전될 수 있습니다.</p>
<p>개인정보를 국외로 이전할 때 CERINS는 개인정보가 수집된 국가의 법령이 요구하는 절차를 이행합니다. 예를 들어 베트남 법령에 따른 개인정보 국외 이전 영향평가 서류를 작성합니다.</p>

<h2>9. 보유 기간</h2>
<p>당사는 법령에서 더 긴 보관을 요구하지 않는 한, 명시된 목적에 필요한 기간 동안만 개인정보를 보관합니다.</p>
<ul>
<li>문의, 견적 요청 및 첨부파일: 요청 및 관련 연락을 처리하는 데 필요한 기간; 귀하가 요청하거나 더 이상 필요하지 않을 때 삭제.</li>
<li>계정: 귀하가 계정 삭제를 요청하거나 계정이 더 이상 필요하지 않을 때까지.</li>
<li>서비스 요청 기록: 계약 및 관련 법령에 따른 기록 보존 기간.</li>
<li>이메일 인증 코드: 5분 후 만료.</li>
<li>대량 제출 방지에 사용하는 IP 주소: 서버 메모리에 약 10분간만 보관하며, 데이터베이스에 기록하지 않음.</li>
</ul>

<h2>10. 개인정보 보호 조치</h2>
<ul>
<li>비밀번호는 일방향 암호화하여 저장되며, CERINS는 귀하의 비밀번호를 볼 수 없습니다.</li>
<li>첨부파일은 웹사이트에 공개되지 않는 별도의 저장 공간에 보관되며, 로그인한 경우에만 다운로드할 수 있습니다.</li>
<li>권한을 부여받은 계정을 가진 직원만 요청 및 기록을 열람할 수 있습니다.</li>
<li>웹사이트는 자동 제출을 막기 위해 양식 제출 횟수를 제한합니다.</li>
</ul>
<p>완벽하게 안전한 시스템은 없습니다. 개인정보에 영향을 미치는 사고가 발생하면 CERINS는 법령에 따라 관할 기관과 영향을 받은 정보주체에게 통지합니다.</p>

<h2>11. 정보주체의 권리</h2>
<p>관련 법령에 따라 귀하는 다음과 같은 권리를 가집니다.</p>
<ul>
<li>자신의 개인정보 처리에 관하여 알 권리.</li>
<li>동의 또는 동의 거부, 그리고 동의 철회.</li>
<li>개인정보 열람, 정정 또는 정정 요구.</li>
<li>개인정보의 제공, 삭제, 처리 제한 요구; 개인정보 처리에 대한 반대.</li>
<li>법령에 따른 불만 제기, 신고, 소송 제기 및 손해배상 청구.</li>
<li>자신의 개인정보 보호 조치의 적용 요구.</li>
</ul>
<p>귀하가 유럽연합에 있는 경우, 자신의 개인정보를 다른 기관으로 이전할 수 있도록 일반적으로 사용되는 형식으로 받을 권리와 거주지 또는 근무지의 개인정보 감독기관에 민원을 제기할 권리도 가집니다. 그 밖의 국가 이용자는 해당 국가의 개인정보 관련 법령에 따른 권리를 가집니다.</p>
<p>예를 들어 CERINS가 법적 의무에 따라 기록을 보관해야 하는 경우와 같이, 법령이 허용하는 범위에서 일부 권리가 제한될 수 있습니다.</p>

<h2>12. 권리 행사 방법</h2>
<p>CERINS와 연락할 때 사용한 이메일 주소로 <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>에 요청 내용을 명확히 적어 보내 주십시오. 당사는 요청을 처리하기 전에 본인 확인을 위해 추가 정보를 요청할 수 있습니다.</p>
<p>CERINS는 법령에서 정한 기한 내에 회신하고 요청을 처리합니다. 베트남에서 수집된 개인정보의 경우 CERINS는 02 영업일 이내에 회신하며, 이후 요청 유형별 기한 내에 처리합니다. 예를 들어 열람 또는 정정 요청은 10일, 동의 철회 또는 처리 제한 요청은 15일, 삭제 요청은 20일입니다.</p>

<h2>13. 동의 철회</h2>
<p>귀하는 <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>으로 이메일을 보내 언제든지 동의를 철회할 수 있습니다. 광고 쿠키의 경우 선택 변경 방법은 제6조를 참조하십시오. 동의 철회는 철회 전에 이루어진 처리에 영향을 미치지 않습니다.</p>

<h2>14. 아동</h2>
<p>본 웹사이트는 기업과 인증·검사 분야 종사자를 위한 것으로, 아동을 대상으로 하지 않습니다. 당사는 아동의 개인정보를 고의로 수집하지 않습니다. 부모 또는 법정대리인이 아동이 웹사이트를 통해 개인정보를 제출한 사실을 알게 된 경우, 삭제할 수 있도록 당사에 연락해 주십시오.</p>

<h2>15. 외부 플랫폼</h2>
<p>웹사이트에는 Zalo, WhatsApp, WeChat, Facebook, LinkedIn, 인증서 조회 포털 및 기타 웹사이트로 연결되는 링크가 있습니다. 귀하가 이러한 링크를 클릭하거나 이메일, Zalo 또는 WhatsApp으로 입사지원서를 보내는 경우, 귀하가 공유한 정보는 해당 플랫폼의 정책에 따라서도 처리됩니다. CERINS는 이러한 플랫폼의 개인정보 처리 방식을 통제하지 않습니다.</p>

<h2>16. 방침의 변경</h2>
<p>당사는 웹사이트 또는 법령이 변경되는 경우 본 방침을 업데이트할 수 있습니다. 업데이트 일자는 페이지 상단에 표시됩니다. 변경 사항이 귀하의 권리에 중대한 영향을 미치는 경우, 웹사이트를 통해 공지합니다.</p>

<h2>17. 문의처</h2>
<p>개인정보 관련 문의: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. 기타 문의: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), '개인정보처리방침', 'CERINS가 웹사이트를 통해 수집하는 개인정보, 이용 목적, 제공 대상, 보유 기간 및 정보주체의 권리를 안내합니다.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'ko');
UPDATE page_translations SET title = '개인정보처리방침', content = JSON_QUOTE('<p class="lead">본 방침은 CERINS가 웹사이트를 통해 어떤 개인정보를 수집하는지, 어떤 목적으로 이용하는지, 누구와 공유하는지, 얼마 동안 보관하는지, 그리고 정보주체인 귀하가 자신의 개인정보에 대해 어떤 권리를 가지는지 안내합니다.</p>
<p><strong>최종 업데이트:</strong> 2026년 12월 19일</p>

<h2>1. 적용 범위</h2>
<p>본 방침은 베트남어, 영어, 한국어, 러시아어, 카자흐어, 중국어, 일본어 등 모든 언어로 제공되는 CERINS 웹사이트에 적용됩니다. 웹사이트에서 링크된 다른 사업자의 웹사이트, 애플리케이션 또는 플랫폼에는 적용되지 않습니다.</p>
<p>본 웹사이트는 CERINS 그룹 회사들이 공동으로 사용합니다. 본 방침에서 “CERINS” 또는 “당사”는 서울(본사), 모스크바, 알마티, 타슈켄트, 상하이, 구자라트, 호치민시에 사무소를 둔 CERINS 그룹 소속 회사를 말합니다. CERINS는 인증, 검사, 시험 지원 및 기술문서 작성 서비스를 제공합니다.</p>

<h2>2. 개인정보 책임 주체</h2>
<p>본 웹사이트는 대한민국 서울에 본사를 둔 CERINS Co., Ltd.가 운영하며, 웹사이트를 통해 수집된 개인정보에 대해 총괄적인 책임을 집니다. 귀하가 문의한 국가 또는 서비스를 담당하는 CERINS 사무소도 귀하의 요청을 함께 접수하고 처리합니다.</p>
<ul>
<li>개인정보 관련 모든 문의: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>일반 문의: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. 수집하는 개인정보</h2>
<p>웹사이트는 귀하가 양식에 직접 입력한 정보와 웹사이트 운영에 필요한 일부 기술 정보만 수집합니다. 웹사이트는 신분증 번호, 건강정보, 생체정보 또는 은행 카드 정보를 수집하지 않습니다.</p>
<table class="tbl">
<tr><th>수집 시점</th><th>수집 항목</th><th>필수 여부</th></tr>
<tr><td>문의 또는 견적 요청 양식 제출 시</td><td>성명, 이메일, 전화번호, 메시지 내용; 선택: 회사명, 관심 서비스, 시장, 제목, 문의 유형, 첨부파일(최대 5개, 파일당 10 MB: PDF, Word, Excel, 이미지)</td><td>성명, 이메일, 전화번호, 내용은 필수이며, 누락 시 제출할 수 없음</td></tr>
<tr><td>회원가입 시</td><td>아이디, 비밀번호, 이메일(이메일로 발송되는 6자리 코드로 인증, 유효시간 5분), 회사명, 회사 전화번호, 회사 주소, 직책, 국가, 계정 유형(개인 또는 기업), 이메일 수신 여부 선택</td><td>이메일 수신 여부 선택을 제외한 전 항목</td></tr>
<tr><td>로그인 후 서비스 요청 제출 시</td><td>회사명, 담당자, 전화번호, 이메일, 제품명, HS 코드, 용도, 설명; 사용설명서, 도면, 기존 인증서 등 문서 파일; 검사 서비스의 경우: 일시, 장소, 현장 담당자 성명 및 전화번호, 비고</td><td>서비스 유형에 따라 다르며, * 표시 항목은 필수</td></tr>
<tr><td>로그인 후 만족도 평가 제출 시</td><td>성명, 회사, 이메일, 평가 점수, 의견</td><td>양식에 따름</td></tr>
<tr><td>웹사이트 방문 시</td><td>IP 주소(양식 대량 제출 차단을 위해 서버 메모리에서 일시적으로 사용); 제6조의 쿠키 및 브라우저 저장 데이터; 웹사이트 운영 및 보안 목적으로만 사용하는 서버 기술 로그</td><td>자동 수집</td></tr>
</table>
<p>다른 사람의 개인정보는 본인의 허락 없이 보내지 마시고, 메시지나 첨부파일에 불필요한 민감정보를 포함하지 마십시오.</p>

<h2>4. 개인정보의 이용 목적</h2>
<ul>
<li>문의에 대한 답변, 견적 및 요청하신 서비스 관련 정보 제공.</li>
<li>계정 생성 및 관리, 로그인과 서비스 요청 제출 및 진행 상황 확인 기능 제공.</li>
<li>서비스 요청 이행 및 요청 처리 상태 안내 이메일 발송.</li>
<li>서비스 품질 개선을 위한 평가 의견 기록.</li>
<li>회원가입 시 이메일 수신에 동의한 회원에게 정보성 이메일 발송.</li>
<li>쿠키 안내에서 “동의”를 클릭한 경우에 한해 Google 광고 효과 측정.</li>
<li>웹사이트 보호, 자동화된 양식 제출 및 남용 방지.</li>
<li>법령상 의무 이행.</li>
</ul>
<p>당사는 개인정보를 판매하지 않으며, 귀하에게 법적 영향을 미치는 자동화된 결정에 개인정보를 이용하지 않습니다.</p>

<h2>5. 개인정보 처리의 근거</h2>
<ul>
<li><strong>정보주체의 동의:</strong> 양식 제출, 회원가입, 이메일 수신 선택 또는 광고 쿠키 허용 시.</li>
<li><strong>귀하와의 계약 이행:</strong> 서비스 요청, 견적 및 계약 처리 시.</li>
<li><strong>법적 의무:</strong> 법령에 따라 개인정보의 보관 또는 제공이 요구되는 경우.</li>
<li><strong>CERINS의 정당한 이익:</strong> 필요한 최소한의 범위에서 웹사이트 보안 유지 및 남용 방지.</li>
</ul>

<h2>6. 쿠키 및 브라우저 저장 데이터</h2>
<table class="tbl">
<tr><th>이름</th><th>유형</th><th>목적</th><th>보관 기간</th></tr>
<tr><td>cerins_uid</td><td>필수 쿠키</td><td>로그인 상태 유지; 로그인 시에만 생성</td><td>7일 또는 로그아웃 시까지</td></tr>
<tr><td>cerins-cookie</td><td>브라우저 저장소</td><td>쿠키에 대해 동의 또는 거부 중 무엇을 선택했는지 기억</td><td>브라우저 데이터를 삭제할 때까지</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>브라우저 저장소</td><td>뉴스 알림을 1일 동안 다시 표시하지 않음; 뉴스 목록 보기 방식 기억</td><td>브라우저 데이터를 삭제할 때까지</td></tr>
<tr><td>Google Ads 태그</td><td>Google 광고 쿠키</td><td>광고 효과 측정; “동의”를 클릭한 후에만 로드</td><td>Google 정책에 따름</td></tr>
</table>
<p>“거부”를 클릭하면 Google Ads 태그는 로드되지 않습니다. 하단의 “쿠키 설정” 버튼으로 언제든지 선택을 변경할 수 있습니다.</p>
<p>네트워크 페이지에는 Google Maps 지도가 표시되며, 지도가 로드되면 Google이 귀하의 IP 주소와 브라우저 정보를 수신합니다. 상하이 사무소 지도는 Baidu Maps를 사용하며, 보기를 클릭할 때만 로드됩니다.</p>

<h2>7. 개인정보를 제공받는 자</h2>
<ul>
<li><strong>권한이 있는 CERINS 직원:</strong> 귀하의 요청을 담당하는 사무소 및 협업이 필요한 경우 한국 본사를 포함한 다른 국가의 CERINS 사무소.</li>
<li><strong>CERINS의 서비스 제공업체:</strong> 서버 서비스 및 양식 내용을 CERINS 메일함으로 전달하는 이메일 서비스.</li>
<li><strong>Google:</strong> 귀하가 동의한 경우의 광고 쿠키 데이터, 그리고 Google Maps 지도 로드 시의 기술 정보에 한함.</li>
<li><strong>인증기관, 시험기관 또는 기타 협력사:</strong> 웹사이트를 통해 요청을 제출하는 단계에서 CERINS는 귀하의 개인정보를 외부에 제공하지 않습니다. 요청을 검토하고 귀하와 협의한 후 서비스 수행에 이들 기관이 필요한 경우, CERINS는 그 시점에 귀하에게 알려드립니다.</li>
<li><strong>관할 국가기관:</strong> 법령에 따라 요구되는 경우.</li>
</ul>

<h2>8. 개인정보의 국외 이전</h2>
<p>본 웹사이트는 여러 국가의 CERINS 사무소가 공동으로 사용합니다. 귀하가 제출한 정보는 대한민국에 위치하고 CERINS가 운영하는 서버에 저장되며, 요청 처리를 위해 CERINS 사무소가 있는 국가의 CERINS 직원이 접근할 수 있습니다. 따라서 귀하의 개인정보는 귀하가 거주하는 국가 밖으로 이전될 수 있습니다.</p>
<p>개인정보를 국외로 이전할 때 CERINS는 개인정보가 수집된 국가의 법령이 요구하는 절차를 이행합니다. 예를 들어 베트남 법령에 따른 개인정보 국외 이전 영향평가 서류를 작성합니다.</p>

<h2>9. 보유 기간</h2>
<p>당사는 법령에서 더 긴 보관을 요구하지 않는 한, 명시된 목적에 필요한 기간 동안만 개인정보를 보관합니다.</p>
<ul>
<li>문의, 견적 요청 및 첨부파일: 요청 및 관련 연락을 처리하는 데 필요한 기간; 귀하가 요청하거나 더 이상 필요하지 않을 때 삭제.</li>
<li>계정: 귀하가 계정 삭제를 요청하거나 계정이 더 이상 필요하지 않을 때까지.</li>
<li>서비스 요청 기록: 계약 및 관련 법령에 따른 기록 보존 기간.</li>
<li>이메일 인증 코드: 5분 후 만료.</li>
<li>대량 제출 방지에 사용하는 IP 주소: 서버 메모리에 약 10분간만 보관하며, 데이터베이스에 기록하지 않음.</li>
</ul>

<h2>10. 개인정보 보호 조치</h2>
<ul>
<li>비밀번호는 일방향 암호화하여 저장되며, CERINS는 귀하의 비밀번호를 볼 수 없습니다.</li>
<li>첨부파일은 웹사이트에 공개되지 않는 별도의 저장 공간에 보관되며, 로그인한 경우에만 다운로드할 수 있습니다.</li>
<li>권한을 부여받은 계정을 가진 직원만 요청 및 기록을 열람할 수 있습니다.</li>
<li>웹사이트는 자동 제출을 막기 위해 양식 제출 횟수를 제한합니다.</li>
</ul>
<p>완벽하게 안전한 시스템은 없습니다. 개인정보에 영향을 미치는 사고가 발생하면 CERINS는 법령에 따라 관할 기관과 영향을 받은 정보주체에게 통지합니다.</p>

<h2>11. 정보주체의 권리</h2>
<p>관련 법령에 따라 귀하는 다음과 같은 권리를 가집니다.</p>
<ul>
<li>자신의 개인정보 처리에 관하여 알 권리.</li>
<li>동의 또는 동의 거부, 그리고 동의 철회.</li>
<li>개인정보 열람, 정정 또는 정정 요구.</li>
<li>개인정보의 제공, 삭제, 처리 제한 요구; 개인정보 처리에 대한 반대.</li>
<li>법령에 따른 불만 제기, 신고, 소송 제기 및 손해배상 청구.</li>
<li>자신의 개인정보 보호 조치의 적용 요구.</li>
</ul>
<p>귀하가 유럽연합에 있는 경우, 자신의 개인정보를 다른 기관으로 이전할 수 있도록 일반적으로 사용되는 형식으로 받을 권리와 거주지 또는 근무지의 개인정보 감독기관에 민원을 제기할 권리도 가집니다. 그 밖의 국가 이용자는 해당 국가의 개인정보 관련 법령에 따른 권리를 가집니다.</p>
<p>예를 들어 CERINS가 법적 의무에 따라 기록을 보관해야 하는 경우와 같이, 법령이 허용하는 범위에서 일부 권리가 제한될 수 있습니다.</p>

<h2>12. 권리 행사 방법</h2>
<p>CERINS와 연락할 때 사용한 이메일 주소로 <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>에 요청 내용을 명확히 적어 보내 주십시오. 당사는 요청을 처리하기 전에 본인 확인을 위해 추가 정보를 요청할 수 있습니다.</p>
<p>CERINS는 법령에서 정한 기한 내에 회신하고 요청을 처리합니다. 베트남에서 수집된 개인정보의 경우 CERINS는 02 영업일 이내에 회신하며, 이후 요청 유형별 기한 내에 처리합니다. 예를 들어 열람 또는 정정 요청은 10일, 동의 철회 또는 처리 제한 요청은 15일, 삭제 요청은 20일입니다.</p>

<h2>13. 동의 철회</h2>
<p>귀하는 <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>으로 이메일을 보내 언제든지 동의를 철회할 수 있습니다. 광고 쿠키의 경우 선택 변경 방법은 제6조를 참조하십시오. 동의 철회는 철회 전에 이루어진 처리에 영향을 미치지 않습니다.</p>

<h2>14. 아동</h2>
<p>본 웹사이트는 기업과 인증·검사 분야 종사자를 위한 것으로, 아동을 대상으로 하지 않습니다. 당사는 아동의 개인정보를 고의로 수집하지 않습니다. 부모 또는 법정대리인이 아동이 웹사이트를 통해 개인정보를 제출한 사실을 알게 된 경우, 삭제할 수 있도록 당사에 연락해 주십시오.</p>

<h2>15. 외부 플랫폼</h2>
<p>웹사이트에는 Zalo, WhatsApp, WeChat, Facebook, LinkedIn, 인증서 조회 포털 및 기타 웹사이트로 연결되는 링크가 있습니다. 귀하가 이러한 링크를 클릭하거나 이메일, Zalo 또는 WhatsApp으로 입사지원서를 보내는 경우, 귀하가 공유한 정보는 해당 플랫폼의 정책에 따라서도 처리됩니다. CERINS는 이러한 플랫폼의 개인정보 처리 방식을 통제하지 않습니다.</p>

<h2>16. 방침의 변경</h2>
<p>당사는 웹사이트 또는 법령이 변경되는 경우 본 방침을 업데이트할 수 있습니다. 업데이트 일자는 페이지 상단에 표시됩니다. 변경 사항이 귀하의 권리에 중대한 영향을 미치는 경우, 웹사이트를 통해 공지합니다.</p>

<h2>17. 문의처</h2>
<p>개인정보 관련 문의: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. 기타 문의: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), meta_title = '개인정보처리방침', meta_description = 'CERINS가 웹사이트를 통해 수집하는 개인정보, 이용 목적, 제공 대상, 보유 기간 및 정보주체의 권리를 안내합니다.'
  WHERE page_id = @pid AND locale = 'ko';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'ru', 'Политика конфиденциальности', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">Настоящая политика объясняет, какие персональные данные CERINS собирает через сайт, для чего они используются, кому передаются, сколько хранятся и какие права у вас есть в отношении ваших данных.</p>
<p><strong>Последнее обновление:</strong> 19.12.2026</p>

<h2>1. Сфера применения</h2>
<p>Политика применяется к сайту CERINS на всех языках: вьетнамском, английском, корейском, русском, казахском, китайском и японском. Политика не применяется к сайтам, приложениям и платформам третьих лиц, на которые ведут ссылки с сайта.</p>
<p>Сайт совместно используется группой компаний CERINS. В настоящей политике «CERINS», «мы» означают компании группы CERINS, имеющие офисы в Сеуле (головной офис), Москве, Алматы, Ташкенте, Шанхае, Гуджарате и городе Хошимин. CERINS оказывает услуги по сертификации, инспекции, содействию в испытаниях и подготовке технической документации.</p>

<h2>2. Лицо, ответственное за данные</h2>
<p>Сайт эксплуатирует компания CERINS Co., Ltd. с головным офисом в Сеуле (Республика Корея), которая несет общую ответственность за данные, собираемые через сайт. Офис CERINS, отвечающий за страну или услугу, по которой вы обращаетесь, также принимает и обрабатывает ваш запрос.</p>
<ul>
<li>Все вопросы, касающиеся персональных данных: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>Общие вопросы: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. Какие данные мы собираем</h2>
<p>Сайт собирает только данные, которые вы сами вводите в формы, а также некоторые технические данные, необходимые для работы сайта. Сайт не собирает номера удостоверений личности, сведения о здоровье, биометрические данные и данные банковских карт.</p>
<table class="tbl">
<tr><th>Когда вы</th><th>Данные</th><th>Обязательность</th></tr>
<tr><td>Отправляете форму «Связаться с нами» или «Запросить цену»</td><td>ФИО, электронная почта, номер телефона, текст сообщения; по желанию: название компании, интересующая услуга, рынок, тема, категория запроса, вложения (не более 5 файлов, до 10 МБ каждый: PDF, Word, Excel, изображения)</td><td>ФИО, электронная почта, номер телефона и текст обязательны; без них форму отправить нельзя</td></tr>
<tr><td>Регистрируете учетную запись</td><td>Логин, пароль, электронная почта (подтверждается 6-значным кодом, отправляемым по электронной почте и действующим 5 минут), название компании, телефон компании, адрес компании, должность, страна, тип учетной записи (физическое лицо или организация), выбор получать или не получать письма</td><td>Все, кроме выбора получать письма</td></tr>
<tr><td>Отправляете заявку на услугу после входа в систему</td><td>Название компании, контактное лицо, телефон, электронная почта, наименование продукции, код HS, назначение, описание; файлы документов, например руководство по эксплуатации, чертежи, имеющиеся сертификаты; для услуг инспекции: дата и время, место, имя и номер телефона контактного лица на объекте, примечания</td><td>Зависит от вида услуги; поля, отмеченные *, обязательны</td></tr>
<tr><td>Отправляете оценку удовлетворенности после входа в систему</td><td>ФИО, компания, электронная почта, оценка, отзыв</td><td>Согласно форме</td></tr>
<tr><td>Посещаете сайт</td><td>IP-адрес, временно используемый в памяти сервера для блокировки массовой отправки форм; файлы cookie и данные в хранилище браузера, указанные в разделе 6; технические журналы сервера, используемые только для работы и обеспечения безопасности сайта</td><td>Автоматически</td></tr>
</table>
<p>Пожалуйста, не отправляйте персональные данные других лиц без их разрешения и не включайте в сообщения или вложения ненужные чувствительные данные.</p>

<h2>4. Цели использования данных</h2>
<ul>
<li>Ответы на вопросы, направление коммерческих предложений и информации о запрошенных услугах.</li>
<li>Создание и ведение учетной записи, предоставление возможности входить в систему, отправлять заявки на услуги и отслеживать их.</li>
<li>Выполнение заявок на услуги, направление уведомлений о статусе заявки по электронной почте.</li>
<li>Учет отзывов для повышения качества услуг.</li>
<li>Направление информационных писем пользователям, согласившимся получать письма при регистрации.</li>
<li>Оценка эффективности рекламы в Google — только если вы нажали «Принять» в уведомлении о файлах cookie.</li>
<li>Защита сайта, предотвращение автоматической отправки форм и злоупотреблений.</li>
<li>Исполнение обязанностей, предусмотренных законодательством.</li>
</ul>
<p>Мы не продаем персональные данные и не используем их для принятия автоматизированных решений, порождающих для вас юридические последствия.</p>

<h2>5. Правовые основания обработки данных</h2>
<ul>
<li><strong>Ваше согласие:</strong> когда вы отправляете форму, регистрируете учетную запись, соглашаетесь получать письма или принимаете рекламные файлы cookie.</li>
<li><strong>Исполнение договоренности с вами:</strong> при обработке заявок на услуги, коммерческих предложений и договоров.</li>
<li><strong>Обязанность по закону:</strong> когда законодательство требует хранить или предоставлять данные.</li>
<li><strong>Законные интересы CERINS:</strong> обеспечение безопасности сайта и предотвращение злоупотреблений в минимально необходимом объеме.</li>
</ul>

<h2>6. Файлы cookie и данные в хранилище браузера</h2>
<table class="tbl">
<tr><th>Название</th><th>Тип</th><th>Назначение</th><th>Срок хранения</th></tr>
<tr><td>cerins_uid</td><td>Необходимый файл cookie</td><td>Сохраняет состояние входа в систему; создается только при входе</td><td>7 дней или до выхода из системы</td></tr>
<tr><td>cerins-cookie</td><td>Хранилище браузера</td><td>Запоминает, выбрали ли вы «Принять» или «Отклонить» в отношении файлов cookie</td><td>До удаления данных браузера</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>Хранилище браузера</td><td>Не показывает повторно уведомление о новостях в течение 1 дня; запоминает вид списка новостей</td><td>До удаления данных браузера</td></tr>
<tr><td>Тег Google Ads</td><td>Рекламный файл cookie Google</td><td>Оценка эффективности рекламы; загружается только после нажатия «Принять»</td><td>Согласно политике Google</td></tr>
</table>
<p>Если вы нажмете «Отклонить», тег Google Ads не загружается. Вы можете в любое время изменить свой выбор с помощью кнопки «Настройки cookie» в нижней части сайта.</p>
<p>На странице сети офисов отображается карта Google Maps; при загрузке карты Google получает ваш IP-адрес и информацию о браузере. Карта шанхайского офиса использует Baidu Maps и загружается только при нажатии на кнопку просмотра.</p>

<h2>7. Кто получает данные</h2>
<ul>
<li><strong>Уполномоченные сотрудники CERINS</strong> в офисе, отвечающем за ваш запрос, а при необходимости взаимодействия — в офисах CERINS в других странах, включая головной офис в Корее.</li>
<li><strong>Поставщики услуг CERINS:</strong> услуги серверов и почтовый сервис, используемый для доставки содержимого форм в почтовые ящики CERINS.</li>
<li><strong>Google:</strong> только данные рекламных файлов cookie при вашем согласии и технические данные при загрузке карты Google Maps.</li>
<li><strong>Органы по сертификации, испытательные лаборатории и другие партнеры:</strong> на этапе отправки запроса через сайт CERINS не передает ваши данные третьим лицам. Если после рассмотрения запроса и обсуждения с вами для оказания услуги потребуется участие этих лиц, CERINS уведомит вас об этом в тот момент.</li>
<li><strong>Уполномоченные государственные органы</strong> — в случаях, предусмотренных законодательством.</li>
</ul>

<h2>8. Трансграничная передача данных</h2>
<p>Сайт совместно используется офисами CERINS в нескольких странах. Отправленные вами данные хранятся на сервере, эксплуатируемом CERINS и расположенном в Республике Корея, и могут быть доступны сотрудникам CERINS в странах, где у CERINS есть офисы, для обработки вашего запроса. Поэтому ваши данные могут передаваться за пределы страны вашего проживания.</p>
<p>При передаче данных за рубеж CERINS выполняет процедуры, требуемые законодательством места сбора данных, например составляет досье оценки воздействия трансграничной передачи персональных данных в соответствии с законодательством Вьетнама.</p>

<h2>9. Сроки хранения</h2>
<p>Мы храним данные только в течение срока, необходимого для указанных целей, если законодательство не требует более длительного хранения.</p>
<ul>
<li>Обращения, запросы цены и вложения: в течение времени, необходимого для обработки запроса и связанной с ним переписки; удаляются по вашему требованию или когда в них больше нет необходимости.</li>
<li>Учетная запись: до вашего требования удалить учетную запись или до тех пор, пока в ней есть необходимость.</li>
<li>Материалы заявок на услуги: в течение срока хранения документов, установленного договором и применимым законодательством.</li>
<li>Коды подтверждения электронной почты: перестают действовать через 5 минут.</li>
<li>IP-адреса, используемые для защиты от массовой отправки: хранятся только в памяти сервера около 10 минут и не записываются в базу данных.</li>
</ul>

<h2>10. Защита данных</h2>
<ul>
<li>Пароли хранятся в виде одностороннего шифрования; CERINS не может видеть ваш пароль.</li>
<li>Вложения хранятся в отдельном хранилище, не доступном публично на сайте; скачать их можно только после входа в систему.</li>
<li>Просматривать запросы и материалы могут только сотрудники с учетными записями, которым предоставлены соответствующие права.</li>
<li>Сайт ограничивает количество отправок форм для защиты от автоматической отправки.</li>
</ul>
<p>Ни одна система не является абсолютно безопасной. В случае инцидента, затрагивающего персональные данные, CERINS уведомит уполномоченные органы и затронутых лиц в порядке, предусмотренном законодательством.</p>

<h2>11. Ваши права</h2>
<p>В соответствии с применимым законодательством вы имеете право:</p>
<ul>
<li>Знать об обработке своих персональных данных.</li>
<li>Давать или не давать согласие, а также отзывать согласие.</li>
<li>Просматривать, исправлять данные или требовать их исправления.</li>
<li>Требовать предоставления, удаления данных, ограничения их обработки; возражать против обработки данных.</li>
<li>Подавать жалобы и заявления, обращаться в суд и требовать возмещения ущерба в соответствии с законодательством.</li>
<li>Требовать применения мер защиты своих персональных данных.</li>
</ul>
<p>Если вы находитесь в Европейском союзе, вы также имеете право получить свои данные в общепринятом формате для передачи другой организации и право подать жалобу в надзорный орган по защите данных по месту вашего проживания или работы. Пользователи в других странах имеют права, предусмотренные законодательством о персональных данных своей страны.</p>
<p>Некоторые права могут быть ограничены, если это допускает законодательство, например когда CERINS обязана хранить документы в силу требований закона.</p>

<h2>12. Как реализовать свои права</h2>
<p>Направьте письмо на адрес <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> с адреса электронной почты, который вы использовали при взаимодействии с CERINS, четко указав свое требование. Перед исполнением мы можем попросить вас предоставить дополнительную информацию для подтверждения личности.</p>
<p>CERINS отвечает на требования и исполняет их в сроки, установленные законодательством. Для данных, собранных во Вьетнаме, CERINS отвечает в течение 02 рабочих дней, а затем исполняет требование в срок, установленный для каждого вида требований, например 10 дней для требований о просмотре или исправлении, 15 дней для требований об отзыве согласия или ограничении обработки, 20 дней для требований об удалении.</p>

<h2>13. Отзыв согласия</h2>
<p>Вы можете отозвать согласие в любое время, направив письмо на адрес <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Порядок изменения выбора в отношении рекламных файлов cookie описан в разделе 6. Отзыв согласия не влияет на обработку, осуществленную до этого.</p>

<h2>14. Дети</h2>
<p>Сайт предназначен для организаций и специалистов в области сертификации и инспекции и не предназначен для детей. Мы сознательно не собираем данные детей. Если родитель или законный представитель узнал, что ребенок отправил данные через сайт, пожалуйста, свяжитесь с нами, чтобы мы их удалили.</p>

<h2>15. Сторонние платформы</h2>
<p>На сайте есть ссылки на Zalo, WhatsApp, WeChat, Facebook, LinkedIn, портал проверки сертификатов и другие сайты. Когда вы переходите по этим ссылкам или отправляете резюме по электронной почте, через Zalo или WhatsApp, передаваемые вами данные обрабатываются также в соответствии с политикой соответствующей платформы. CERINS не контролирует, как эти платформы обрабатывают данные.</p>

<h2>16. Изменение политики</h2>
<p>Мы можем обновлять настоящую политику при изменении сайта или законодательства. Дата обновления указывается в начале страницы. Если изменения существенно затрагивают ваши права, мы сообщим об этом на сайте.</p>

<h2>17. Контакты</h2>
<p>Вопросы о персональных данных: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Другие вопросы: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), 'Политика конфиденциальности', 'Какие персональные данные CERINS собирает через сайт, для чего использует, кому передает, сколько хранит и какие у вас права.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'ru');
UPDATE page_translations SET title = 'Политика конфиденциальности', content = JSON_QUOTE('<p class="lead">Настоящая политика объясняет, какие персональные данные CERINS собирает через сайт, для чего они используются, кому передаются, сколько хранятся и какие права у вас есть в отношении ваших данных.</p>
<p><strong>Последнее обновление:</strong> 19.12.2026</p>

<h2>1. Сфера применения</h2>
<p>Политика применяется к сайту CERINS на всех языках: вьетнамском, английском, корейском, русском, казахском, китайском и японском. Политика не применяется к сайтам, приложениям и платформам третьих лиц, на которые ведут ссылки с сайта.</p>
<p>Сайт совместно используется группой компаний CERINS. В настоящей политике «CERINS», «мы» означают компании группы CERINS, имеющие офисы в Сеуле (головной офис), Москве, Алматы, Ташкенте, Шанхае, Гуджарате и городе Хошимин. CERINS оказывает услуги по сертификации, инспекции, содействию в испытаниях и подготовке технической документации.</p>

<h2>2. Лицо, ответственное за данные</h2>
<p>Сайт эксплуатирует компания CERINS Co., Ltd. с головным офисом в Сеуле (Республика Корея), которая несет общую ответственность за данные, собираемые через сайт. Офис CERINS, отвечающий за страну или услугу, по которой вы обращаетесь, также принимает и обрабатывает ваш запрос.</p>
<ul>
<li>Все вопросы, касающиеся персональных данных: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>Общие вопросы: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. Какие данные мы собираем</h2>
<p>Сайт собирает только данные, которые вы сами вводите в формы, а также некоторые технические данные, необходимые для работы сайта. Сайт не собирает номера удостоверений личности, сведения о здоровье, биометрические данные и данные банковских карт.</p>
<table class="tbl">
<tr><th>Когда вы</th><th>Данные</th><th>Обязательность</th></tr>
<tr><td>Отправляете форму «Связаться с нами» или «Запросить цену»</td><td>ФИО, электронная почта, номер телефона, текст сообщения; по желанию: название компании, интересующая услуга, рынок, тема, категория запроса, вложения (не более 5 файлов, до 10 МБ каждый: PDF, Word, Excel, изображения)</td><td>ФИО, электронная почта, номер телефона и текст обязательны; без них форму отправить нельзя</td></tr>
<tr><td>Регистрируете учетную запись</td><td>Логин, пароль, электронная почта (подтверждается 6-значным кодом, отправляемым по электронной почте и действующим 5 минут), название компании, телефон компании, адрес компании, должность, страна, тип учетной записи (физическое лицо или организация), выбор получать или не получать письма</td><td>Все, кроме выбора получать письма</td></tr>
<tr><td>Отправляете заявку на услугу после входа в систему</td><td>Название компании, контактное лицо, телефон, электронная почта, наименование продукции, код HS, назначение, описание; файлы документов, например руководство по эксплуатации, чертежи, имеющиеся сертификаты; для услуг инспекции: дата и время, место, имя и номер телефона контактного лица на объекте, примечания</td><td>Зависит от вида услуги; поля, отмеченные *, обязательны</td></tr>
<tr><td>Отправляете оценку удовлетворенности после входа в систему</td><td>ФИО, компания, электронная почта, оценка, отзыв</td><td>Согласно форме</td></tr>
<tr><td>Посещаете сайт</td><td>IP-адрес, временно используемый в памяти сервера для блокировки массовой отправки форм; файлы cookie и данные в хранилище браузера, указанные в разделе 6; технические журналы сервера, используемые только для работы и обеспечения безопасности сайта</td><td>Автоматически</td></tr>
</table>
<p>Пожалуйста, не отправляйте персональные данные других лиц без их разрешения и не включайте в сообщения или вложения ненужные чувствительные данные.</p>

<h2>4. Цели использования данных</h2>
<ul>
<li>Ответы на вопросы, направление коммерческих предложений и информации о запрошенных услугах.</li>
<li>Создание и ведение учетной записи, предоставление возможности входить в систему, отправлять заявки на услуги и отслеживать их.</li>
<li>Выполнение заявок на услуги, направление уведомлений о статусе заявки по электронной почте.</li>
<li>Учет отзывов для повышения качества услуг.</li>
<li>Направление информационных писем пользователям, согласившимся получать письма при регистрации.</li>
<li>Оценка эффективности рекламы в Google — только если вы нажали «Принять» в уведомлении о файлах cookie.</li>
<li>Защита сайта, предотвращение автоматической отправки форм и злоупотреблений.</li>
<li>Исполнение обязанностей, предусмотренных законодательством.</li>
</ul>
<p>Мы не продаем персональные данные и не используем их для принятия автоматизированных решений, порождающих для вас юридические последствия.</p>

<h2>5. Правовые основания обработки данных</h2>
<ul>
<li><strong>Ваше согласие:</strong> когда вы отправляете форму, регистрируете учетную запись, соглашаетесь получать письма или принимаете рекламные файлы cookie.</li>
<li><strong>Исполнение договоренности с вами:</strong> при обработке заявок на услуги, коммерческих предложений и договоров.</li>
<li><strong>Обязанность по закону:</strong> когда законодательство требует хранить или предоставлять данные.</li>
<li><strong>Законные интересы CERINS:</strong> обеспечение безопасности сайта и предотвращение злоупотреблений в минимально необходимом объеме.</li>
</ul>

<h2>6. Файлы cookie и данные в хранилище браузера</h2>
<table class="tbl">
<tr><th>Название</th><th>Тип</th><th>Назначение</th><th>Срок хранения</th></tr>
<tr><td>cerins_uid</td><td>Необходимый файл cookie</td><td>Сохраняет состояние входа в систему; создается только при входе</td><td>7 дней или до выхода из системы</td></tr>
<tr><td>cerins-cookie</td><td>Хранилище браузера</td><td>Запоминает, выбрали ли вы «Принять» или «Отклонить» в отношении файлов cookie</td><td>До удаления данных браузера</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>Хранилище браузера</td><td>Не показывает повторно уведомление о новостях в течение 1 дня; запоминает вид списка новостей</td><td>До удаления данных браузера</td></tr>
<tr><td>Тег Google Ads</td><td>Рекламный файл cookie Google</td><td>Оценка эффективности рекламы; загружается только после нажатия «Принять»</td><td>Согласно политике Google</td></tr>
</table>
<p>Если вы нажмете «Отклонить», тег Google Ads не загружается. Вы можете в любое время изменить свой выбор с помощью кнопки «Настройки cookie» в нижней части сайта.</p>
<p>На странице сети офисов отображается карта Google Maps; при загрузке карты Google получает ваш IP-адрес и информацию о браузере. Карта шанхайского офиса использует Baidu Maps и загружается только при нажатии на кнопку просмотра.</p>

<h2>7. Кто получает данные</h2>
<ul>
<li><strong>Уполномоченные сотрудники CERINS</strong> в офисе, отвечающем за ваш запрос, а при необходимости взаимодействия — в офисах CERINS в других странах, включая головной офис в Корее.</li>
<li><strong>Поставщики услуг CERINS:</strong> услуги серверов и почтовый сервис, используемый для доставки содержимого форм в почтовые ящики CERINS.</li>
<li><strong>Google:</strong> только данные рекламных файлов cookie при вашем согласии и технические данные при загрузке карты Google Maps.</li>
<li><strong>Органы по сертификации, испытательные лаборатории и другие партнеры:</strong> на этапе отправки запроса через сайт CERINS не передает ваши данные третьим лицам. Если после рассмотрения запроса и обсуждения с вами для оказания услуги потребуется участие этих лиц, CERINS уведомит вас об этом в тот момент.</li>
<li><strong>Уполномоченные государственные органы</strong> — в случаях, предусмотренных законодательством.</li>
</ul>

<h2>8. Трансграничная передача данных</h2>
<p>Сайт совместно используется офисами CERINS в нескольких странах. Отправленные вами данные хранятся на сервере, эксплуатируемом CERINS и расположенном в Республике Корея, и могут быть доступны сотрудникам CERINS в странах, где у CERINS есть офисы, для обработки вашего запроса. Поэтому ваши данные могут передаваться за пределы страны вашего проживания.</p>
<p>При передаче данных за рубеж CERINS выполняет процедуры, требуемые законодательством места сбора данных, например составляет досье оценки воздействия трансграничной передачи персональных данных в соответствии с законодательством Вьетнама.</p>

<h2>9. Сроки хранения</h2>
<p>Мы храним данные только в течение срока, необходимого для указанных целей, если законодательство не требует более длительного хранения.</p>
<ul>
<li>Обращения, запросы цены и вложения: в течение времени, необходимого для обработки запроса и связанной с ним переписки; удаляются по вашему требованию или когда в них больше нет необходимости.</li>
<li>Учетная запись: до вашего требования удалить учетную запись или до тех пор, пока в ней есть необходимость.</li>
<li>Материалы заявок на услуги: в течение срока хранения документов, установленного договором и применимым законодательством.</li>
<li>Коды подтверждения электронной почты: перестают действовать через 5 минут.</li>
<li>IP-адреса, используемые для защиты от массовой отправки: хранятся только в памяти сервера около 10 минут и не записываются в базу данных.</li>
</ul>

<h2>10. Защита данных</h2>
<ul>
<li>Пароли хранятся в виде одностороннего шифрования; CERINS не может видеть ваш пароль.</li>
<li>Вложения хранятся в отдельном хранилище, не доступном публично на сайте; скачать их можно только после входа в систему.</li>
<li>Просматривать запросы и материалы могут только сотрудники с учетными записями, которым предоставлены соответствующие права.</li>
<li>Сайт ограничивает количество отправок форм для защиты от автоматической отправки.</li>
</ul>
<p>Ни одна система не является абсолютно безопасной. В случае инцидента, затрагивающего персональные данные, CERINS уведомит уполномоченные органы и затронутых лиц в порядке, предусмотренном законодательством.</p>

<h2>11. Ваши права</h2>
<p>В соответствии с применимым законодательством вы имеете право:</p>
<ul>
<li>Знать об обработке своих персональных данных.</li>
<li>Давать или не давать согласие, а также отзывать согласие.</li>
<li>Просматривать, исправлять данные или требовать их исправления.</li>
<li>Требовать предоставления, удаления данных, ограничения их обработки; возражать против обработки данных.</li>
<li>Подавать жалобы и заявления, обращаться в суд и требовать возмещения ущерба в соответствии с законодательством.</li>
<li>Требовать применения мер защиты своих персональных данных.</li>
</ul>
<p>Если вы находитесь в Европейском союзе, вы также имеете право получить свои данные в общепринятом формате для передачи другой организации и право подать жалобу в надзорный орган по защите данных по месту вашего проживания или работы. Пользователи в других странах имеют права, предусмотренные законодательством о персональных данных своей страны.</p>
<p>Некоторые права могут быть ограничены, если это допускает законодательство, например когда CERINS обязана хранить документы в силу требований закона.</p>

<h2>12. Как реализовать свои права</h2>
<p>Направьте письмо на адрес <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> с адреса электронной почты, который вы использовали при взаимодействии с CERINS, четко указав свое требование. Перед исполнением мы можем попросить вас предоставить дополнительную информацию для подтверждения личности.</p>
<p>CERINS отвечает на требования и исполняет их в сроки, установленные законодательством. Для данных, собранных во Вьетнаме, CERINS отвечает в течение 02 рабочих дней, а затем исполняет требование в срок, установленный для каждого вида требований, например 10 дней для требований о просмотре или исправлении, 15 дней для требований об отзыве согласия или ограничении обработки, 20 дней для требований об удалении.</p>

<h2>13. Отзыв согласия</h2>
<p>Вы можете отозвать согласие в любое время, направив письмо на адрес <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Порядок изменения выбора в отношении рекламных файлов cookie описан в разделе 6. Отзыв согласия не влияет на обработку, осуществленную до этого.</p>

<h2>14. Дети</h2>
<p>Сайт предназначен для организаций и специалистов в области сертификации и инспекции и не предназначен для детей. Мы сознательно не собираем данные детей. Если родитель или законный представитель узнал, что ребенок отправил данные через сайт, пожалуйста, свяжитесь с нами, чтобы мы их удалили.</p>

<h2>15. Сторонние платформы</h2>
<p>На сайте есть ссылки на Zalo, WhatsApp, WeChat, Facebook, LinkedIn, портал проверки сертификатов и другие сайты. Когда вы переходите по этим ссылкам или отправляете резюме по электронной почте, через Zalo или WhatsApp, передаваемые вами данные обрабатываются также в соответствии с политикой соответствующей платформы. CERINS не контролирует, как эти платформы обрабатывают данные.</p>

<h2>16. Изменение политики</h2>
<p>Мы можем обновлять настоящую политику при изменении сайта или законодательства. Дата обновления указывается в начале страницы. Если изменения существенно затрагивают ваши права, мы сообщим об этом на сайте.</p>

<h2>17. Контакты</h2>
<p>Вопросы о персональных данных: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Другие вопросы: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), meta_title = 'Политика конфиденциальности', meta_description = 'Какие персональные данные CERINS собирает через сайт, для чего использует, кому передает, сколько хранит и какие у вас права.'
  WHERE page_id = @pid AND locale = 'ru';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'kk', 'Құпиялылық саясаты', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">Бұл саясат CERINS сайт арқылы қандай дербес деректерді жинайтынын, оларды не үшін пайдаланатынын, кімге беретінін, қанша уақыт сақтайтынын және сіздің өз деректеріңізге қатысты қандай құқықтарыңыз бар екенін түсіндіреді.</p>
<p><strong>Соңғы жаңартылған күні:</strong> 19.12.2026</p>

<h2>1. Қолданылу аясы</h2>
<p>Саясат CERINS сайтының барлық тілдегі нұсқаларына қолданылады: вьетнам, ағылшын, корей, орыс, қазақ, қытай және жапон тілдері. Саясат сайт сілтеме жасайтын басқа тараптардың сайттарына, қосымшаларына немесе платформаларына қолданылмайды.</p>
<p>Сайтты CERINS компаниялар тобы бірлесіп пайдаланады. Бұл саясатта «CERINS», «біз» деп Сеулде (бас кеңсе), Мәскеуде, Алматыда, Ташкентте, Шанхайда, Гуджаратта және Хошимин қаласында кеңселері бар CERINS тобының компаниялары аталады. CERINS сертификаттау, инспекциялау, сынақтарға жәрдемдесу және техникалық құжаттама дайындау қызметтерін көрсетеді.</p>

<h2>2. Деректерге жауапты тұлға</h2>
<p>Сайтты бас кеңсесі Сеулде (Корея Республикасы) орналасқан CERINS Co., Ltd. басқарады және сайт арқылы жиналатын деректерге жалпы жауапты болады. Сіз сұрау салған ел немесе қызмет бойынша жауапты CERINS кеңсесі де сіздің сұрауыңызды қабылдап, өңдейді.</p>
<ul>
<li>Дербес деректерге қатысты барлық мәселелер: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>Жалпы сұрақтар: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. Біз жинайтын деректер</h2>
<p>Сайт тек сіз нысандарға өзіңіз енгізген деректерді, сондай-ақ сайттың жұмыс істеуіне қажетті кейбір техникалық деректерді жинайды. Сайт жеке куәлік нөмірлерін, денсаулық туралы деректерді, биометриялық деректерді немесе банк картасының деректерін жинамайды.</p>
<table class="tbl">
<tr><th>Қашан</th><th>Деректер</th><th>Міндеттілігі</th></tr>
<tr><td>«Байланысу» немесе «Баға сұрау» нысанын жібергенде</td><td>Аты-жөні, электрондық пошта, телефон нөмірі, хабарлама мәтіні; қалауыңыз бойынша: компания атауы, қызықтыратын қызмет, нарық, тақырып, сұрау санаты, тіркелген файлдар (ең көбі 5 файл, әрқайсысы 10 МБ дейін: PDF, Word, Excel, суреттер)</td><td>Аты-жөні, электрондық пошта, телефон нөмірі және мәтін міндетті; оларсыз нысанды жіберу мүмкін емес</td></tr>
<tr><td>Тіркелгі ашқанда</td><td>Логин, құпиясөз, электрондық пошта (электрондық поштаға жіберілетін, 5 минут жарамды 6 таңбалы кодпен расталады), компания атауы, компания телефоны, компания мекенжайы, лауазымы, ел, тіркелгі түрі (жеке тұлға немесе ұйым), хаттарды алу-алмау таңдауы</td><td>Хаттарды алу таңдауынан басқасының бәрі</td></tr>
<tr><td>Жүйеге кіргеннен кейін қызметке өтінім жібергенде</td><td>Компания атауы, байланыс тұлғасы, телефон, электрондық пошта, өнім атауы, HS коды, мақсаты, сипаттамасы; пайдалану нұсқаулығы, сызбалар, қолда бар сертификаттар сияқты құжат файлдары; инспекция қызметтері үшін: күні мен уақыты, орны, объектідегі байланыс тұлғасының аты-жөні мен телефон нөмірі, ескертпелер</td><td>Қызмет түріне байланысты; * белгісі бар өрістер міндетті</td></tr>
<tr><td>Жүйеге кіргеннен кейін қанағаттану бағасын жібергенде</td><td>Аты-жөні, компания, электрондық пошта, баға, пікір</td><td>Нысан бойынша</td></tr>
<tr><td>Сайтқа кіргенде</td><td>Нысандарды жаппай жіберуді бұғаттау үшін сервер жадында уақытша пайдаланылатын IP мекенжайы; 6-бөлімде көрсетілген cookie файлдары мен браузерде сақталатын деректер; тек сайттың жұмысы мен қауіпсіздігі үшін пайдаланылатын сервердің техникалық журналдары</td><td>Автоматты түрде</td></tr>
</table>
<p>Басқа адамдардың дербес деректерін олардың рұқсатынсыз жібермеңіз және хабарламаларға немесе тіркелген файлдарға қажетсіз құпия деректерді қоспаңыз.</p>

<h2>4. Деректерді пайдалану мақсаттары</h2>
<ul>
<li>Сұрақтарға жауап беру, сіз сұраған қызметтер туралы баға ұсыныстары мен ақпарат жіберу.</li>
<li>Тіркелгі ашу және оны басқару, жүйеге кіруге, қызметке өтінім жіберуге және оны қадағалауға мүмкіндік беру.</li>
<li>Қызметке өтінімдерді орындау, өтінім мәртебесі туралы хабарламаларды электрондық поштамен жіберу.</li>
<li>Қызмет сапасын жақсарту үшін пікірлерді тіркеу.</li>
<li>Тіркелу кезінде хат алуға келісім берген пайдаланушыларға ақпараттық хаттар жіберу.</li>
<li>Google-дағы жарнаманың тиімділігін өлшеу — тек cookie туралы хабарламада «Келісемін» батырмасын басқан жағдайда.</li>
<li>Сайтты қорғау, нысандардың автоматты түрде жіберілуіне және теріс пайдалануға жол бермеу.</li>
<li>Заңнамада көзделген міндеттерді орындау.</li>
</ul>
<p>Біз дербес деректерді сатпаймыз және оларды сіз үшін құқықтық салдары бар автоматтандырылған шешімдер қабылдауға пайдаланбаймыз.</p>

<h2>5. Деректерді өңдеу негіздері</h2>
<ul>
<li><strong>Сіздің келісіміңіз:</strong> нысанды жібергенде, тіркелгі ашқанда, хат алуды таңдағанда немесе жарнамалық cookie файлдарын қабылдағанда.</li>
<li><strong>Сізбен жасалған уағдаластықты орындау:</strong> қызметке өтінімдерді, баға ұсыныстарын және шарттарды өңдегенде.</li>
<li><strong>Заңды міндет:</strong> заңнама деректерді сақтауды немесе беруді талап еткенде.</li>
<li><strong>CERINS-тің заңды мүдделері:</strong> сайттың қауіпсіздігін қамтамасыз ету және теріс пайдалануға қарсы тұру, ең аз қажетті көлемде.</li>
</ul>

<h2>6. Cookie файлдары және браузерде сақталатын деректер</h2>
<table class="tbl">
<tr><th>Атауы</th><th>Түрі</th><th>Мақсаты</th><th>Сақтау мерзімі</th></tr>
<tr><td>cerins_uid</td><td>Қажетті cookie</td><td>Жүйеге кіру күйін сақтайды; тек жүйеге кіргенде жасалады</td><td>7 күн немесе жүйеден шыққанға дейін</td></tr>
<tr><td>cerins-cookie</td><td>Браузер қоймасы</td><td>Cookie бойынша «Келісемін» немесе «Бас тарту» таңдағаныңызды есте сақтайды</td><td>Браузер деректерін жойғанға дейін</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>Браузер қоймасы</td><td>Жаңалық хабарламасын 1 күн бойы қайта көрсетпейді; жаңалықтар тізімін көру түрін есте сақтайды</td><td>Браузер деректерін жойғанға дейін</td></tr>
<tr><td>Google Ads тегі</td><td>Google жарнамалық cookie файлы</td><td>Жарнаманың тиімділігін өлшейді; тек «Келісемін» батырмасын басқаннан кейін жүктеледі</td><td>Google саясатына сәйкес</td></tr>
</table>
<p>«Бас тарту» батырмасын бассаңыз, Google Ads тегі жүктелмейді. Таңдауыңызды кез келген уақытта сайттың төменгі бөлігіндегі «Cookie баптаулары» батырмасы арқылы өзгерте аласыз.</p>
<p>Кеңселер желісі бетінде Google Maps картасы көрсетіледі; карта жүктелгенде Google сіздің IP мекенжайыңызды және браузер туралы ақпаратты алады. Шанхай кеңсесінің картасы Baidu Maps қолданады және тек көру батырмасын басқанда жүктеледі.</p>

<h2>7. Деректерді кім алады</h2>
<ul>
<li><strong>CERINS-тің уәкілетті қызметкерлері</strong> — сіздің сұрауыңызға жауапты кеңседе және өзара іс-қимыл қажет болғанда басқа елдердегі CERINS кеңселерінде, соның ішінде Кореядағы бас кеңседе.</li>
<li><strong>CERINS-ке қызмет көрсетушілер:</strong> сервер қызметтері және нысан мазмұнын CERINS пошта жәшіктеріне жеткізуге арналған электрондық пошта қызметі.</li>
<li><strong>Google:</strong> тек сіз келісім берген жағдайда жарнамалық cookie деректері және Google Maps картасы жүктелгенде техникалық деректер.</li>
<li><strong>Сертификаттау органдары, сынақ зертханалары немесе басқа серіктестер:</strong> сайт арқылы сұрау жіберу кезеңінде CERINS сіздің деректеріңізді сыртқы тараптарға бермейді. Сұрауды қарап, сізбен талқылағаннан кейін қызметті көрсету үшін осы тараптар қажет болса, CERINS бұл туралы сізге сол кезде хабарлайды.</li>
<li><strong>Уәкілетті мемлекеттік органдар</strong> — заңнама талап еткен жағдайда.</li>
</ul>

<h2>8. Деректерді шетелге беру</h2>
<p>Сайтты бірнеше елдегі CERINS кеңселері бірлесіп пайдаланады. Сіз жіберген деректер Корея Республикасында орналасқан, CERINS басқаратын серверде сақталады және сұрауыңызды өңдеу үшін CERINS кеңселері бар елдердегі CERINS қызметкерлері оларға қол жеткізуі мүмкін. Сондықтан сіздің деректеріңіз сіз тұратын елден тыс жерге берілуі мүмкін.</p>
<p>Деректерді шетелге берген кезде CERINS деректер жиналған жердің заңнамасы талап ететін рәсімдерді орындайды, мысалы Вьетнам заңнамасына сәйкес дербес деректерді трансшекаралық беруге әсерін бағалау құжаттамасын дайындайды.</p>

<h2>9. Сақтау мерзімі</h2>
<p>Заңнама ұзағырақ сақтауды талап етпесе, біз деректерді тек көрсетілген мақсаттарға қажетті мерзім ішінде сақтаймыз.</p>
<ul>
<li>Байланыс сұраулары, баға сұраулары және тіркелген файлдар: сұрауды және оған қатысты хат алмасуды өңдеуге қажетті мерзім ішінде; сіздің талабыңыз бойынша немесе қажеттілік болмаған кезде жойылады.</li>
<li>Тіркелгі: сіз тіркелгіні жоюды талап еткенге дейін немесе тіркелгі қажет болмай қалғанға дейін.</li>
<li>Қызметке өтінім материалдары: шартта және тиісті заңнамада белгіленген құжаттарды сақтау мерзімі ішінде.</li>
<li>Электрондық поштаны растау кодтары: 5 минуттан кейін күшін жояды.</li>
<li>Жаппай жіберуге қарсы пайдаланылатын IP мекенжайлары: тек сервер жадында шамамен 10 минут сақталады, дерекқорға жазылмайды.</li>
</ul>

<h2>10. Деректерді қорғау</h2>
<ul>
<li>Құпиясөздер бір жақты шифрлау түрінде сақталады; CERINS сіздің құпиясөзіңізді көре алмайды.</li>
<li>Тіркелген файлдар сайтта жария етілмейтін жеке қоймада сақталады; оларды тек жүйеге кіргеннен кейін жүктеп алуға болады.</li>
<li>Сұраулар мен материалдарды тек құқық берілген тіркелгісі бар қызметкерлер ғана көре алады.</li>
<li>Сайт автоматты жіберуге жол бермеу үшін нысандарды жіберу санын шектейді.</li>
</ul>
<p>Ешбір жүйе толықтай қауіпсіз емес. Дербес деректерге әсер ететін оқиға орын алса, CERINS заңнамаға сәйкес уәкілетті органдарға және зардап шеккен адамдарға хабарлайды.</p>

<h2>11. Сіздің құқықтарыңыз</h2>
<p>Қолданылатын заңнамаға сәйкес сіз мынадай құқықтарға иесіз:</p>
<ul>
<li>Өз дербес деректеріңіздің өңделуі туралы білу.</li>
<li>Келісім беру немесе бермеу, сондай-ақ келісімді кері қайтарып алу.</li>
<li>Деректерді көру, түзету немесе түзетуді талап ету.</li>
<li>Деректерді беруді, жоюды, оларды өңдеуді шектеуді талап ету; деректерді өңдеуге қарсылық білдіру.</li>
<li>Заңнамаға сәйкес шағым, арыз беру, сотқа жүгіну және залалды өтеуді талап ету.</li>
<li>Өз дербес деректеріңізді қорғау шараларын қолдануды талап ету.</li>
</ul>
<p>Егер сіз Еуропалық Одақта болсаңыз, сонымен қатар өз деректеріңізді басқа ұйымға беру үшін жалпыға ортақ форматта алуға және тұратын немесе жұмыс істейтін жеріңіздегі деректерді қорғау жөніндегі органға шағым беруге құқығыңыз бар. Басқа елдердегі пайдаланушылардың өз елінің дербес деректер туралы заңнамасында көзделген құқықтары бар.</p>
<p>Кейбір құқықтар заңнама рұқсат еткен жағдайда шектелуі мүмкін, мысалы CERINS заңды міндетке сәйкес құжаттарды сақтауы тиіс болғанда.</p>

<h2>12. Құқықтарды жүзеге асыру тәсілі</h2>
<p>CERINS-пен байланыста пайдаланған электрондық пошта мекенжайыңыздан <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> мекенжайына талабыңызды нақты көрсетіп хат жіберіңіз. Орындамас бұрын біз жеке басыңызды растау үшін қосымша ақпарат сұрауымыз мүмкін.</p>
<p>CERINS талаптарға заңнамада белгіленген мерзімде жауап береді және оларды орындайды. Вьетнамда жиналған деректер бойынша CERINS 02 жұмыс күні ішінде жауап береді, содан кейін талаптың әр түріне белгіленген мерзімде орындайды, мысалы көру немесе түзету туралы талаптар үшін 10 күн, келісімді кері қайтарып алу немесе өңдеуді шектеу туралы талаптар үшін 15 күн, жою туралы талаптар үшін 20 күн.</p>

<h2>13. Келісімді кері қайтарып алу</h2>
<p>Сіз <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> мекенжайына хат жіберу арқылы келісіміңізді кез келген уақытта кері қайтарып ала аласыз. Жарнамалық cookie файлдары бойынша таңдауды өзгерту тәсілін 6-бөлімнен қараңыз. Келісімді кері қайтарып алу оған дейін жүргізілген өңдеуге әсер етпейді.</p>

<h2>14. Балалар</h2>
<p>Сайт ұйымдарға және сертификаттау, инспекциялау саласында жұмыс істейтін адамдарға арналған, балаларға арналмаған. Біз балалардың деректерін әдейі жинамаймыз. Егер ата-ана немесе қамқоршы баланың сайт арқылы деректер жібергенін білсе, оларды жоюымыз үшін бізбен байланысыңыз.</p>

<h2>15. Сыртқы платформалар</h2>
<p>Сайтта Zalo, WhatsApp, WeChat, Facebook, LinkedIn, сертификаттарды тексеру порталы және басқа сайттарға сілтемелер бар. Осы сілтемелерді басқанда немесе түйіндемені электрондық пошта, Zalo не WhatsApp арқылы жібергенде, сіз бөліскен деректер сол платформаның саясатына сәйкес те өңделеді. CERINS бұл платформалардың деректерді қалай өңдейтінін бақыламайды.</p>

<h2>16. Саясатқа өзгерістер</h2>
<p>Сайт немесе заңнама өзгерген кезде біз осы саясатты жаңартуымыз мүмкін. Жаңартылған күні беттің басында көрсетіледі. Егер өзгеріс сіздің құқықтарыңызға айтарлықтай әсер етсе, біз бұл туралы сайтта хабарлаймыз.</p>

<h2>17. Байланыс</h2>
<p>Дербес деректер туралы сұрақтар: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Басқа сұрақтар: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), 'Құпиялылық саясаты', 'CERINS сайт арқылы қандай дербес деректерді жинайды, не үшін пайдаланады, кімге береді, қанша сақтайды және сіздің құқықтарыңыз.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'kk');
UPDATE page_translations SET title = 'Құпиялылық саясаты', content = JSON_QUOTE('<p class="lead">Бұл саясат CERINS сайт арқылы қандай дербес деректерді жинайтынын, оларды не үшін пайдаланатынын, кімге беретінін, қанша уақыт сақтайтынын және сіздің өз деректеріңізге қатысты қандай құқықтарыңыз бар екенін түсіндіреді.</p>
<p><strong>Соңғы жаңартылған күні:</strong> 19.12.2026</p>

<h2>1. Қолданылу аясы</h2>
<p>Саясат CERINS сайтының барлық тілдегі нұсқаларына қолданылады: вьетнам, ағылшын, корей, орыс, қазақ, қытай және жапон тілдері. Саясат сайт сілтеме жасайтын басқа тараптардың сайттарына, қосымшаларына немесе платформаларына қолданылмайды.</p>
<p>Сайтты CERINS компаниялар тобы бірлесіп пайдаланады. Бұл саясатта «CERINS», «біз» деп Сеулде (бас кеңсе), Мәскеуде, Алматыда, Ташкентте, Шанхайда, Гуджаратта және Хошимин қаласында кеңселері бар CERINS тобының компаниялары аталады. CERINS сертификаттау, инспекциялау, сынақтарға жәрдемдесу және техникалық құжаттама дайындау қызметтерін көрсетеді.</p>

<h2>2. Деректерге жауапты тұлға</h2>
<p>Сайтты бас кеңсесі Сеулде (Корея Республикасы) орналасқан CERINS Co., Ltd. басқарады және сайт арқылы жиналатын деректерге жалпы жауапты болады. Сіз сұрау салған ел немесе қызмет бойынша жауапты CERINS кеңсесі де сіздің сұрауыңызды қабылдап, өңдейді.</p>
<ul>
<li>Дербес деректерге қатысты барлық мәселелер: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>Жалпы сұрақтар: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. Біз жинайтын деректер</h2>
<p>Сайт тек сіз нысандарға өзіңіз енгізген деректерді, сондай-ақ сайттың жұмыс істеуіне қажетті кейбір техникалық деректерді жинайды. Сайт жеке куәлік нөмірлерін, денсаулық туралы деректерді, биометриялық деректерді немесе банк картасының деректерін жинамайды.</p>
<table class="tbl">
<tr><th>Қашан</th><th>Деректер</th><th>Міндеттілігі</th></tr>
<tr><td>«Байланысу» немесе «Баға сұрау» нысанын жібергенде</td><td>Аты-жөні, электрондық пошта, телефон нөмірі, хабарлама мәтіні; қалауыңыз бойынша: компания атауы, қызықтыратын қызмет, нарық, тақырып, сұрау санаты, тіркелген файлдар (ең көбі 5 файл, әрқайсысы 10 МБ дейін: PDF, Word, Excel, суреттер)</td><td>Аты-жөні, электрондық пошта, телефон нөмірі және мәтін міндетті; оларсыз нысанды жіберу мүмкін емес</td></tr>
<tr><td>Тіркелгі ашқанда</td><td>Логин, құпиясөз, электрондық пошта (электрондық поштаға жіберілетін, 5 минут жарамды 6 таңбалы кодпен расталады), компания атауы, компания телефоны, компания мекенжайы, лауазымы, ел, тіркелгі түрі (жеке тұлға немесе ұйым), хаттарды алу-алмау таңдауы</td><td>Хаттарды алу таңдауынан басқасының бәрі</td></tr>
<tr><td>Жүйеге кіргеннен кейін қызметке өтінім жібергенде</td><td>Компания атауы, байланыс тұлғасы, телефон, электрондық пошта, өнім атауы, HS коды, мақсаты, сипаттамасы; пайдалану нұсқаулығы, сызбалар, қолда бар сертификаттар сияқты құжат файлдары; инспекция қызметтері үшін: күні мен уақыты, орны, объектідегі байланыс тұлғасының аты-жөні мен телефон нөмірі, ескертпелер</td><td>Қызмет түріне байланысты; * белгісі бар өрістер міндетті</td></tr>
<tr><td>Жүйеге кіргеннен кейін қанағаттану бағасын жібергенде</td><td>Аты-жөні, компания, электрондық пошта, баға, пікір</td><td>Нысан бойынша</td></tr>
<tr><td>Сайтқа кіргенде</td><td>Нысандарды жаппай жіберуді бұғаттау үшін сервер жадында уақытша пайдаланылатын IP мекенжайы; 6-бөлімде көрсетілген cookie файлдары мен браузерде сақталатын деректер; тек сайттың жұмысы мен қауіпсіздігі үшін пайдаланылатын сервердің техникалық журналдары</td><td>Автоматты түрде</td></tr>
</table>
<p>Басқа адамдардың дербес деректерін олардың рұқсатынсыз жібермеңіз және хабарламаларға немесе тіркелген файлдарға қажетсіз құпия деректерді қоспаңыз.</p>

<h2>4. Деректерді пайдалану мақсаттары</h2>
<ul>
<li>Сұрақтарға жауап беру, сіз сұраған қызметтер туралы баға ұсыныстары мен ақпарат жіберу.</li>
<li>Тіркелгі ашу және оны басқару, жүйеге кіруге, қызметке өтінім жіберуге және оны қадағалауға мүмкіндік беру.</li>
<li>Қызметке өтінімдерді орындау, өтінім мәртебесі туралы хабарламаларды электрондық поштамен жіберу.</li>
<li>Қызмет сапасын жақсарту үшін пікірлерді тіркеу.</li>
<li>Тіркелу кезінде хат алуға келісім берген пайдаланушыларға ақпараттық хаттар жіберу.</li>
<li>Google-дағы жарнаманың тиімділігін өлшеу — тек cookie туралы хабарламада «Келісемін» батырмасын басқан жағдайда.</li>
<li>Сайтты қорғау, нысандардың автоматты түрде жіберілуіне және теріс пайдалануға жол бермеу.</li>
<li>Заңнамада көзделген міндеттерді орындау.</li>
</ul>
<p>Біз дербес деректерді сатпаймыз және оларды сіз үшін құқықтық салдары бар автоматтандырылған шешімдер қабылдауға пайдаланбаймыз.</p>

<h2>5. Деректерді өңдеу негіздері</h2>
<ul>
<li><strong>Сіздің келісіміңіз:</strong> нысанды жібергенде, тіркелгі ашқанда, хат алуды таңдағанда немесе жарнамалық cookie файлдарын қабылдағанда.</li>
<li><strong>Сізбен жасалған уағдаластықты орындау:</strong> қызметке өтінімдерді, баға ұсыныстарын және шарттарды өңдегенде.</li>
<li><strong>Заңды міндет:</strong> заңнама деректерді сақтауды немесе беруді талап еткенде.</li>
<li><strong>CERINS-тің заңды мүдделері:</strong> сайттың қауіпсіздігін қамтамасыз ету және теріс пайдалануға қарсы тұру, ең аз қажетті көлемде.</li>
</ul>

<h2>6. Cookie файлдары және браузерде сақталатын деректер</h2>
<table class="tbl">
<tr><th>Атауы</th><th>Түрі</th><th>Мақсаты</th><th>Сақтау мерзімі</th></tr>
<tr><td>cerins_uid</td><td>Қажетті cookie</td><td>Жүйеге кіру күйін сақтайды; тек жүйеге кіргенде жасалады</td><td>7 күн немесе жүйеден шыққанға дейін</td></tr>
<tr><td>cerins-cookie</td><td>Браузер қоймасы</td><td>Cookie бойынша «Келісемін» немесе «Бас тарту» таңдағаныңызды есте сақтайды</td><td>Браузер деректерін жойғанға дейін</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>Браузер қоймасы</td><td>Жаңалық хабарламасын 1 күн бойы қайта көрсетпейді; жаңалықтар тізімін көру түрін есте сақтайды</td><td>Браузер деректерін жойғанға дейін</td></tr>
<tr><td>Google Ads тегі</td><td>Google жарнамалық cookie файлы</td><td>Жарнаманың тиімділігін өлшейді; тек «Келісемін» батырмасын басқаннан кейін жүктеледі</td><td>Google саясатына сәйкес</td></tr>
</table>
<p>«Бас тарту» батырмасын бассаңыз, Google Ads тегі жүктелмейді. Таңдауыңызды кез келген уақытта сайттың төменгі бөлігіндегі «Cookie баптаулары» батырмасы арқылы өзгерте аласыз.</p>
<p>Кеңселер желісі бетінде Google Maps картасы көрсетіледі; карта жүктелгенде Google сіздің IP мекенжайыңызды және браузер туралы ақпаратты алады. Шанхай кеңсесінің картасы Baidu Maps қолданады және тек көру батырмасын басқанда жүктеледі.</p>

<h2>7. Деректерді кім алады</h2>
<ul>
<li><strong>CERINS-тің уәкілетті қызметкерлері</strong> — сіздің сұрауыңызға жауапты кеңседе және өзара іс-қимыл қажет болғанда басқа елдердегі CERINS кеңселерінде, соның ішінде Кореядағы бас кеңседе.</li>
<li><strong>CERINS-ке қызмет көрсетушілер:</strong> сервер қызметтері және нысан мазмұнын CERINS пошта жәшіктеріне жеткізуге арналған электрондық пошта қызметі.</li>
<li><strong>Google:</strong> тек сіз келісім берген жағдайда жарнамалық cookie деректері және Google Maps картасы жүктелгенде техникалық деректер.</li>
<li><strong>Сертификаттау органдары, сынақ зертханалары немесе басқа серіктестер:</strong> сайт арқылы сұрау жіберу кезеңінде CERINS сіздің деректеріңізді сыртқы тараптарға бермейді. Сұрауды қарап, сізбен талқылағаннан кейін қызметті көрсету үшін осы тараптар қажет болса, CERINS бұл туралы сізге сол кезде хабарлайды.</li>
<li><strong>Уәкілетті мемлекеттік органдар</strong> — заңнама талап еткен жағдайда.</li>
</ul>

<h2>8. Деректерді шетелге беру</h2>
<p>Сайтты бірнеше елдегі CERINS кеңселері бірлесіп пайдаланады. Сіз жіберген деректер Корея Республикасында орналасқан, CERINS басқаратын серверде сақталады және сұрауыңызды өңдеу үшін CERINS кеңселері бар елдердегі CERINS қызметкерлері оларға қол жеткізуі мүмкін. Сондықтан сіздің деректеріңіз сіз тұратын елден тыс жерге берілуі мүмкін.</p>
<p>Деректерді шетелге берген кезде CERINS деректер жиналған жердің заңнамасы талап ететін рәсімдерді орындайды, мысалы Вьетнам заңнамасына сәйкес дербес деректерді трансшекаралық беруге әсерін бағалау құжаттамасын дайындайды.</p>

<h2>9. Сақтау мерзімі</h2>
<p>Заңнама ұзағырақ сақтауды талап етпесе, біз деректерді тек көрсетілген мақсаттарға қажетті мерзім ішінде сақтаймыз.</p>
<ul>
<li>Байланыс сұраулары, баға сұраулары және тіркелген файлдар: сұрауды және оған қатысты хат алмасуды өңдеуге қажетті мерзім ішінде; сіздің талабыңыз бойынша немесе қажеттілік болмаған кезде жойылады.</li>
<li>Тіркелгі: сіз тіркелгіні жоюды талап еткенге дейін немесе тіркелгі қажет болмай қалғанға дейін.</li>
<li>Қызметке өтінім материалдары: шартта және тиісті заңнамада белгіленген құжаттарды сақтау мерзімі ішінде.</li>
<li>Электрондық поштаны растау кодтары: 5 минуттан кейін күшін жояды.</li>
<li>Жаппай жіберуге қарсы пайдаланылатын IP мекенжайлары: тек сервер жадында шамамен 10 минут сақталады, дерекқорға жазылмайды.</li>
</ul>

<h2>10. Деректерді қорғау</h2>
<ul>
<li>Құпиясөздер бір жақты шифрлау түрінде сақталады; CERINS сіздің құпиясөзіңізді көре алмайды.</li>
<li>Тіркелген файлдар сайтта жария етілмейтін жеке қоймада сақталады; оларды тек жүйеге кіргеннен кейін жүктеп алуға болады.</li>
<li>Сұраулар мен материалдарды тек құқық берілген тіркелгісі бар қызметкерлер ғана көре алады.</li>
<li>Сайт автоматты жіберуге жол бермеу үшін нысандарды жіберу санын шектейді.</li>
</ul>
<p>Ешбір жүйе толықтай қауіпсіз емес. Дербес деректерге әсер ететін оқиға орын алса, CERINS заңнамаға сәйкес уәкілетті органдарға және зардап шеккен адамдарға хабарлайды.</p>

<h2>11. Сіздің құқықтарыңыз</h2>
<p>Қолданылатын заңнамаға сәйкес сіз мынадай құқықтарға иесіз:</p>
<ul>
<li>Өз дербес деректеріңіздің өңделуі туралы білу.</li>
<li>Келісім беру немесе бермеу, сондай-ақ келісімді кері қайтарып алу.</li>
<li>Деректерді көру, түзету немесе түзетуді талап ету.</li>
<li>Деректерді беруді, жоюды, оларды өңдеуді шектеуді талап ету; деректерді өңдеуге қарсылық білдіру.</li>
<li>Заңнамаға сәйкес шағым, арыз беру, сотқа жүгіну және залалды өтеуді талап ету.</li>
<li>Өз дербес деректеріңізді қорғау шараларын қолдануды талап ету.</li>
</ul>
<p>Егер сіз Еуропалық Одақта болсаңыз, сонымен қатар өз деректеріңізді басқа ұйымға беру үшін жалпыға ортақ форматта алуға және тұратын немесе жұмыс істейтін жеріңіздегі деректерді қорғау жөніндегі органға шағым беруге құқығыңыз бар. Басқа елдердегі пайдаланушылардың өз елінің дербес деректер туралы заңнамасында көзделген құқықтары бар.</p>
<p>Кейбір құқықтар заңнама рұқсат еткен жағдайда шектелуі мүмкін, мысалы CERINS заңды міндетке сәйкес құжаттарды сақтауы тиіс болғанда.</p>

<h2>12. Құқықтарды жүзеге асыру тәсілі</h2>
<p>CERINS-пен байланыста пайдаланған электрондық пошта мекенжайыңыздан <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> мекенжайына талабыңызды нақты көрсетіп хат жіберіңіз. Орындамас бұрын біз жеке басыңызды растау үшін қосымша ақпарат сұрауымыз мүмкін.</p>
<p>CERINS талаптарға заңнамада белгіленген мерзімде жауап береді және оларды орындайды. Вьетнамда жиналған деректер бойынша CERINS 02 жұмыс күні ішінде жауап береді, содан кейін талаптың әр түріне белгіленген мерзімде орындайды, мысалы көру немесе түзету туралы талаптар үшін 10 күн, келісімді кері қайтарып алу немесе өңдеуді шектеу туралы талаптар үшін 15 күн, жою туралы талаптар үшін 20 күн.</p>

<h2>13. Келісімді кері қайтарып алу</h2>
<p>Сіз <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> мекенжайына хат жіберу арқылы келісіміңізді кез келген уақытта кері қайтарып ала аласыз. Жарнамалық cookie файлдары бойынша таңдауды өзгерту тәсілін 6-бөлімнен қараңыз. Келісімді кері қайтарып алу оған дейін жүргізілген өңдеуге әсер етпейді.</p>

<h2>14. Балалар</h2>
<p>Сайт ұйымдарға және сертификаттау, инспекциялау саласында жұмыс істейтін адамдарға арналған, балаларға арналмаған. Біз балалардың деректерін әдейі жинамаймыз. Егер ата-ана немесе қамқоршы баланың сайт арқылы деректер жібергенін білсе, оларды жоюымыз үшін бізбен байланысыңыз.</p>

<h2>15. Сыртқы платформалар</h2>
<p>Сайтта Zalo, WhatsApp, WeChat, Facebook, LinkedIn, сертификаттарды тексеру порталы және басқа сайттарға сілтемелер бар. Осы сілтемелерді басқанда немесе түйіндемені электрондық пошта, Zalo не WhatsApp арқылы жібергенде, сіз бөліскен деректер сол платформаның саясатына сәйкес те өңделеді. CERINS бұл платформалардың деректерді қалай өңдейтінін бақыламайды.</p>

<h2>16. Саясатқа өзгерістер</h2>
<p>Сайт немесе заңнама өзгерген кезде біз осы саясатты жаңартуымыз мүмкін. Жаңартылған күні беттің басында көрсетіледі. Егер өзгеріс сіздің құқықтарыңызға айтарлықтай әсер етсе, біз бұл туралы сайтта хабарлаймыз.</p>

<h2>17. Байланыс</h2>
<p>Дербес деректер туралы сұрақтар: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>. Басқа сұрақтар: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>.</p>'), meta_title = 'Құпиялылық саясаты', meta_description = 'CERINS сайт арқылы қандай дербес деректерді жинайды, не үшін пайдаланады, кімге береді, қанша сақтайды және сіздің құқықтарыңыз.'
  WHERE page_id = @pid AND locale = 'kk';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'zh', '隐私政策', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">本政策说明 CERINS 通过网站收集哪些个人信息、用于何种目的、与谁共享、保存多长时间，以及您对自己的个人信息享有哪些权利。</p>
<p><strong>最后更新：</strong>2026年12月19日</p>

<h2>1. 适用范围</h2>
<p>本政策适用于 CERINS 网站的所有语言版本：越南语、英语、韩语、俄语、哈萨克语、中文和日语。本政策不适用于本网站所链接的其他方的网站、应用程序或平台。</p>
<p>本网站由 CERINS 集团各公司共同使用。在本政策中，“CERINS”“我们”是指 CERINS 集团旗下的公司，在首尔（总部）、莫斯科、阿拉木图、塔什干、上海、古吉拉特和胡志明市设有办事处。CERINS 提供认证、检验、测试支持和技术文件编制服务。</p>

<h2>2. 个人信息责任主体</h2>
<p>本网站由总部位于韩国首尔的 CERINS Co., Ltd. 运营，并对通过本网站收集的个人信息承担总体责任。负责您所咨询的国家或服务的 CERINS 办事处也会一同接收和处理您的请求。</p>
<ul>
<li>所有个人信息相关事宜：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>一般咨询：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. 我们收集的个人信息</h2>
<p>本网站仅收集您自行在表单中填写的信息，以及网站运行所需的部分技术数据。本网站不收集身份证号码、健康信息、生物识别信息或银行卡信息。</p>
<table class="tbl">
<tr><th>场景</th><th>信息</th><th>是否必填</th></tr>
<tr><td>提交“联系我们”或“申请报价”表单</td><td>姓名、电子邮箱、电话号码、留言内容；选填：公司名称、关注的服务、市场、主题、咨询类别、附件（最多 5 个文件，每个不超过 10 MB：PDF、Word、Excel、图片）</td><td>姓名、电子邮箱、电话号码、内容为必填项；缺少则无法提交</td></tr>
<tr><td>注册账户</td><td>用户名、密码、电子邮箱（通过发送至邮箱的 6 位验证码验证，有效期 5 分钟）、公司名称、公司电话、公司地址、职务、国家、账户类型（个人或企业）、是否接收邮件的选择</td><td>除是否接收邮件的选择外，均为必填</td></tr>
<tr><td>登录后提交服务申请</td><td>公司名称、联系人、电话、电子邮箱、产品名称、HS 编码、用途、描述；使用说明书、图纸、现有证书等文件；检验服务另需：日期时间、地点、现场联系人姓名及电话、备注</td><td>视服务类型而定，带 * 的栏目为必填</td></tr>
<tr><td>登录后提交满意度评价</td><td>姓名、公司、电子邮箱、评分、意见</td><td>以表单为准</td></tr>
<tr><td>访问网站</td><td>IP 地址，仅临时在服务器内存中用于阻止批量提交表单；第 6 节所述的 Cookie 和浏览器本地存储数据；服务器技术日志，仅用于网站运行和安全保障</td><td>自动收集</td></tr>
</table>
<p>未经他人许可，请勿发送他人的个人信息；也请勿在留言或附件中发送不必要的敏感信息。</p>

<h2>4. 个人信息的使用目的</h2>
<ul>
<li>回答您的问题，发送报价及您所申请服务的相关信息。</li>
<li>创建和管理账户，使您能够登录、提交和跟踪服务申请。</li>
<li>办理服务申请，通过电子邮件发送申请状态通知。</li>
<li>记录评价意见，以改进服务质量。</li>
<li>向注册时选择接收邮件的用户发送资讯邮件。</li>
<li>衡量 Google 广告效果，仅在您于 Cookie 提示中点击“同意”时进行。</li>
<li>保护网站，防止自动提交表单和滥用行为。</li>
<li>履行法律法规规定的义务。</li>
</ul>
<p>我们不出售个人信息，也不将个人信息用于对您产生法律影响的自动化决策。</p>

<h2>5. 处理个人信息的依据</h2>
<ul>
<li><strong>您的同意：</strong>当您提交表单、注册账户、选择接收邮件或接受广告 Cookie 时。</li>
<li><strong>履行与您的约定：</strong>处理服务申请、报价和合同时。</li>
<li><strong>法定义务：</strong>法律要求保存或提供个人信息时。</li>
<li><strong>CERINS 的合法利益：</strong>在必要的最小范围内保障网站安全、防止滥用。</li>
</ul>

<h2>6. Cookie 和浏览器本地存储数据</h2>
<table class="tbl">
<tr><th>名称</th><th>类型</th><th>目的</th><th>保存期限</th></tr>
<tr><td>cerins_uid</td><td>必要 Cookie</td><td>保持登录状态；仅在您登录时创建</td><td>7 天或至退出登录</td></tr>
<tr><td>cerins-cookie</td><td>浏览器本地存储</td><td>记住您对 Cookie 选择了“同意”还是“拒绝”</td><td>至您清除浏览器数据</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>浏览器本地存储</td><td>1 天内不再显示新闻提示；记住新闻列表的浏览方式</td><td>至您清除浏览器数据</td></tr>
<tr><td>Google Ads 标签</td><td>Google 广告 Cookie</td><td>衡量广告效果；仅在您点击“同意”后加载</td><td>依照 Google 的政策</td></tr>
</table>
<p>如果您点击“拒绝”，Google Ads 标签将不会加载。您可以随时通过页脚的“Cookie 设置”按钮更改选择。</p>
<p>网络页面显示 Google Maps 地图；地图加载时，Google 会获取您的 IP 地址和浏览器信息。上海办事处的地图使用百度地图，仅在您点击查看时加载。</p>

<h2>7. 个人信息的接收方</h2>
<ul>
<li><strong>经授权的 CERINS 员工：</strong>负责您请求的办事处，以及在需要协作时其他国家的 CERINS 办事处，包括韩国总部。</li>
<li><strong>CERINS 的服务提供商：</strong>服务器服务，以及用于将表单内容发送至 CERINS 邮箱的电子邮件服务。</li>
<li><strong>Google：</strong>仅限您同意时的广告 Cookie 数据，以及加载 Google Maps 地图时的技术数据。</li>
<li><strong>认证机构、测试实验室或其他合作方：</strong>在通过网站提交请求的阶段，CERINS 不会将您的个人信息提供给外部各方。如果在审查请求并与您沟通后，服务的实施需要这些机构参与，CERINS 将在届时告知您。</li>
<li><strong>有权的国家机关：</strong>在法律要求时。</li>
</ul>

<h2>8. 个人信息的跨境传输</h2>
<p>本网站由 CERINS 在多个国家的办事处共同使用。您提交的信息存储在由 CERINS 运营、位于韩国的服务器上，并可能为处理您的请求而由设有 CERINS 办事处的国家的 CERINS 员工访问。因此，您的个人信息可能会被传输到您居住国以外。</p>
<p>向境外传输个人信息时，CERINS 将履行信息收集地法律要求的程序，例如依照越南法律编制个人信息跨境传输影响评估材料。</p>

<h2>9. 保存期限</h2>
<p>除法律要求更长的保存期限外，我们仅在实现所述目的所需的期限内保存个人信息。</p>
<ul>
<li>联系请求、报价请求及附件：在处理请求及相关沟通所需的期限内保存；在您要求或不再需要时删除。</li>
<li>账户：保存至您要求删除账户或账户不再需要时。</li>
<li>服务申请材料：按照合同及相关法律规定的档案保存期限保存。</li>
<li>邮箱验证码：5 分钟后失效。</li>
<li>用于防止批量提交的 IP 地址：仅在服务器内存中保留约 10 分钟，不写入数据库。</li>
</ul>

<h2>10. 个人信息保护措施</h2>
<ul>
<li>密码以单向加密形式存储，CERINS 无法查看您的密码。</li>
<li>附件存储在单独的存储区域，不在网站上公开；仅在登录后才能下载。</li>
<li>只有拥有授权账户的员工才能查看请求和材料。</li>
<li>网站限制表单提交次数，以防止自动提交。</li>
</ul>
<p>没有任何系统是绝对安全的。如果发生影响个人信息的事件，CERINS 将依照法律规定通知有关主管机关和受影响的个人。</p>

<h2>11. 您的权利</h2>
<p>根据适用法律，您享有以下权利：</p>
<ul>
<li>知悉其个人信息的处理情况。</li>
<li>同意或不同意，以及撤回同意。</li>
<li>查阅、更正或要求更正个人信息。</li>
<li>要求提供、删除个人信息或限制处理；反对处理个人信息。</li>
<li>依法投诉、举报、提起诉讼并要求赔偿损失。</li>
<li>要求对其个人信息采取保护措施。</li>
</ul>
<p>如果您位于欧盟，您还有权以常用格式获取您的个人信息以便转交其他机构，并有权向您居住地或工作地的数据保护机构投诉。其他国家的用户享有其所在国个人信息相关法律规定的权利。</p>
<p>在法律允许的情况下，部分权利可能受到限制，例如 CERINS 依法须保存档案时。</p>

<h2>12. 如何行使权利</h2>
<p>请使用您与 CERINS 联系时所用的电子邮箱，向 <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> 发送邮件，写明您的请求。在办理前，我们可能会请您提供补充信息以核实身份。</p>
<p>CERINS 在法律规定的期限内回复并办理请求。对于在越南收集的个人信息，CERINS 在 02 个工作日内回复，然后在各类请求的规定期限内办理，例如查阅或更正请求为 10 天，撤回同意或限制处理请求为 15 天，删除请求为 20 天。</p>

<h2>13. 撤回同意</h2>
<p>您可以随时向 <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> 发送邮件撤回同意。关于广告 Cookie，更改选择的方法请见第 6 节。撤回同意不影响撤回前已进行的处理。</p>

<h2>14. 儿童</h2>
<p>本网站面向企业及从事认证、检验工作的人员，不面向儿童。我们不会有意收集儿童的个人信息。如果父母或监护人发现儿童通过本网站提交了个人信息，请与我们联系，以便我们予以删除。</p>

<h2>15. 外部平台</h2>
<p>本网站含有指向 Zalo、WhatsApp、微信、Facebook、LinkedIn、证书查询门户及其他网站的链接。当您点击这些链接，或通过电子邮件、Zalo 或 WhatsApp 发送求职材料时，您分享的信息还将依照该平台的政策进行处理。CERINS 无法控制这些平台处理信息的方式。</p>

<h2>16. 政策变更</h2>
<p>当网站或法律发生变化时，我们可能会更新本政策。更新日期标注于页面顶部。如果变更对您的权利有重大影响，我们将在网站上发布通知。</p>

<h2>17. 联系方式</h2>
<p>个人信息相关问题：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>。其他问题：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>。</p>'), '隐私政策', 'CERINS 通过网站收集哪些个人信息、用于何种目的、与谁共享、保存多久，以及您享有的权利。' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'zh');
UPDATE page_translations SET title = '隐私政策', content = JSON_QUOTE('<p class="lead">本政策说明 CERINS 通过网站收集哪些个人信息、用于何种目的、与谁共享、保存多长时间，以及您对自己的个人信息享有哪些权利。</p>
<p><strong>最后更新：</strong>2026年12月19日</p>

<h2>1. 适用范围</h2>
<p>本政策适用于 CERINS 网站的所有语言版本：越南语、英语、韩语、俄语、哈萨克语、中文和日语。本政策不适用于本网站所链接的其他方的网站、应用程序或平台。</p>
<p>本网站由 CERINS 集团各公司共同使用。在本政策中，“CERINS”“我们”是指 CERINS 集团旗下的公司，在首尔（总部）、莫斯科、阿拉木图、塔什干、上海、古吉拉特和胡志明市设有办事处。CERINS 提供认证、检验、测试支持和技术文件编制服务。</p>

<h2>2. 个人信息责任主体</h2>
<p>本网站由总部位于韩国首尔的 CERINS Co., Ltd. 运营，并对通过本网站收集的个人信息承担总体责任。负责您所咨询的国家或服务的 CERINS 办事处也会一同接收和处理您的请求。</p>
<ul>
<li>所有个人信息相关事宜：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>一般咨询：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. 我们收集的个人信息</h2>
<p>本网站仅收集您自行在表单中填写的信息，以及网站运行所需的部分技术数据。本网站不收集身份证号码、健康信息、生物识别信息或银行卡信息。</p>
<table class="tbl">
<tr><th>场景</th><th>信息</th><th>是否必填</th></tr>
<tr><td>提交“联系我们”或“申请报价”表单</td><td>姓名、电子邮箱、电话号码、留言内容；选填：公司名称、关注的服务、市场、主题、咨询类别、附件（最多 5 个文件，每个不超过 10 MB：PDF、Word、Excel、图片）</td><td>姓名、电子邮箱、电话号码、内容为必填项；缺少则无法提交</td></tr>
<tr><td>注册账户</td><td>用户名、密码、电子邮箱（通过发送至邮箱的 6 位验证码验证，有效期 5 分钟）、公司名称、公司电话、公司地址、职务、国家、账户类型（个人或企业）、是否接收邮件的选择</td><td>除是否接收邮件的选择外，均为必填</td></tr>
<tr><td>登录后提交服务申请</td><td>公司名称、联系人、电话、电子邮箱、产品名称、HS 编码、用途、描述；使用说明书、图纸、现有证书等文件；检验服务另需：日期时间、地点、现场联系人姓名及电话、备注</td><td>视服务类型而定，带 * 的栏目为必填</td></tr>
<tr><td>登录后提交满意度评价</td><td>姓名、公司、电子邮箱、评分、意见</td><td>以表单为准</td></tr>
<tr><td>访问网站</td><td>IP 地址，仅临时在服务器内存中用于阻止批量提交表单；第 6 节所述的 Cookie 和浏览器本地存储数据；服务器技术日志，仅用于网站运行和安全保障</td><td>自动收集</td></tr>
</table>
<p>未经他人许可，请勿发送他人的个人信息；也请勿在留言或附件中发送不必要的敏感信息。</p>

<h2>4. 个人信息的使用目的</h2>
<ul>
<li>回答您的问题，发送报价及您所申请服务的相关信息。</li>
<li>创建和管理账户，使您能够登录、提交和跟踪服务申请。</li>
<li>办理服务申请，通过电子邮件发送申请状态通知。</li>
<li>记录评价意见，以改进服务质量。</li>
<li>向注册时选择接收邮件的用户发送资讯邮件。</li>
<li>衡量 Google 广告效果，仅在您于 Cookie 提示中点击“同意”时进行。</li>
<li>保护网站，防止自动提交表单和滥用行为。</li>
<li>履行法律法规规定的义务。</li>
</ul>
<p>我们不出售个人信息，也不将个人信息用于对您产生法律影响的自动化决策。</p>

<h2>5. 处理个人信息的依据</h2>
<ul>
<li><strong>您的同意：</strong>当您提交表单、注册账户、选择接收邮件或接受广告 Cookie 时。</li>
<li><strong>履行与您的约定：</strong>处理服务申请、报价和合同时。</li>
<li><strong>法定义务：</strong>法律要求保存或提供个人信息时。</li>
<li><strong>CERINS 的合法利益：</strong>在必要的最小范围内保障网站安全、防止滥用。</li>
</ul>

<h2>6. Cookie 和浏览器本地存储数据</h2>
<table class="tbl">
<tr><th>名称</th><th>类型</th><th>目的</th><th>保存期限</th></tr>
<tr><td>cerins_uid</td><td>必要 Cookie</td><td>保持登录状态；仅在您登录时创建</td><td>7 天或至退出登录</td></tr>
<tr><td>cerins-cookie</td><td>浏览器本地存储</td><td>记住您对 Cookie 选择了“同意”还是“拒绝”</td><td>至您清除浏览器数据</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>浏览器本地存储</td><td>1 天内不再显示新闻提示；记住新闻列表的浏览方式</td><td>至您清除浏览器数据</td></tr>
<tr><td>Google Ads 标签</td><td>Google 广告 Cookie</td><td>衡量广告效果；仅在您点击“同意”后加载</td><td>依照 Google 的政策</td></tr>
</table>
<p>如果您点击“拒绝”，Google Ads 标签将不会加载。您可以随时通过页脚的“Cookie 设置”按钮更改选择。</p>
<p>网络页面显示 Google Maps 地图；地图加载时，Google 会获取您的 IP 地址和浏览器信息。上海办事处的地图使用百度地图，仅在您点击查看时加载。</p>

<h2>7. 个人信息的接收方</h2>
<ul>
<li><strong>经授权的 CERINS 员工：</strong>负责您请求的办事处，以及在需要协作时其他国家的 CERINS 办事处，包括韩国总部。</li>
<li><strong>CERINS 的服务提供商：</strong>服务器服务，以及用于将表单内容发送至 CERINS 邮箱的电子邮件服务。</li>
<li><strong>Google：</strong>仅限您同意时的广告 Cookie 数据，以及加载 Google Maps 地图时的技术数据。</li>
<li><strong>认证机构、测试实验室或其他合作方：</strong>在通过网站提交请求的阶段，CERINS 不会将您的个人信息提供给外部各方。如果在审查请求并与您沟通后，服务的实施需要这些机构参与，CERINS 将在届时告知您。</li>
<li><strong>有权的国家机关：</strong>在法律要求时。</li>
</ul>

<h2>8. 个人信息的跨境传输</h2>
<p>本网站由 CERINS 在多个国家的办事处共同使用。您提交的信息存储在由 CERINS 运营、位于韩国的服务器上，并可能为处理您的请求而由设有 CERINS 办事处的国家的 CERINS 员工访问。因此，您的个人信息可能会被传输到您居住国以外。</p>
<p>向境外传输个人信息时，CERINS 将履行信息收集地法律要求的程序，例如依照越南法律编制个人信息跨境传输影响评估材料。</p>

<h2>9. 保存期限</h2>
<p>除法律要求更长的保存期限外，我们仅在实现所述目的所需的期限内保存个人信息。</p>
<ul>
<li>联系请求、报价请求及附件：在处理请求及相关沟通所需的期限内保存；在您要求或不再需要时删除。</li>
<li>账户：保存至您要求删除账户或账户不再需要时。</li>
<li>服务申请材料：按照合同及相关法律规定的档案保存期限保存。</li>
<li>邮箱验证码：5 分钟后失效。</li>
<li>用于防止批量提交的 IP 地址：仅在服务器内存中保留约 10 分钟，不写入数据库。</li>
</ul>

<h2>10. 个人信息保护措施</h2>
<ul>
<li>密码以单向加密形式存储，CERINS 无法查看您的密码。</li>
<li>附件存储在单独的存储区域，不在网站上公开；仅在登录后才能下载。</li>
<li>只有拥有授权账户的员工才能查看请求和材料。</li>
<li>网站限制表单提交次数，以防止自动提交。</li>
</ul>
<p>没有任何系统是绝对安全的。如果发生影响个人信息的事件，CERINS 将依照法律规定通知有关主管机关和受影响的个人。</p>

<h2>11. 您的权利</h2>
<p>根据适用法律，您享有以下权利：</p>
<ul>
<li>知悉其个人信息的处理情况。</li>
<li>同意或不同意，以及撤回同意。</li>
<li>查阅、更正或要求更正个人信息。</li>
<li>要求提供、删除个人信息或限制处理；反对处理个人信息。</li>
<li>依法投诉、举报、提起诉讼并要求赔偿损失。</li>
<li>要求对其个人信息采取保护措施。</li>
</ul>
<p>如果您位于欧盟，您还有权以常用格式获取您的个人信息以便转交其他机构，并有权向您居住地或工作地的数据保护机构投诉。其他国家的用户享有其所在国个人信息相关法律规定的权利。</p>
<p>在法律允许的情况下，部分权利可能受到限制，例如 CERINS 依法须保存档案时。</p>

<h2>12. 如何行使权利</h2>
<p>请使用您与 CERINS 联系时所用的电子邮箱，向 <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> 发送邮件，写明您的请求。在办理前，我们可能会请您提供补充信息以核实身份。</p>
<p>CERINS 在法律规定的期限内回复并办理请求。对于在越南收集的个人信息，CERINS 在 02 个工作日内回复，然后在各类请求的规定期限内办理，例如查阅或更正请求为 10 天，撤回同意或限制处理请求为 15 天，删除请求为 20 天。</p>

<h2>13. 撤回同意</h2>
<p>您可以随时向 <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a> 发送邮件撤回同意。关于广告 Cookie，更改选择的方法请见第 6 节。撤回同意不影响撤回前已进行的处理。</p>

<h2>14. 儿童</h2>
<p>本网站面向企业及从事认证、检验工作的人员，不面向儿童。我们不会有意收集儿童的个人信息。如果父母或监护人发现儿童通过本网站提交了个人信息，请与我们联系，以便我们予以删除。</p>

<h2>15. 外部平台</h2>
<p>本网站含有指向 Zalo、WhatsApp、微信、Facebook、LinkedIn、证书查询门户及其他网站的链接。当您点击这些链接，或通过电子邮件、Zalo 或 WhatsApp 发送求职材料时，您分享的信息还将依照该平台的政策进行处理。CERINS 无法控制这些平台处理信息的方式。</p>

<h2>16. 政策变更</h2>
<p>当网站或法律发生变化时，我们可能会更新本政策。更新日期标注于页面顶部。如果变更对您的权利有重大影响，我们将在网站上发布通知。</p>

<h2>17. 联系方式</h2>
<p>个人信息相关问题：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>。其他问题：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>。</p>'), meta_title = '隐私政策', meta_description = 'CERINS 通过网站收集哪些个人信息、用于何种目的、与谁共享、保存多久，以及您享有的权利。'
  WHERE page_id = @pid AND locale = 'zh';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'ja', 'プライバシーポリシー', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">本ポリシーは、CERINSがウェブサイトを通じてどのような個人情報を取得し、何の目的で利用し、誰と共有し、どのくらいの期間保存するか、また、ご自身の個人情報についてお客様がどのような権利を有するかを説明するものです。</p>
<p><strong>最終更新日：</strong>2026年12月19日</p>

<h2>1. 適用範囲</h2>
<p>本ポリシーは、ベトナム語、英語、韓国語、ロシア語、カザフ語、中国語、日本語のすべての言語のCERINSウェブサイトに適用されます。本ウェブサイトからリンクしている他者のウェブサイト、アプリケーションまたはプラットフォームには適用されません。</p>
<p>本ウェブサイトはCERINSグループ各社が共同で使用しています。本ポリシーにおいて「CERINS」「当社」とは、ソウル（本社）、モスクワ、アルマトイ、タシケント、上海、グジャラート、ホーチミン市に事務所を置くCERINSグループの各社をいいます。CERINSは、認証、検査、試験支援および技術文書作成のサービスを提供しています。</p>

<h2>2. 個人情報の責任者</h2>
<p>本ウェブサイトは、大韓民国ソウルに本社を置くCERINS Co., Ltd.が運営し、本ウェブサイトを通じて取得した個人情報について全般的な責任を負います。お客様がお問い合わせになった国またはサービスを担当するCERINSの事務所も、お客様のご依頼を受け付け、対応します。</p>
<ul>
<li>個人情報に関するすべてのお問い合わせ：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>一般的なお問い合わせ：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. 取得する個人情報</h2>
<p>本ウェブサイトは、お客様がフォームにご自身で入力された情報と、ウェブサイトの動作に必要な一部の技術情報のみを取得します。本ウェブサイトは、身分証明書番号、健康情報、生体情報、銀行カード情報を取得しません。</p>
<table class="tbl">
<tr><th>取得の場面</th><th>情報</th><th>必須項目</th></tr>
<tr><td>「お問い合わせ」または「見積依頼」フォームの送信時</td><td>氏名、メールアドレス、電話番号、メッセージ内容；任意：会社名、関心のあるサービス、市場、件名、お問い合わせ区分、添付ファイル（最大5ファイル、各10 MBまで：PDF、Word、Excel、画像）</td><td>氏名、メールアドレス、電話番号、内容は必須で、未入力の場合は送信できません</td></tr>
<tr><td>アカウント登録時</td><td>ログインID、パスワード、メールアドレス（メールで送信される6桁のコードで確認、有効期間5分）、会社名、会社電話番号、会社住所、役職、国、アカウント種別（個人または法人）、メール受信の有無の選択</td><td>メール受信の有無の選択を除くすべて</td></tr>
<tr><td>ログイン後のサービス依頼の送信時</td><td>会社名、担当者、電話番号、メールアドレス、製品名、HSコード、用途、説明；取扱説明書、図面、既存の認証書などの文書ファイル；検査サービスの場合：日時、場所、現場担当者の氏名と電話番号、備考</td><td>サービスの種類により異なり、*印の項目は必須</td></tr>
<tr><td>ログイン後の満足度評価の送信時</td><td>氏名、会社、メールアドレス、評価点、コメント</td><td>フォームによる</td></tr>
<tr><td>ウェブサイトの閲覧時</td><td>IPアドレス（フォームの大量送信を防ぐためにサーバーのメモリ上で一時的に使用）；第6項に記載のCookieおよびブラウザに保存されるデータ；ウェブサイトの運用と安全確保のためにのみ使用するサーバーの技術ログ</td><td>自動</td></tr>
</table>
<p>他の方の個人情報は、ご本人の許可なく送信しないでください。また、メッセージや添付ファイルに不要な機微な情報を含めないでください。</p>

<h2>4. 個人情報の利用目的</h2>
<ul>
<li>ご質問への回答、お見積りおよびご依頼のサービスに関する情報の送付。</li>
<li>アカウントの作成と管理、ログイン、サービス依頼の送信と進捗確認の機能の提供。</li>
<li>サービス依頼の実施、依頼状況をお知らせするメールの送信。</li>
<li>サービス品質向上のための評価コメントの記録。</li>
<li>登録時にメール受信に同意された方への情報メールの送信。</li>
<li>Google広告の効果測定（Cookieのお知らせで「同意する」をクリックされた場合に限る）。</li>
<li>ウェブサイトの保護、フォームの自動送信および不正利用の防止。</li>
<li>法令上の義務の履行。</li>
</ul>
<p>当社は個人情報を販売せず、お客様に法的な影響を及ぼす自動化された意思決定に個人情報を利用しません。</p>

<h2>5. 個人情報の取扱いの根拠</h2>
<ul>
<li><strong>お客様の同意：</strong>フォームの送信、アカウント登録、メール受信の選択、または広告Cookieの許可を行われたとき。</li>
<li><strong>お客様との合意の履行：</strong>サービス依頼、見積りおよび契約を処理するとき。</li>
<li><strong>法的義務：</strong>法令により個人情報の保存または提供が求められるとき。</li>
<li><strong>CERINSの正当な利益：</strong>必要最小限の範囲でのウェブサイトの安全確保と不正利用の防止。</li>
</ul>

<h2>6. Cookieおよびブラウザに保存されるデータ</h2>
<table class="tbl">
<tr><th>名称</th><th>種類</th><th>目的</th><th>保存期間</th></tr>
<tr><td>cerins_uid</td><td>必須Cookie</td><td>ログイン状態の維持；ログイン時にのみ作成</td><td>7日間またはログアウトまで</td></tr>
<tr><td>cerins-cookie</td><td>ブラウザのストレージ</td><td>Cookieについて「同意する」と「拒否する」のどちらを選択したかを記憶</td><td>ブラウザのデータを削除するまで</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>ブラウザのストレージ</td><td>ニュースのお知らせを1日間再表示しない；ニュース一覧の表示方法を記憶</td><td>ブラウザのデータを削除するまで</td></tr>
<tr><td>Google広告タグ</td><td>Googleの広告Cookie</td><td>広告効果の測定；「同意する」をクリックした後にのみ読み込み</td><td>Googleのポリシーによる</td></tr>
</table>
<p>「拒否する」をクリックした場合、Google広告タグは読み込まれません。ページ下部の「Cookie設定」ボタンから、いつでも選択を変更できます。</p>
<p>ネットワークのページにはGoogleマップの地図が表示され、地図が読み込まれると、Googleはお客様のIPアドレスとブラウザ情報を受け取ります。上海事務所の地図はBaidu Mapsを使用し、表示をクリックしたときにのみ読み込まれます。</p>

<h2>7. 個人情報の提供先</h2>
<ul>
<li><strong>権限のあるCERINSの従業員：</strong>お客様のご依頼を担当する事務所、および連携が必要な場合は韓国本社を含む他国のCERINS事務所。</li>
<li><strong>CERINSのサービス提供事業者：</strong>サーバーサービス、およびフォームの内容をCERINSのメールボックスに届けるためのメールサービス。</li>
<li><strong>Google：</strong>お客様が同意された場合の広告Cookieデータ、およびGoogleマップの地図を読み込む際の技術情報に限ります。</li>
<li><strong>認証機関、試験所またはその他の協力先：</strong>ウェブサイトからご依頼を送信する段階では、CERINSはお客様の個人情報を外部に提供しません。ご依頼を確認し、お客様と協議した後、サービスの実施にこれらの機関が必要となる場合は、CERINSがその時点でお客様にお知らせします。</li>
<li><strong>権限のある国の機関：</strong>法令により求められる場合。</li>
</ul>

<h2>8. 個人情報の外国への移転</h2>
<p>本ウェブサイトは、複数の国のCERINS事務所が共同で使用しています。お客様が送信された情報は、大韓民国に設置されCERINSが運用するサーバーに保存され、ご依頼に対応するため、CERINSの事務所がある国のCERINS従業員がアクセスすることがあります。そのため、お客様の個人情報がお住まいの国の外に移転されることがあります。</p>
<p>個人情報を外国に移転する際、CERINSは個人情報を取得した地の法令が求める手続を行います。例えば、ベトナムの法令に基づく個人情報の越境移転に関する影響評価書類の作成です。</p>

<h2>9. 保存期間</h2>
<p>法令でより長い保存が求められる場合を除き、当社は記載の目的に必要な期間に限り個人情報を保存します。</p>
<ul>
<li>お問い合わせ、見積依頼および添付ファイル：ご依頼と関連するやり取りの対応に必要な期間；お客様からの請求があったとき、または不要となったときに削除。</li>
<li>アカウント：お客様がアカウントの削除を請求されるまで、またはアカウントが不要となるまで。</li>
<li>サービス依頼の記録：契約および関連法令に基づく記録の保存期間。</li>
<li>メール確認コード：5分後に失効。</li>
<li>大量送信防止に使用するIPアドレス：サーバーのメモリ上に約10分間のみ保持し、データベースには記録しません。</li>
</ul>

<h2>10. 個人情報の保護</h2>
<ul>
<li>パスワードは一方向の暗号化により保存され、CERINSはお客様のパスワードを見ることができません。</li>
<li>添付ファイルはウェブサイト上で公開されない専用の保存領域に保管され、ログインした場合にのみダウンロードできます。</li>
<li>権限を付与されたアカウントを持つ従業員のみが、依頼や記録を閲覧できます。</li>
<li>本ウェブサイトは、自動送信を防ぐためにフォームの送信回数を制限しています。</li>
</ul>
<p>完全に安全なシステムは存在しません。個人情報に影響する事故が発生した場合、CERINSは法令に従い、所管機関および影響を受けた方に通知します。</p>

<h2>11. お客様の権利</h2>
<p>適用される法令に基づき、お客様は次の権利を有します。</p>
<ul>
<li>ご自身の個人情報の取扱いについて知る権利。</li>
<li>同意するか否か、および同意を撤回する権利。</li>
<li>個人情報を閲覧、訂正し、または訂正を請求する権利。</li>
<li>個人情報の提供、削除、取扱いの制限を請求する権利；個人情報の取扱いに異議を述べる権利。</li>
<li>法令に従い、苦情申立て、告発、訴えの提起および損害賠償の請求を行う権利。</li>
<li>ご自身の個人情報を保護する措置の適用を求める権利。</li>
</ul>
<p>欧州連合にいらっしゃる場合は、ご自身の個人情報を他の組織に移すために一般的に利用される形式で受け取る権利、およびお住まいまたは勤務地のデータ保護監督機関に苦情を申し立てる権利も有します。その他の国の利用者は、その国の個人情報に関する法令に基づく権利を有します。</p>
<p>例えばCERINSが法的義務により記録を保存しなければならない場合など、法令が認める範囲で一部の権利が制限されることがあります。</p>

<h2>12. 権利の行使方法</h2>
<p>CERINSとのやり取りに使用したメールアドレスから、<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>宛てにご請求内容を明記してメールをお送りください。対応の前に、本人確認のため追加情報のご提供をお願いすることがあります。</p>
<p>CERINSは、法令で定められた期限内にご請求に回答し、対応します。ベトナムで取得した個人情報については、CERINSは02営業日以内に回答し、その後ご請求の種類ごとの期限内に対応します。例えば、閲覧または訂正の請求は10日、同意の撤回または取扱いの制限の請求は15日、削除の請求は20日です。</p>

<h2>13. 同意の撤回</h2>
<p><a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>宛てにメールをお送りいただくことで、いつでも同意を撤回できます。広告Cookieについては、選択の変更方法は第6項をご覧ください。同意の撤回は、撤回前に行われた取扱いに影響しません。</p>

<h2>14. 子ども</h2>
<p>本ウェブサイトは、企業および認証・検査分野に従事する方を対象としており、子どもを対象としていません。当社は子どもの個人情報を意図的に取得しません。保護者または後見人の方が、子どもが本ウェブサイトを通じて個人情報を送信したことを知った場合は、削除いたしますので当社までご連絡ください。</p>

<h2>15. 外部プラットフォーム</h2>
<p>本ウェブサイトには、Zalo、WhatsApp、WeChat、Facebook、LinkedIn、認証書照会ポータルおよびその他のウェブサイトへのリンクがあります。これらのリンクをクリックした場合、またはメール、Zalo、WhatsAppで応募書類を送信した場合、お客様が共有した情報は当該プラットフォームのポリシーにも従って取り扱われます。CERINSは、これらのプラットフォームによる情報の取扱いを管理していません。</p>

<h2>16. ポリシーの変更</h2>
<p>当社は、ウェブサイトまたは法令が変更された場合、本ポリシーを更新することがあります。更新日はページの冒頭に記載します。変更がお客様の権利に重大な影響を及ぼす場合は、ウェブサイト上でお知らせします。</p>

<h2>17. お問い合わせ</h2>
<p>個人情報に関するご質問：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>。その他のご質問：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>。</p>'), 'プライバシーポリシー', 'CERINSがウェブサイトで取得する個人情報、利用目的、提供先、保存期間およびお客様の権利について説明します。' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'ja');
UPDATE page_translations SET title = 'プライバシーポリシー', content = JSON_QUOTE('<p class="lead">本ポリシーは、CERINSがウェブサイトを通じてどのような個人情報を取得し、何の目的で利用し、誰と共有し、どのくらいの期間保存するか、また、ご自身の個人情報についてお客様がどのような権利を有するかを説明するものです。</p>
<p><strong>最終更新日：</strong>2026年12月19日</p>

<h2>1. 適用範囲</h2>
<p>本ポリシーは、ベトナム語、英語、韓国語、ロシア語、カザフ語、中国語、日本語のすべての言語のCERINSウェブサイトに適用されます。本ウェブサイトからリンクしている他者のウェブサイト、アプリケーションまたはプラットフォームには適用されません。</p>
<p>本ウェブサイトはCERINSグループ各社が共同で使用しています。本ポリシーにおいて「CERINS」「当社」とは、ソウル（本社）、モスクワ、アルマトイ、タシケント、上海、グジャラート、ホーチミン市に事務所を置くCERINSグループの各社をいいます。CERINSは、認証、検査、試験支援および技術文書作成のサービスを提供しています。</p>

<h2>2. 個人情報の責任者</h2>
<p>本ウェブサイトは、大韓民国ソウルに本社を置くCERINS Co., Ltd.が運営し、本ウェブサイトを通じて取得した個人情報について全般的な責任を負います。お客様がお問い合わせになった国またはサービスを担当するCERINSの事務所も、お客様のご依頼を受け付け、対応します。</p>
<ul>
<li>個人情報に関するすべてのお問い合わせ：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a></li>
<li>一般的なお問い合わせ：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a></li>
</ul>

<h2>3. 取得する個人情報</h2>
<p>本ウェブサイトは、お客様がフォームにご自身で入力された情報と、ウェブサイトの動作に必要な一部の技術情報のみを取得します。本ウェブサイトは、身分証明書番号、健康情報、生体情報、銀行カード情報を取得しません。</p>
<table class="tbl">
<tr><th>取得の場面</th><th>情報</th><th>必須項目</th></tr>
<tr><td>「お問い合わせ」または「見積依頼」フォームの送信時</td><td>氏名、メールアドレス、電話番号、メッセージ内容；任意：会社名、関心のあるサービス、市場、件名、お問い合わせ区分、添付ファイル（最大5ファイル、各10 MBまで：PDF、Word、Excel、画像）</td><td>氏名、メールアドレス、電話番号、内容は必須で、未入力の場合は送信できません</td></tr>
<tr><td>アカウント登録時</td><td>ログインID、パスワード、メールアドレス（メールで送信される6桁のコードで確認、有効期間5分）、会社名、会社電話番号、会社住所、役職、国、アカウント種別（個人または法人）、メール受信の有無の選択</td><td>メール受信の有無の選択を除くすべて</td></tr>
<tr><td>ログイン後のサービス依頼の送信時</td><td>会社名、担当者、電話番号、メールアドレス、製品名、HSコード、用途、説明；取扱説明書、図面、既存の認証書などの文書ファイル；検査サービスの場合：日時、場所、現場担当者の氏名と電話番号、備考</td><td>サービスの種類により異なり、*印の項目は必須</td></tr>
<tr><td>ログイン後の満足度評価の送信時</td><td>氏名、会社、メールアドレス、評価点、コメント</td><td>フォームによる</td></tr>
<tr><td>ウェブサイトの閲覧時</td><td>IPアドレス（フォームの大量送信を防ぐためにサーバーのメモリ上で一時的に使用）；第6項に記載のCookieおよびブラウザに保存されるデータ；ウェブサイトの運用と安全確保のためにのみ使用するサーバーの技術ログ</td><td>自動</td></tr>
</table>
<p>他の方の個人情報は、ご本人の許可なく送信しないでください。また、メッセージや添付ファイルに不要な機微な情報を含めないでください。</p>

<h2>4. 個人情報の利用目的</h2>
<ul>
<li>ご質問への回答、お見積りおよびご依頼のサービスに関する情報の送付。</li>
<li>アカウントの作成と管理、ログイン、サービス依頼の送信と進捗確認の機能の提供。</li>
<li>サービス依頼の実施、依頼状況をお知らせするメールの送信。</li>
<li>サービス品質向上のための評価コメントの記録。</li>
<li>登録時にメール受信に同意された方への情報メールの送信。</li>
<li>Google広告の効果測定（Cookieのお知らせで「同意する」をクリックされた場合に限る）。</li>
<li>ウェブサイトの保護、フォームの自動送信および不正利用の防止。</li>
<li>法令上の義務の履行。</li>
</ul>
<p>当社は個人情報を販売せず、お客様に法的な影響を及ぼす自動化された意思決定に個人情報を利用しません。</p>

<h2>5. 個人情報の取扱いの根拠</h2>
<ul>
<li><strong>お客様の同意：</strong>フォームの送信、アカウント登録、メール受信の選択、または広告Cookieの許可を行われたとき。</li>
<li><strong>お客様との合意の履行：</strong>サービス依頼、見積りおよび契約を処理するとき。</li>
<li><strong>法的義務：</strong>法令により個人情報の保存または提供が求められるとき。</li>
<li><strong>CERINSの正当な利益：</strong>必要最小限の範囲でのウェブサイトの安全確保と不正利用の防止。</li>
</ul>

<h2>6. Cookieおよびブラウザに保存されるデータ</h2>
<table class="tbl">
<tr><th>名称</th><th>種類</th><th>目的</th><th>保存期間</th></tr>
<tr><td>cerins_uid</td><td>必須Cookie</td><td>ログイン状態の維持；ログイン時にのみ作成</td><td>7日間またはログアウトまで</td></tr>
<tr><td>cerins-cookie</td><td>ブラウザのストレージ</td><td>Cookieについて「同意する」と「拒否する」のどちらを選択したかを記憶</td><td>ブラウザのデータを削除するまで</td></tr>
<tr><td>cerins-popup, cerins-news-view</td><td>ブラウザのストレージ</td><td>ニュースのお知らせを1日間再表示しない；ニュース一覧の表示方法を記憶</td><td>ブラウザのデータを削除するまで</td></tr>
<tr><td>Google広告タグ</td><td>Googleの広告Cookie</td><td>広告効果の測定；「同意する」をクリックした後にのみ読み込み</td><td>Googleのポリシーによる</td></tr>
</table>
<p>「拒否する」をクリックした場合、Google広告タグは読み込まれません。ページ下部の「Cookie設定」ボタンから、いつでも選択を変更できます。</p>
<p>ネットワークのページにはGoogleマップの地図が表示され、地図が読み込まれると、Googleはお客様のIPアドレスとブラウザ情報を受け取ります。上海事務所の地図はBaidu Mapsを使用し、表示をクリックしたときにのみ読み込まれます。</p>

<h2>7. 個人情報の提供先</h2>
<ul>
<li><strong>権限のあるCERINSの従業員：</strong>お客様のご依頼を担当する事務所、および連携が必要な場合は韓国本社を含む他国のCERINS事務所。</li>
<li><strong>CERINSのサービス提供事業者：</strong>サーバーサービス、およびフォームの内容をCERINSのメールボックスに届けるためのメールサービス。</li>
<li><strong>Google：</strong>お客様が同意された場合の広告Cookieデータ、およびGoogleマップの地図を読み込む際の技術情報に限ります。</li>
<li><strong>認証機関、試験所またはその他の協力先：</strong>ウェブサイトからご依頼を送信する段階では、CERINSはお客様の個人情報を外部に提供しません。ご依頼を確認し、お客様と協議した後、サービスの実施にこれらの機関が必要となる場合は、CERINSがその時点でお客様にお知らせします。</li>
<li><strong>権限のある国の機関：</strong>法令により求められる場合。</li>
</ul>

<h2>8. 個人情報の外国への移転</h2>
<p>本ウェブサイトは、複数の国のCERINS事務所が共同で使用しています。お客様が送信された情報は、大韓民国に設置されCERINSが運用するサーバーに保存され、ご依頼に対応するため、CERINSの事務所がある国のCERINS従業員がアクセスすることがあります。そのため、お客様の個人情報がお住まいの国の外に移転されることがあります。</p>
<p>個人情報を外国に移転する際、CERINSは個人情報を取得した地の法令が求める手続を行います。例えば、ベトナムの法令に基づく個人情報の越境移転に関する影響評価書類の作成です。</p>

<h2>9. 保存期間</h2>
<p>法令でより長い保存が求められる場合を除き、当社は記載の目的に必要な期間に限り個人情報を保存します。</p>
<ul>
<li>お問い合わせ、見積依頼および添付ファイル：ご依頼と関連するやり取りの対応に必要な期間；お客様からの請求があったとき、または不要となったときに削除。</li>
<li>アカウント：お客様がアカウントの削除を請求されるまで、またはアカウントが不要となるまで。</li>
<li>サービス依頼の記録：契約および関連法令に基づく記録の保存期間。</li>
<li>メール確認コード：5分後に失効。</li>
<li>大量送信防止に使用するIPアドレス：サーバーのメモリ上に約10分間のみ保持し、データベースには記録しません。</li>
</ul>

<h2>10. 個人情報の保護</h2>
<ul>
<li>パスワードは一方向の暗号化により保存され、CERINSはお客様のパスワードを見ることができません。</li>
<li>添付ファイルはウェブサイト上で公開されない専用の保存領域に保管され、ログインした場合にのみダウンロードできます。</li>
<li>権限を付与されたアカウントを持つ従業員のみが、依頼や記録を閲覧できます。</li>
<li>本ウェブサイトは、自動送信を防ぐためにフォームの送信回数を制限しています。</li>
</ul>
<p>完全に安全なシステムは存在しません。個人情報に影響する事故が発生した場合、CERINSは法令に従い、所管機関および影響を受けた方に通知します。</p>

<h2>11. お客様の権利</h2>
<p>適用される法令に基づき、お客様は次の権利を有します。</p>
<ul>
<li>ご自身の個人情報の取扱いについて知る権利。</li>
<li>同意するか否か、および同意を撤回する権利。</li>
<li>個人情報を閲覧、訂正し、または訂正を請求する権利。</li>
<li>個人情報の提供、削除、取扱いの制限を請求する権利；個人情報の取扱いに異議を述べる権利。</li>
<li>法令に従い、苦情申立て、告発、訴えの提起および損害賠償の請求を行う権利。</li>
<li>ご自身の個人情報を保護する措置の適用を求める権利。</li>
</ul>
<p>欧州連合にいらっしゃる場合は、ご自身の個人情報を他の組織に移すために一般的に利用される形式で受け取る権利、およびお住まいまたは勤務地のデータ保護監督機関に苦情を申し立てる権利も有します。その他の国の利用者は、その国の個人情報に関する法令に基づく権利を有します。</p>
<p>例えばCERINSが法的義務により記録を保存しなければならない場合など、法令が認める範囲で一部の権利が制限されることがあります。</p>

<h2>12. 権利の行使方法</h2>
<p>CERINSとのやり取りに使用したメールアドレスから、<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>宛てにご請求内容を明記してメールをお送りください。対応の前に、本人確認のため追加情報のご提供をお願いすることがあります。</p>
<p>CERINSは、法令で定められた期限内にご請求に回答し、対応します。ベトナムで取得した個人情報については、CERINSは02営業日以内に回答し、その後ご請求の種類ごとの期限内に対応します。例えば、閲覧または訂正の請求は10日、同意の撤回または取扱いの制限の請求は15日、削除の請求は20日です。</p>

<h2>13. 同意の撤回</h2>
<p><a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>宛てにメールをお送りいただくことで、いつでも同意を撤回できます。広告Cookieについては、選択の変更方法は第6項をご覧ください。同意の撤回は、撤回前に行われた取扱いに影響しません。</p>

<h2>14. 子ども</h2>
<p>本ウェブサイトは、企業および認証・検査分野に従事する方を対象としており、子どもを対象としていません。当社は子どもの個人情報を意図的に取得しません。保護者または後見人の方が、子どもが本ウェブサイトを通じて個人情報を送信したことを知った場合は、削除いたしますので当社までご連絡ください。</p>

<h2>15. 外部プラットフォーム</h2>
<p>本ウェブサイトには、Zalo、WhatsApp、WeChat、Facebook、LinkedIn、認証書照会ポータルおよびその他のウェブサイトへのリンクがあります。これらのリンクをクリックした場合、またはメール、Zalo、WhatsAppで応募書類を送信した場合、お客様が共有した情報は当該プラットフォームのポリシーにも従って取り扱われます。CERINSは、これらのプラットフォームによる情報の取扱いを管理していません。</p>

<h2>16. ポリシーの変更</h2>
<p>当社は、ウェブサイトまたは法令が変更された場合、本ポリシーを更新することがあります。更新日はページの冒頭に記載します。変更がお客様の権利に重大な影響を及ぼす場合は、ウェブサイト上でお知らせします。</p>

<h2>17. お問い合わせ</h2>
<p>個人情報に関するご質問：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>。その他のご質問：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>。</p>'), meta_title = 'プライバシーポリシー', meta_description = 'CERINSがウェブサイトで取得する個人情報、利用目的、提供先、保存期間およびお客様の権利について説明します。'
  WHERE page_id = @pid AND locale = 'ja';

-- terms-of-use
SET @pid := (SELECT MAX(id) + 1 FROM pages);
INSERT INTO pages (id, slug, template, parent_id, is_published, sort_order)
  SELECT @pid, 'terms-of-use', 'simple', NULL, 1, 91 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'terms-of-use');
SET @pid := (SELECT id FROM pages WHERE slug = 'terms-of-use' AND template = 'simple' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'vi', 'Điều Khoản Sử Dụng', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">Điều khoản này áp dụng khi bạn truy cập và sử dụng website của CERINS. Vui lòng đọc kỹ trước khi sử dụng.</p>
<p><strong>Cập nhật lần cuối:</strong> 19/12/2026</p>

<h2>1. Chấp Nhận Điều Khoản</h2>
<p>Khi truy cập hoặc sử dụng website CERINS, bạn đồng ý với Điều khoản này. Nếu không đồng ý, vui lòng ngừng sử dụng website.</p>
<p>“CERINS”, “chúng tôi” là các công ty thuộc nhóm CERINS, có văn phòng tại Seoul (trụ sở chính), Moscow, Almaty, Tashkent, Thượng Hải, Gujarat và Thành phố Hồ Chí Minh.</p>

<h2>2. Thông Tin Chỉ Để Tham Khảo</h2>
<p>Nội dung trên website, gồm tin tức, bài Kiến Thức, câu hỏi đáp và mô tả dịch vụ, nhằm cung cấp thông tin chung. Các bài viết tóm tắt quy định pháp luật và tiêu chuẩn tại thời điểm đăng, có thể chưa phản ánh thay đổi sau đó.</p>
<ul>
<li>Nội dung không phải là ý kiến pháp lý và không thay thế văn bản pháp luật, tiêu chuẩn chính thức.</li>
<li>Trước khi ra quyết định, vui lòng đối chiếu văn bản gốc do cơ quan có thẩm quyền ban hành hoặc liên hệ CERINS để được hỗ trợ cho trường hợp cụ thể.</li>
<li>Phạm vi, giá và thời gian thực hiện dịch vụ được xác định trong báo giá hoặc hợp đồng riêng, không theo nội dung trên website.</li>
</ul>

<h2>3. Quyền Sở Hữu Trí Tuệ</h2>
<p>Nội dung do CERINS soạn trên website, gồm chữ, hình ảnh, sơ đồ, logo và giao diện, thuộc quyền của CERINS hoặc bên đã cấp phép cho CERINS. Bạn được xem, in hoặc chia sẻ đường dẫn để sử dụng cá nhân hoặc nội bộ, có ghi rõ nguồn. Không được sao chép, chỉnh sửa, đăng lại hoặc dùng cho mục đích thương mại khi chưa có sự đồng ý bằng văn bản của CERINS.</p>
<p>Tiêu chuẩn được nhắc đến trên website thuộc bản quyền của tổ chức tiêu chuẩn đã ban hành. Website chỉ tóm tắt hoặc dẫn chiếu, không cung cấp toàn văn tiêu chuẩn. Tên, nhãn hiệu, dấu chứng nhận và logo của tổ chức khác thuộc về chủ sở hữu của chúng.</p>

<h2>4. Thông Tin Bạn Gửi</h2>
<p>Khi gửi biểu mẫu, yêu cầu dịch vụ hoặc tệp đính kèm, bạn cam kết:</p>
<ul>
<li>Thông tin đầy đủ, chính xác và bạn có quyền cung cấp, kể cả dữ liệu cá nhân của người khác.</li>
<li>Không gửi nội dung trái pháp luật, xúc phạm, lừa đảo, quảng cáo không được yêu cầu, hoặc tệp chứa mã độc.</li>
<li>Không gửi tài liệu vi phạm quyền sở hữu trí tuệ hoặc bí mật kinh doanh của người khác.</li>
</ul>
<p>Dữ liệu cá nhân bạn gửi được xử lý theo <a href="/vi/privacy-policy" rel="noopener noreferrer" target="_blank">Chính Sách Bảo Mật</a>.</p>

<h2>5. Tài Khoản</h2>
<p>Bạn chịu trách nhiệm giữ bí mật tên đăng nhập và mật khẩu, và chịu trách nhiệm về hoạt động thực hiện bằng tài khoản của mình. Nếu nghi ngờ tài khoản bị sử dụng trái phép, vui lòng báo ngay cho CERINS. CERINS có thể tạm khóa hoặc chấm dứt tài khoản vi phạm Điều khoản này.</p>

<h2>6. Hành Vi Không Được Phép</h2>
<ul>
<li>Truy cập trái phép vào hệ thống, tài khoản hoặc dữ liệu không thuộc về bạn.</li>
<li>Làm gián đoạn hoặc gây quá tải website, kể cả bằng công cụ tự động.</li>
<li>Thu thập hàng loạt nội dung hoặc thông tin liên hệ trên website bằng công cụ tự động.</li>
<li>Giả mạo CERINS hoặc sử dụng tên, logo của CERINS gây nhầm lẫn.</li>
</ul>

<h2>7. Liên Kết Đến Website Khác</h2>
<p>Website có liên kết đến website và nền tảng của bên khác, như cơ quan nhà nước, tổ chức tiêu chuẩn, mạng xã hội và ứng dụng nhắn tin. CERINS không kiểm soát và không chịu trách nhiệm về nội dung, tính sẵn sàng hay cách xử lý dữ liệu của các website đó.</p>

<h2>8. Giới Hạn Trách Nhiệm</h2>
<p>CERINS cố gắng giữ thông tin chính xác và cập nhật, nhưng không bảo đảm website luôn đầy đủ, không có lỗi hoặc hoạt động liên tục. Trong phạm vi pháp luật cho phép, CERINS không chịu trách nhiệm về thiệt hại phát sinh từ việc sử dụng hoặc dựa vào thông tin trên website mà không có xác nhận riêng của CERINS. Điều khoản này không loại trừ trách nhiệm mà pháp luật không cho phép loại trừ.</p>

<h2>9. Thay Đổi Website Và Điều Khoản</h2>
<p>CERINS có thể thay đổi, tạm ngừng một phần hoặc toàn bộ website, và cập nhật Điều khoản này. Ngày cập nhật được ghi ở đầu trang. Việc bạn tiếp tục sử dụng website sau khi cập nhật được hiểu là bạn chấp nhận Điều khoản mới.</p>

<h2>10. Dịch Vụ Của CERINS</h2>
<p>Điều khoản này chỉ áp dụng cho việc sử dụng website. Việc cung cấp dịch vụ của CERINS theo báo giá và điều kiện kinh doanh kèm theo, không theo Điều khoản này.</p>

<h2>11. Liên Hệ</h2>
<p>Câu hỏi về Điều khoản này: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. Câu hỏi về dữ liệu cá nhân: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), 'Điều Khoản Sử Dụng', 'Điều khoản khi truy cập và sử dụng website CERINS: thông tin tham khảo, sở hữu trí tuệ, tài khoản, hành vi không được phép, giới hạn trách nhiệm.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'vi');
UPDATE page_translations SET title = 'Điều Khoản Sử Dụng', content = JSON_QUOTE('<p class="lead">Điều khoản này áp dụng khi bạn truy cập và sử dụng website của CERINS. Vui lòng đọc kỹ trước khi sử dụng.</p>
<p><strong>Cập nhật lần cuối:</strong> 19/12/2026</p>

<h2>1. Chấp Nhận Điều Khoản</h2>
<p>Khi truy cập hoặc sử dụng website CERINS, bạn đồng ý với Điều khoản này. Nếu không đồng ý, vui lòng ngừng sử dụng website.</p>
<p>“CERINS”, “chúng tôi” là các công ty thuộc nhóm CERINS, có văn phòng tại Seoul (trụ sở chính), Moscow, Almaty, Tashkent, Thượng Hải, Gujarat và Thành phố Hồ Chí Minh.</p>

<h2>2. Thông Tin Chỉ Để Tham Khảo</h2>
<p>Nội dung trên website, gồm tin tức, bài Kiến Thức, câu hỏi đáp và mô tả dịch vụ, nhằm cung cấp thông tin chung. Các bài viết tóm tắt quy định pháp luật và tiêu chuẩn tại thời điểm đăng, có thể chưa phản ánh thay đổi sau đó.</p>
<ul>
<li>Nội dung không phải là ý kiến pháp lý và không thay thế văn bản pháp luật, tiêu chuẩn chính thức.</li>
<li>Trước khi ra quyết định, vui lòng đối chiếu văn bản gốc do cơ quan có thẩm quyền ban hành hoặc liên hệ CERINS để được hỗ trợ cho trường hợp cụ thể.</li>
<li>Phạm vi, giá và thời gian thực hiện dịch vụ được xác định trong báo giá hoặc hợp đồng riêng, không theo nội dung trên website.</li>
</ul>

<h2>3. Quyền Sở Hữu Trí Tuệ</h2>
<p>Nội dung do CERINS soạn trên website, gồm chữ, hình ảnh, sơ đồ, logo và giao diện, thuộc quyền của CERINS hoặc bên đã cấp phép cho CERINS. Bạn được xem, in hoặc chia sẻ đường dẫn để sử dụng cá nhân hoặc nội bộ, có ghi rõ nguồn. Không được sao chép, chỉnh sửa, đăng lại hoặc dùng cho mục đích thương mại khi chưa có sự đồng ý bằng văn bản của CERINS.</p>
<p>Tiêu chuẩn được nhắc đến trên website thuộc bản quyền của tổ chức tiêu chuẩn đã ban hành. Website chỉ tóm tắt hoặc dẫn chiếu, không cung cấp toàn văn tiêu chuẩn. Tên, nhãn hiệu, dấu chứng nhận và logo của tổ chức khác thuộc về chủ sở hữu của chúng.</p>

<h2>4. Thông Tin Bạn Gửi</h2>
<p>Khi gửi biểu mẫu, yêu cầu dịch vụ hoặc tệp đính kèm, bạn cam kết:</p>
<ul>
<li>Thông tin đầy đủ, chính xác và bạn có quyền cung cấp, kể cả dữ liệu cá nhân của người khác.</li>
<li>Không gửi nội dung trái pháp luật, xúc phạm, lừa đảo, quảng cáo không được yêu cầu, hoặc tệp chứa mã độc.</li>
<li>Không gửi tài liệu vi phạm quyền sở hữu trí tuệ hoặc bí mật kinh doanh của người khác.</li>
</ul>
<p>Dữ liệu cá nhân bạn gửi được xử lý theo <a href="/vi/privacy-policy" rel="noopener noreferrer" target="_blank">Chính Sách Bảo Mật</a>.</p>

<h2>5. Tài Khoản</h2>
<p>Bạn chịu trách nhiệm giữ bí mật tên đăng nhập và mật khẩu, và chịu trách nhiệm về hoạt động thực hiện bằng tài khoản của mình. Nếu nghi ngờ tài khoản bị sử dụng trái phép, vui lòng báo ngay cho CERINS. CERINS có thể tạm khóa hoặc chấm dứt tài khoản vi phạm Điều khoản này.</p>

<h2>6. Hành Vi Không Được Phép</h2>
<ul>
<li>Truy cập trái phép vào hệ thống, tài khoản hoặc dữ liệu không thuộc về bạn.</li>
<li>Làm gián đoạn hoặc gây quá tải website, kể cả bằng công cụ tự động.</li>
<li>Thu thập hàng loạt nội dung hoặc thông tin liên hệ trên website bằng công cụ tự động.</li>
<li>Giả mạo CERINS hoặc sử dụng tên, logo của CERINS gây nhầm lẫn.</li>
</ul>

<h2>7. Liên Kết Đến Website Khác</h2>
<p>Website có liên kết đến website và nền tảng của bên khác, như cơ quan nhà nước, tổ chức tiêu chuẩn, mạng xã hội và ứng dụng nhắn tin. CERINS không kiểm soát và không chịu trách nhiệm về nội dung, tính sẵn sàng hay cách xử lý dữ liệu của các website đó.</p>

<h2>8. Giới Hạn Trách Nhiệm</h2>
<p>CERINS cố gắng giữ thông tin chính xác và cập nhật, nhưng không bảo đảm website luôn đầy đủ, không có lỗi hoặc hoạt động liên tục. Trong phạm vi pháp luật cho phép, CERINS không chịu trách nhiệm về thiệt hại phát sinh từ việc sử dụng hoặc dựa vào thông tin trên website mà không có xác nhận riêng của CERINS. Điều khoản này không loại trừ trách nhiệm mà pháp luật không cho phép loại trừ.</p>

<h2>9. Thay Đổi Website Và Điều Khoản</h2>
<p>CERINS có thể thay đổi, tạm ngừng một phần hoặc toàn bộ website, và cập nhật Điều khoản này. Ngày cập nhật được ghi ở đầu trang. Việc bạn tiếp tục sử dụng website sau khi cập nhật được hiểu là bạn chấp nhận Điều khoản mới.</p>

<h2>10. Dịch Vụ Của CERINS</h2>
<p>Điều khoản này chỉ áp dụng cho việc sử dụng website. Việc cung cấp dịch vụ của CERINS theo báo giá và điều kiện kinh doanh kèm theo, không theo Điều khoản này.</p>

<h2>11. Liên Hệ</h2>
<p>Câu hỏi về Điều khoản này: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. Câu hỏi về dữ liệu cá nhân: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), meta_title = 'Điều Khoản Sử Dụng', meta_description = 'Điều khoản khi truy cập và sử dụng website CERINS: thông tin tham khảo, sở hữu trí tuệ, tài khoản, hành vi không được phép, giới hạn trách nhiệm.'
  WHERE page_id = @pid AND locale = 'vi';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'en', 'Terms of Use', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">These terms apply when you access and use the CERINS website. Please read them carefully before using the website.</p>
<p><strong>Last updated:</strong> 19 December 2026</p>

<h2>1. Acceptance of the terms</h2>
<p>By accessing or using the CERINS website, you agree to these Terms. If you do not agree, please stop using the website.</p>
<p>“CERINS”, “we” and “us” mean the companies of the CERINS group, with offices in Seoul (head office), Moscow, Almaty, Tashkent, Shanghai, Gujarat and Ho Chi Minh City.</p>

<h2>2. Information for reference only</h2>
<p>The content of the website, including news, Insights articles, FAQs and service descriptions, is intended to provide general information. Articles summarise laws, regulations and standards as of the date of publication and may not reflect later changes.</p>
<ul>
<li>The content is not legal advice and does not replace official legal texts or standards.</li>
<li>Before making a decision, please check the original texts issued by the competent authorities or contact CERINS for support with your specific case.</li>
<li>The scope, price and timeframe of services are set out in a separate quotation or contract, not in the content of the website.</li>
</ul>

<h2>3. Intellectual property</h2>
<p>Content created by CERINS on the website, including text, images, diagrams, logos and design, belongs to CERINS or to parties that have licensed it to CERINS. You may view it, print it or share links to it for personal or internal use, with the source clearly credited. You may not copy, modify, republish or use it for commercial purposes without the written consent of CERINS.</p>
<p>Standards mentioned on the website are copyrighted by the standards bodies that issued them. The website only summarises or refers to them and does not provide the full text of any standard. Names, trademarks, certification marks and logos of other organisations belong to their respective owners.</p>

<h2>4. Information you submit</h2>
<p>When you submit forms, service requests or attachments, you confirm that:</p>
<ul>
<li>The information is complete and accurate and you have the right to provide it, including any personal data of other people.</li>
<li>You will not send unlawful, offensive or fraudulent content, unsolicited advertising, or files containing malicious code.</li>
<li>You will not send documents that infringe the intellectual property rights or trade secrets of others.</li>
</ul>
<p>Personal data you submit is processed in accordance with the <a href="/en/privacy-policy" rel="noopener noreferrer" target="_blank">Privacy Policy</a>.</p>

<h2>5. Accounts</h2>
<p>You are responsible for keeping your username and password confidential and for all activity carried out through your account. If you suspect unauthorised use of your account, please notify CERINS immediately. CERINS may suspend or terminate accounts that breach these Terms.</p>

<h2>6. Prohibited conduct</h2>
<ul>
<li>Gaining unauthorised access to systems, accounts or data that do not belong to you.</li>
<li>Disrupting or overloading the website, including by automated tools.</li>
<li>Collecting content or contact information from the website in bulk using automated tools.</li>
<li>Impersonating CERINS or using the CERINS name or logo in a misleading way.</li>
</ul>

<h2>7. Links to other websites</h2>
<p>The website contains links to websites and platforms of other parties, such as government authorities, standards bodies, social networks and messaging apps. CERINS does not control and is not responsible for the content, availability or data handling practices of those websites.</p>

<h2>8. Limitation of liability</h2>
<p>CERINS makes efforts to keep information accurate and up to date, but does not guarantee that the website will always be complete, error-free or available without interruption. To the extent permitted by law, CERINS is not liable for any damage arising from the use of, or reliance on, information on the website without separate confirmation from CERINS. These Terms do not exclude any liability that cannot be excluded by law.</p>

<h2>9. Changes to the website and the terms</h2>
<p>CERINS may change or suspend part or all of the website and may update these Terms. The date of the latest update is shown at the top of the page. Your continued use of the website after an update means that you accept the new Terms.</p>

<h2>10. CERINS services</h2>
<p>These Terms apply only to the use of the website. CERINS services are provided under the quotation and the accompanying terms and conditions of business, not under these Terms.</p>

<h2>11. Contact</h2>
<p>Questions about these Terms: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. Questions about personal data: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), 'Terms of Use', 'Terms for accessing and using the CERINS website: reference-only information, intellectual property, accounts, prohibited conduct and liability.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'en');
UPDATE page_translations SET title = 'Terms of Use', content = JSON_QUOTE('<p class="lead">These terms apply when you access and use the CERINS website. Please read them carefully before using the website.</p>
<p><strong>Last updated:</strong> 19 December 2026</p>

<h2>1. Acceptance of the terms</h2>
<p>By accessing or using the CERINS website, you agree to these Terms. If you do not agree, please stop using the website.</p>
<p>“CERINS”, “we” and “us” mean the companies of the CERINS group, with offices in Seoul (head office), Moscow, Almaty, Tashkent, Shanghai, Gujarat and Ho Chi Minh City.</p>

<h2>2. Information for reference only</h2>
<p>The content of the website, including news, Insights articles, FAQs and service descriptions, is intended to provide general information. Articles summarise laws, regulations and standards as of the date of publication and may not reflect later changes.</p>
<ul>
<li>The content is not legal advice and does not replace official legal texts or standards.</li>
<li>Before making a decision, please check the original texts issued by the competent authorities or contact CERINS for support with your specific case.</li>
<li>The scope, price and timeframe of services are set out in a separate quotation or contract, not in the content of the website.</li>
</ul>

<h2>3. Intellectual property</h2>
<p>Content created by CERINS on the website, including text, images, diagrams, logos and design, belongs to CERINS or to parties that have licensed it to CERINS. You may view it, print it or share links to it for personal or internal use, with the source clearly credited. You may not copy, modify, republish or use it for commercial purposes without the written consent of CERINS.</p>
<p>Standards mentioned on the website are copyrighted by the standards bodies that issued them. The website only summarises or refers to them and does not provide the full text of any standard. Names, trademarks, certification marks and logos of other organisations belong to their respective owners.</p>

<h2>4. Information you submit</h2>
<p>When you submit forms, service requests or attachments, you confirm that:</p>
<ul>
<li>The information is complete and accurate and you have the right to provide it, including any personal data of other people.</li>
<li>You will not send unlawful, offensive or fraudulent content, unsolicited advertising, or files containing malicious code.</li>
<li>You will not send documents that infringe the intellectual property rights or trade secrets of others.</li>
</ul>
<p>Personal data you submit is processed in accordance with the <a href="/en/privacy-policy" rel="noopener noreferrer" target="_blank">Privacy Policy</a>.</p>

<h2>5. Accounts</h2>
<p>You are responsible for keeping your username and password confidential and for all activity carried out through your account. If you suspect unauthorised use of your account, please notify CERINS immediately. CERINS may suspend or terminate accounts that breach these Terms.</p>

<h2>6. Prohibited conduct</h2>
<ul>
<li>Gaining unauthorised access to systems, accounts or data that do not belong to you.</li>
<li>Disrupting or overloading the website, including by automated tools.</li>
<li>Collecting content or contact information from the website in bulk using automated tools.</li>
<li>Impersonating CERINS or using the CERINS name or logo in a misleading way.</li>
</ul>

<h2>7. Links to other websites</h2>
<p>The website contains links to websites and platforms of other parties, such as government authorities, standards bodies, social networks and messaging apps. CERINS does not control and is not responsible for the content, availability or data handling practices of those websites.</p>

<h2>8. Limitation of liability</h2>
<p>CERINS makes efforts to keep information accurate and up to date, but does not guarantee that the website will always be complete, error-free or available without interruption. To the extent permitted by law, CERINS is not liable for any damage arising from the use of, or reliance on, information on the website without separate confirmation from CERINS. These Terms do not exclude any liability that cannot be excluded by law.</p>

<h2>9. Changes to the website and the terms</h2>
<p>CERINS may change or suspend part or all of the website and may update these Terms. The date of the latest update is shown at the top of the page. Your continued use of the website after an update means that you accept the new Terms.</p>

<h2>10. CERINS services</h2>
<p>These Terms apply only to the use of the website. CERINS services are provided under the quotation and the accompanying terms and conditions of business, not under these Terms.</p>

<h2>11. Contact</h2>
<p>Questions about these Terms: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. Questions about personal data: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), meta_title = 'Terms of Use', meta_description = 'Terms for accessing and using the CERINS website: reference-only information, intellectual property, accounts, prohibited conduct and liability.'
  WHERE page_id = @pid AND locale = 'en';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'ko', '이용약관', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">본 약관은 귀하가 CERINS 웹사이트에 접속하여 이용할 때 적용됩니다. 이용 전에 주의 깊게 읽어 주십시오.</p>
<p><strong>최종 업데이트:</strong> 2026년 12월 19일</p>

<h2>1. 약관의 동의</h2>
<p>CERINS 웹사이트에 접속하거나 이를 이용하면 귀하는 본 약관에 동의하는 것입니다. 동의하지 않는 경우 웹사이트 이용을 중단해 주십시오.</p>
<p>“CERINS” 또는 “당사”는 서울(본사), 모스크바, 알마티, 타슈켄트, 상하이, 구자라트, 호치민시에 사무소를 둔 CERINS 그룹 소속 회사를 말합니다.</p>

<h2>2. 참고용 정보</h2>
<p>뉴스, 인사이트 글, FAQ, 서비스 소개 등 웹사이트의 콘텐츠는 일반적인 정보 제공을 목적으로 합니다. 게시글은 게시 시점의 법령과 표준을 요약한 것으로, 이후의 변경 사항이 반영되지 않았을 수 있습니다.</p>
<ul>
<li>콘텐츠는 법률 자문이 아니며, 공식 법령 및 표준 원문을 대체하지 않습니다.</li>
<li>결정을 내리기 전에 관할 기관이 발행한 원문을 확인하거나, 구체적인 사안에 대한 지원이 필요하면 CERINS에 문의해 주십시오.</li>
<li>서비스의 범위, 가격 및 수행 기간은 웹사이트 내용이 아닌 별도의 견적서 또는 계약서에서 정합니다.</li>
</ul>

<h2>3. 지식재산권</h2>
<p>텍스트, 이미지, 도표, 로고 및 화면 디자인 등 CERINS가 웹사이트에 작성한 콘텐츠는 CERINS 또는 CERINS에 이용을 허락한 자에게 권리가 있습니다. 귀하는 출처를 명확히 표시하는 조건으로 개인적 또는 내부적 용도로 열람, 인쇄하거나 링크를 공유할 수 있습니다. CERINS의 서면 동의 없이 복제, 수정, 재게시하거나 상업적 목적으로 이용할 수 없습니다.</p>
<p>웹사이트에서 언급하는 표준의 저작권은 해당 표준을 발행한 표준화기구에 있습니다. 웹사이트는 표준을 요약하거나 인용할 뿐이며, 표준 전문을 제공하지 않습니다. 다른 기관의 명칭, 상표, 인증마크 및 로고는 각 소유자에게 귀속됩니다.</p>

<h2>4. 귀하가 제출하는 정보</h2>
<p>양식, 서비스 요청 또는 첨부파일을 제출할 때 귀하는 다음 사항을 확약합니다.</p>
<ul>
<li>정보가 완전하고 정확하며, 다른 사람의 개인정보를 포함하여 해당 정보를 제공할 권한이 있습니다.</li>
<li>불법적이거나 모욕적이거나 사기성 있는 내용, 요청하지 않은 광고 또는 악성코드가 포함된 파일을 보내지 않습니다.</li>
<li>다른 사람의 지식재산권 또는 영업비밀을 침해하는 자료를 보내지 않습니다.</li>
</ul>
<p>귀하가 제출한 개인정보는 <a href="/privacy-policy" rel="noopener noreferrer" target="_blank">개인정보처리방침</a>에 따라 처리됩니다.</p>

<h2>5. 계정</h2>
<p>귀하는 아이디와 비밀번호를 비밀로 유지할 책임이 있으며, 자신의 계정으로 이루어진 활동에 대해 책임을 집니다. 계정이 무단으로 사용된 것으로 의심되는 경우 즉시 CERINS에 알려 주십시오. CERINS는 본 약관을 위반한 계정을 일시 정지하거나 해지할 수 있습니다.</p>

<h2>6. 금지 행위</h2>
<ul>
<li>귀하에게 속하지 않은 시스템, 계정 또는 데이터에 무단으로 접근하는 행위.</li>
<li>자동화 도구 사용을 포함하여 웹사이트를 방해하거나 과부하를 일으키는 행위.</li>
<li>자동화 도구를 이용하여 웹사이트의 콘텐츠나 연락처 정보를 대량으로 수집하는 행위.</li>
<li>CERINS를 사칭하거나 혼동을 일으키는 방식으로 CERINS의 명칭 또는 로고를 사용하는 행위.</li>
</ul>

<h2>7. 다른 웹사이트로의 링크</h2>
<p>웹사이트에는 국가기관, 표준화기구, 소셜 네트워크, 메신저 앱 등 다른 사업자의 웹사이트와 플랫폼으로 연결되는 링크가 있습니다. CERINS는 해당 웹사이트의 내용, 이용 가능성 또는 개인정보 처리 방식을 통제하지 않으며 이에 대해 책임지지 않습니다.</p>

<h2>8. 책임의 제한</h2>
<p>CERINS는 정보를 정확하고 최신 상태로 유지하기 위해 노력하지만, 웹사이트가 항상 완전하고 오류가 없으며 중단 없이 운영된다고 보장하지 않습니다. 법령이 허용하는 범위에서 CERINS는 CERINS의 별도 확인 없이 웹사이트의 정보를 이용하거나 이에 의존하여 발생한 손해에 대해 책임을 지지 않습니다. 본 약관은 법령상 배제할 수 없는 책임을 배제하지 않습니다.</p>

<h2>9. 웹사이트 및 약관의 변경</h2>
<p>CERINS는 웹사이트의 일부 또는 전부를 변경하거나 일시 중단할 수 있으며, 본 약관을 업데이트할 수 있습니다. 업데이트 일자는 페이지 상단에 표시됩니다. 업데이트 후에도 웹사이트를 계속 이용하는 경우 변경된 약관에 동의한 것으로 봅니다.</p>

<h2>10. CERINS의 서비스</h2>
<p>본 약관은 웹사이트 이용에만 적용됩니다. CERINS의 서비스 제공은 본 약관이 아닌 견적서 및 이에 첨부된 거래 조건에 따릅니다.</p>

<h2>11. 문의처</h2>
<p>본 약관에 관한 문의: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. 개인정보 관련 문의: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), '이용약관', 'CERINS 웹사이트 접속 및 이용에 관한 약관: 참고용 정보, 지식재산권, 계정, 금지 행위, 책임의 제한.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'ko');
UPDATE page_translations SET title = '이용약관', content = JSON_QUOTE('<p class="lead">본 약관은 귀하가 CERINS 웹사이트에 접속하여 이용할 때 적용됩니다. 이용 전에 주의 깊게 읽어 주십시오.</p>
<p><strong>최종 업데이트:</strong> 2026년 12월 19일</p>

<h2>1. 약관의 동의</h2>
<p>CERINS 웹사이트에 접속하거나 이를 이용하면 귀하는 본 약관에 동의하는 것입니다. 동의하지 않는 경우 웹사이트 이용을 중단해 주십시오.</p>
<p>“CERINS” 또는 “당사”는 서울(본사), 모스크바, 알마티, 타슈켄트, 상하이, 구자라트, 호치민시에 사무소를 둔 CERINS 그룹 소속 회사를 말합니다.</p>

<h2>2. 참고용 정보</h2>
<p>뉴스, 인사이트 글, FAQ, 서비스 소개 등 웹사이트의 콘텐츠는 일반적인 정보 제공을 목적으로 합니다. 게시글은 게시 시점의 법령과 표준을 요약한 것으로, 이후의 변경 사항이 반영되지 않았을 수 있습니다.</p>
<ul>
<li>콘텐츠는 법률 자문이 아니며, 공식 법령 및 표준 원문을 대체하지 않습니다.</li>
<li>결정을 내리기 전에 관할 기관이 발행한 원문을 확인하거나, 구체적인 사안에 대한 지원이 필요하면 CERINS에 문의해 주십시오.</li>
<li>서비스의 범위, 가격 및 수행 기간은 웹사이트 내용이 아닌 별도의 견적서 또는 계약서에서 정합니다.</li>
</ul>

<h2>3. 지식재산권</h2>
<p>텍스트, 이미지, 도표, 로고 및 화면 디자인 등 CERINS가 웹사이트에 작성한 콘텐츠는 CERINS 또는 CERINS에 이용을 허락한 자에게 권리가 있습니다. 귀하는 출처를 명확히 표시하는 조건으로 개인적 또는 내부적 용도로 열람, 인쇄하거나 링크를 공유할 수 있습니다. CERINS의 서면 동의 없이 복제, 수정, 재게시하거나 상업적 목적으로 이용할 수 없습니다.</p>
<p>웹사이트에서 언급하는 표준의 저작권은 해당 표준을 발행한 표준화기구에 있습니다. 웹사이트는 표준을 요약하거나 인용할 뿐이며, 표준 전문을 제공하지 않습니다. 다른 기관의 명칭, 상표, 인증마크 및 로고는 각 소유자에게 귀속됩니다.</p>

<h2>4. 귀하가 제출하는 정보</h2>
<p>양식, 서비스 요청 또는 첨부파일을 제출할 때 귀하는 다음 사항을 확약합니다.</p>
<ul>
<li>정보가 완전하고 정확하며, 다른 사람의 개인정보를 포함하여 해당 정보를 제공할 권한이 있습니다.</li>
<li>불법적이거나 모욕적이거나 사기성 있는 내용, 요청하지 않은 광고 또는 악성코드가 포함된 파일을 보내지 않습니다.</li>
<li>다른 사람의 지식재산권 또는 영업비밀을 침해하는 자료를 보내지 않습니다.</li>
</ul>
<p>귀하가 제출한 개인정보는 <a href="/privacy-policy" rel="noopener noreferrer" target="_blank">개인정보처리방침</a>에 따라 처리됩니다.</p>

<h2>5. 계정</h2>
<p>귀하는 아이디와 비밀번호를 비밀로 유지할 책임이 있으며, 자신의 계정으로 이루어진 활동에 대해 책임을 집니다. 계정이 무단으로 사용된 것으로 의심되는 경우 즉시 CERINS에 알려 주십시오. CERINS는 본 약관을 위반한 계정을 일시 정지하거나 해지할 수 있습니다.</p>

<h2>6. 금지 행위</h2>
<ul>
<li>귀하에게 속하지 않은 시스템, 계정 또는 데이터에 무단으로 접근하는 행위.</li>
<li>자동화 도구 사용을 포함하여 웹사이트를 방해하거나 과부하를 일으키는 행위.</li>
<li>자동화 도구를 이용하여 웹사이트의 콘텐츠나 연락처 정보를 대량으로 수집하는 행위.</li>
<li>CERINS를 사칭하거나 혼동을 일으키는 방식으로 CERINS의 명칭 또는 로고를 사용하는 행위.</li>
</ul>

<h2>7. 다른 웹사이트로의 링크</h2>
<p>웹사이트에는 국가기관, 표준화기구, 소셜 네트워크, 메신저 앱 등 다른 사업자의 웹사이트와 플랫폼으로 연결되는 링크가 있습니다. CERINS는 해당 웹사이트의 내용, 이용 가능성 또는 개인정보 처리 방식을 통제하지 않으며 이에 대해 책임지지 않습니다.</p>

<h2>8. 책임의 제한</h2>
<p>CERINS는 정보를 정확하고 최신 상태로 유지하기 위해 노력하지만, 웹사이트가 항상 완전하고 오류가 없으며 중단 없이 운영된다고 보장하지 않습니다. 법령이 허용하는 범위에서 CERINS는 CERINS의 별도 확인 없이 웹사이트의 정보를 이용하거나 이에 의존하여 발생한 손해에 대해 책임을 지지 않습니다. 본 약관은 법령상 배제할 수 없는 책임을 배제하지 않습니다.</p>

<h2>9. 웹사이트 및 약관의 변경</h2>
<p>CERINS는 웹사이트의 일부 또는 전부를 변경하거나 일시 중단할 수 있으며, 본 약관을 업데이트할 수 있습니다. 업데이트 일자는 페이지 상단에 표시됩니다. 업데이트 후에도 웹사이트를 계속 이용하는 경우 변경된 약관에 동의한 것으로 봅니다.</p>

<h2>10. CERINS의 서비스</h2>
<p>본 약관은 웹사이트 이용에만 적용됩니다. CERINS의 서비스 제공은 본 약관이 아닌 견적서 및 이에 첨부된 거래 조건에 따릅니다.</p>

<h2>11. 문의처</h2>
<p>본 약관에 관한 문의: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. 개인정보 관련 문의: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), meta_title = '이용약관', meta_description = 'CERINS 웹사이트 접속 및 이용에 관한 약관: 참고용 정보, 지식재산권, 계정, 금지 행위, 책임의 제한.'
  WHERE page_id = @pid AND locale = 'ko';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'ru', 'Условия использования', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">Настоящие условия применяются при доступе к сайту CERINS и его использовании. Пожалуйста, внимательно ознакомьтесь с ними перед использованием сайта.</p>
<p><strong>Последнее обновление:</strong> 19.12.2026</p>

<h2>1. Принятие условий</h2>
<p>Заходя на сайт CERINS или используя его, вы соглашаетесь с настоящими Условиями. Если вы не согласны, пожалуйста, прекратите использование сайта.</p>
<p>«CERINS», «мы» означают компании группы CERINS, имеющие офисы в Сеуле (головной офис), Москве, Алматы, Ташкенте, Шанхае, Гуджарате и городе Хошимин.</p>

<h2>2. Информация носит справочный характер</h2>
<p>Материалы сайта, включая новости, статьи раздела «Экспертиза», вопросы и ответы и описания услуг, предназначены для общего информирования. Статьи кратко излагают нормативные правовые акты и стандарты на дату публикации и могут не отражать последующих изменений.</p>
<ul>
<li>Материалы не являются юридической консультацией и не заменяют официальные тексты нормативных правовых актов и стандартов.</li>
<li>Перед принятием решения, пожалуйста, сверьтесь с оригинальными текстами, изданными уполномоченными органами, или обратитесь в CERINS за помощью по вашему конкретному случаю.</li>
<li>Объем, стоимость и сроки оказания услуг определяются в отдельном коммерческом предложении или договоре, а не материалами сайта.</li>
</ul>

<h2>3. Интеллектуальная собственность</h2>
<p>Материалы, подготовленные CERINS для сайта, включая тексты, изображения, схемы, логотипы и дизайн, принадлежат CERINS или лицам, предоставившим CERINS право на их использование. Вы можете просматривать, распечатывать материалы или делиться ссылками на них для личного или внутреннего использования с четким указанием источника. Копирование, изменение, повторная публикация или использование в коммерческих целях без письменного согласия CERINS не допускаются.</p>
<p>Авторские права на стандарты, упоминаемые на сайте, принадлежат издавшим их организациям по стандартизации. Сайт только кратко излагает стандарты или ссылается на них и не предоставляет их полные тексты. Наименования, товарные знаки, знаки соответствия и логотипы других организаций принадлежат их владельцам.</p>

<h2>4. Информация, которую вы отправляете</h2>
<p>Отправляя формы, заявки на услуги или вложения, вы подтверждаете, что:</p>
<ul>
<li>Информация полна и достоверна, и вы вправе ее предоставлять, в том числе персональные данные других лиц.</li>
<li>Вы не отправляете незаконные, оскорбительные или мошеннические материалы, нежелательную рекламу или файлы, содержащие вредоносный код.</li>
<li>Вы не отправляете материалы, нарушающие права интеллектуальной собственности или коммерческую тайну других лиц.</li>
</ul>
<p>Отправленные вами персональные данные обрабатываются в соответствии с <a href="/ru/privacy-policy" rel="noopener noreferrer" target="_blank">Политикой конфиденциальности</a>.</p>

<h2>5. Учетная запись</h2>
<p>Вы несете ответственность за сохранение в тайне логина и пароля, а также за действия, совершенные с использованием вашей учетной записи. Если вы подозреваете несанкционированное использование учетной записи, пожалуйста, немедленно сообщите об этом в CERINS. CERINS может временно заблокировать или закрыть учетную запись, нарушающую настоящие Условия.</p>

<h2>6. Запрещенные действия</h2>
<ul>
<li>Несанкционированный доступ к системам, учетным записям или данным, которые вам не принадлежат.</li>
<li>Нарушение работы сайта или создание чрезмерной нагрузки на него, в том числе с помощью автоматизированных средств.</li>
<li>Массовый сбор материалов или контактной информации с сайта с помощью автоматизированных средств.</li>
<li>Выдача себя за CERINS или использование наименования и логотипа CERINS, вводящее в заблуждение.</li>
</ul>

<h2>7. Ссылки на другие сайты</h2>
<p>На сайте есть ссылки на сайты и платформы третьих лиц, например государственных органов, организаций по стандартизации, социальных сетей и мессенджеров. CERINS не контролирует и не несет ответственности за содержание, доступность или порядок обработки данных на этих сайтах.</p>

<h2>8. Ограничение ответственности</h2>
<p>CERINS стремится поддерживать информацию точной и актуальной, но не гарантирует, что сайт всегда будет полным, свободным от ошибок или будет работать без перерывов. В пределах, допускаемых законодательством, CERINS не несет ответственности за ущерб, возникший в результате использования информации сайта или опоры на нее без отдельного подтверждения CERINS. Настоящие Условия не исключают ответственность, исключение которой не допускается законодательством.</p>

<h2>9. Изменение сайта и условий</h2>
<p>CERINS может изменять, временно приостанавливать работу части или всего сайта, а также обновлять настоящие Условия. Дата обновления указывается в начале страницы. Продолжение использования сайта после обновления означает, что вы принимаете новые Условия.</p>

<h2>10. Услуги CERINS</h2>
<p>Настоящие Условия применяются только к использованию сайта. Услуги CERINS оказываются на основании коммерческого предложения и прилагаемых к нему условий ведения бизнеса, а не настоящих Условий.</p>

<h2>11. Контакты</h2>
<p>Вопросы о настоящих Условиях: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. Вопросы о персональных данных: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), 'Условия использования', 'Условия доступа к сайту CERINS и его использования: справочная информация, интеллектуальная собственность, учетная запись, ответственность.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'ru');
UPDATE page_translations SET title = 'Условия использования', content = JSON_QUOTE('<p class="lead">Настоящие условия применяются при доступе к сайту CERINS и его использовании. Пожалуйста, внимательно ознакомьтесь с ними перед использованием сайта.</p>
<p><strong>Последнее обновление:</strong> 19.12.2026</p>

<h2>1. Принятие условий</h2>
<p>Заходя на сайт CERINS или используя его, вы соглашаетесь с настоящими Условиями. Если вы не согласны, пожалуйста, прекратите использование сайта.</p>
<p>«CERINS», «мы» означают компании группы CERINS, имеющие офисы в Сеуле (головной офис), Москве, Алматы, Ташкенте, Шанхае, Гуджарате и городе Хошимин.</p>

<h2>2. Информация носит справочный характер</h2>
<p>Материалы сайта, включая новости, статьи раздела «Экспертиза», вопросы и ответы и описания услуг, предназначены для общего информирования. Статьи кратко излагают нормативные правовые акты и стандарты на дату публикации и могут не отражать последующих изменений.</p>
<ul>
<li>Материалы не являются юридической консультацией и не заменяют официальные тексты нормативных правовых актов и стандартов.</li>
<li>Перед принятием решения, пожалуйста, сверьтесь с оригинальными текстами, изданными уполномоченными органами, или обратитесь в CERINS за помощью по вашему конкретному случаю.</li>
<li>Объем, стоимость и сроки оказания услуг определяются в отдельном коммерческом предложении или договоре, а не материалами сайта.</li>
</ul>

<h2>3. Интеллектуальная собственность</h2>
<p>Материалы, подготовленные CERINS для сайта, включая тексты, изображения, схемы, логотипы и дизайн, принадлежат CERINS или лицам, предоставившим CERINS право на их использование. Вы можете просматривать, распечатывать материалы или делиться ссылками на них для личного или внутреннего использования с четким указанием источника. Копирование, изменение, повторная публикация или использование в коммерческих целях без письменного согласия CERINS не допускаются.</p>
<p>Авторские права на стандарты, упоминаемые на сайте, принадлежат издавшим их организациям по стандартизации. Сайт только кратко излагает стандарты или ссылается на них и не предоставляет их полные тексты. Наименования, товарные знаки, знаки соответствия и логотипы других организаций принадлежат их владельцам.</p>

<h2>4. Информация, которую вы отправляете</h2>
<p>Отправляя формы, заявки на услуги или вложения, вы подтверждаете, что:</p>
<ul>
<li>Информация полна и достоверна, и вы вправе ее предоставлять, в том числе персональные данные других лиц.</li>
<li>Вы не отправляете незаконные, оскорбительные или мошеннические материалы, нежелательную рекламу или файлы, содержащие вредоносный код.</li>
<li>Вы не отправляете материалы, нарушающие права интеллектуальной собственности или коммерческую тайну других лиц.</li>
</ul>
<p>Отправленные вами персональные данные обрабатываются в соответствии с <a href="/ru/privacy-policy" rel="noopener noreferrer" target="_blank">Политикой конфиденциальности</a>.</p>

<h2>5. Учетная запись</h2>
<p>Вы несете ответственность за сохранение в тайне логина и пароля, а также за действия, совершенные с использованием вашей учетной записи. Если вы подозреваете несанкционированное использование учетной записи, пожалуйста, немедленно сообщите об этом в CERINS. CERINS может временно заблокировать или закрыть учетную запись, нарушающую настоящие Условия.</p>

<h2>6. Запрещенные действия</h2>
<ul>
<li>Несанкционированный доступ к системам, учетным записям или данным, которые вам не принадлежат.</li>
<li>Нарушение работы сайта или создание чрезмерной нагрузки на него, в том числе с помощью автоматизированных средств.</li>
<li>Массовый сбор материалов или контактной информации с сайта с помощью автоматизированных средств.</li>
<li>Выдача себя за CERINS или использование наименования и логотипа CERINS, вводящее в заблуждение.</li>
</ul>

<h2>7. Ссылки на другие сайты</h2>
<p>На сайте есть ссылки на сайты и платформы третьих лиц, например государственных органов, организаций по стандартизации, социальных сетей и мессенджеров. CERINS не контролирует и не несет ответственности за содержание, доступность или порядок обработки данных на этих сайтах.</p>

<h2>8. Ограничение ответственности</h2>
<p>CERINS стремится поддерживать информацию точной и актуальной, но не гарантирует, что сайт всегда будет полным, свободным от ошибок или будет работать без перерывов. В пределах, допускаемых законодательством, CERINS не несет ответственности за ущерб, возникший в результате использования информации сайта или опоры на нее без отдельного подтверждения CERINS. Настоящие Условия не исключают ответственность, исключение которой не допускается законодательством.</p>

<h2>9. Изменение сайта и условий</h2>
<p>CERINS может изменять, временно приостанавливать работу части или всего сайта, а также обновлять настоящие Условия. Дата обновления указывается в начале страницы. Продолжение использования сайта после обновления означает, что вы принимаете новые Условия.</p>

<h2>10. Услуги CERINS</h2>
<p>Настоящие Условия применяются только к использованию сайта. Услуги CERINS оказываются на основании коммерческого предложения и прилагаемых к нему условий ведения бизнеса, а не настоящих Условий.</p>

<h2>11. Контакты</h2>
<p>Вопросы о настоящих Условиях: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. Вопросы о персональных данных: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), meta_title = 'Условия использования', meta_description = 'Условия доступа к сайту CERINS и его использования: справочная информация, интеллектуальная собственность, учетная запись, ответственность.'
  WHERE page_id = @pid AND locale = 'ru';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'kk', 'Пайдалану шарттары', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">Бұл шарттар CERINS сайтына кіріп, оны пайдаланған кезде қолданылады. Сайтты пайдаланбас бұрын мұқият оқып шығыңыз.</p>
<p><strong>Соңғы жаңартылған күні:</strong> 19.12.2026</p>

<h2>1. Шарттарды қабылдау</h2>
<p>CERINS сайтына кіру немесе оны пайдалану арқылы сіз осы Шарттармен келісесіз. Келіспесеңіз, сайтты пайдалануды тоқтатыңыз.</p>
<p>«CERINS», «біз» деп Сеулде (бас кеңсе), Мәскеуде, Алматыда, Ташкентте, Шанхайда, Гуджаратта және Хошимин қаласында кеңселері бар CERINS тобының компаниялары аталады.</p>

<h2>2. Ақпарат тек анықтама үшін</h2>
<p>Сайттағы материалдар, соның ішінде жаңалықтар, «Білім» бөлімінің мақалалары, сұрақ-жауаптар және қызметтер сипаттамасы жалпы ақпарат беруге арналған. Мақалалар жарияланған күнгі нормативтік құқықтық актілер мен стандарттарды қысқаша баяндайды және кейінгі өзгерістерді көрсетпеуі мүмкін.</p>
<ul>
<li>Материалдар заң кеңесі болып табылмайды және нормативтік құқықтық актілер мен стандарттардың ресми мәтіндерін алмастырмайды.</li>
<li>Шешім қабылдамас бұрын уәкілетті органдар шығарған түпнұсқа мәтіндермен салыстырыңыз немесе нақты жағдайыңыз бойынша көмек алу үшін CERINS-ке хабарласыңыз.</li>
<li>Қызметтердің көлемі, бағасы және орындалу мерзімі сайттағы материалдар бойынша емес, жеке баға ұсынысында немесе шартта айқындалады.</li>
</ul>

<h2>3. Зияткерлік меншік</h2>
<p>CERINS сайт үшін дайындаған материалдар, соның ішінде мәтіндер, суреттер, сызбалар, логотиптер және интерфейс CERINS-ке немесе CERINS-ке пайдалануға рұқсат берген тараптарға тиесілі. Сіз дереккөзін нақты көрсете отырып, оларды жеке немесе ішкі пайдалану үшін қарай, басып шығара немесе сілтемесімен бөлісе аласыз. CERINS-тің жазбаша келісімінсіз көшіруге, өзгертуге, қайта жариялауға немесе коммерциялық мақсатта пайдалануға болмайды.</p>
<p>Сайтта аталған стандарттарға авторлық құқық оларды шығарған стандарттау ұйымдарына тиесілі. Сайт стандарттарды тек қысқаша баяндайды немесе оларға сілтеме жасайды, стандарттардың толық мәтінін ұсынбайды. Басқа ұйымдардың атаулары, тауар белгілері, сәйкестік белгілері және логотиптері олардың иелеріне тиесілі.</p>

<h2>4. Сіз жіберетін ақпарат</h2>
<p>Нысандарды, қызметке өтінімдерді немесе тіркелген файлдарды жібергенде сіз мыналарға кепілдік бересіз:</p>
<ul>
<li>Ақпарат толық және дұрыс, және сіздің оны, соның ішінде басқа адамдардың дербес деректерін беруге құқығыңыз бар.</li>
<li>Заңға қайшы, қорлайтын, алаяқтық мазмұнды, сұралмаған жарнаманы немесе зиянды код бар файлдарды жібермейсіз.</li>
<li>Басқа адамдардың зияткерлік меншік құқықтарын немесе коммерциялық құпиясын бұзатын құжаттарды жібермейсіз.</li>
</ul>
<p>Сіз жіберген дербес деректер <a href="/kk/privacy-policy" rel="noopener noreferrer" target="_blank">Құпиялылық саясатына</a> сәйкес өңделеді.</p>

<h2>5. Тіркелгі</h2>
<p>Сіз логин мен құпиясөзді құпия сақтауға және өз тіркелгіңіз арқылы жасалған әрекеттерге жауаптысыз. Тіркелгіңіз рұқсатсыз пайдаланылды деп күдіктенсеңіз, бұл туралы CERINS-ке дереу хабарлаңыз. CERINS осы Шарттарды бұзған тіркелгіні уақытша бұғаттай немесе жабуы мүмкін.</p>

<h2>6. Тыйым салынған әрекеттер</h2>
<ul>
<li>Сізге тиесілі емес жүйелерге, тіркелгілерге немесе деректерге рұқсатсыз кіру.</li>
<li>Сайттың жұмысын бұзу немесе оған шамадан тыс жүктеме түсіру, соның ішінде автоматтандырылған құралдар арқылы.</li>
<li>Автоматтандырылған құралдар арқылы сайттағы материалдарды немесе байланыс ақпаратын жаппай жинау.</li>
<li>CERINS атынан өзін таныстыру немесе CERINS атауы мен логотипін жаңылыстыратындай пайдалану.</li>
</ul>

<h2>7. Басқа сайттарға сілтемелер</h2>
<p>Сайтта мемлекеттік органдар, стандарттау ұйымдары, әлеуметтік желілер және мессенджерлер сияқты басқа тараптардың сайттары мен платформаларына сілтемелер бар. CERINS бұл сайттардың мазмұнын, қолжетімділігін немесе деректерді өңдеу тәсілін бақыламайды және олар үшін жауап бермейді.</p>

<h2>8. Жауапкершілікті шектеу</h2>
<p>CERINS ақпаратты дұрыс және өзекті күйде ұстауға тырысады, бірақ сайттың әрқашан толық, қатесіз немесе үздіксіз жұмыс істейтініне кепілдік бермейді. Заңнама рұқсат ететін шекте CERINS сайттағы ақпаратты CERINS-тің жеке растауынсыз пайдаланудан немесе оған сүйенуден туындаған залал үшін жауап бермейді. Бұл Шарттар заңнама бойынша алып тастауға болмайтын жауапкершілікті алып тастамайды.</p>

<h2>9. Сайт пен шарттардың өзгеруі</h2>
<p>CERINS сайттың бір бөлігін немесе толық сайтты өзгерте, уақытша тоқтата алады, сондай-ақ осы Шарттарды жаңарта алады. Жаңартылған күні беттің басында көрсетіледі. Жаңартудан кейін сайтты пайдалануды жалғастыруыңыз жаңа Шарттарды қабылдағаныңызды білдіреді.</p>

<h2>10. CERINS қызметтері</h2>
<p>Бұл Шарттар тек сайтты пайдалануға қолданылады. CERINS қызметтері осы Шарттар бойынша емес, баға ұсынысы мен оған қоса берілетін іскерлік шарттар бойынша көрсетіледі.</p>

<h2>11. Байланыс</h2>
<p>Осы Шарттар туралы сұрақтар: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. Дербес деректер туралы сұрақтар: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), 'Пайдалану шарттары', 'CERINS сайтына кіру және оны пайдалану шарттары: анықтамалық ақпарат, зияткерлік меншік, тіркелгі, тыйым салынған әрекеттер, жауапкершілік.' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'kk');
UPDATE page_translations SET title = 'Пайдалану шарттары', content = JSON_QUOTE('<p class="lead">Бұл шарттар CERINS сайтына кіріп, оны пайдаланған кезде қолданылады. Сайтты пайдаланбас бұрын мұқият оқып шығыңыз.</p>
<p><strong>Соңғы жаңартылған күні:</strong> 19.12.2026</p>

<h2>1. Шарттарды қабылдау</h2>
<p>CERINS сайтына кіру немесе оны пайдалану арқылы сіз осы Шарттармен келісесіз. Келіспесеңіз, сайтты пайдалануды тоқтатыңыз.</p>
<p>«CERINS», «біз» деп Сеулде (бас кеңсе), Мәскеуде, Алматыда, Ташкентте, Шанхайда, Гуджаратта және Хошимин қаласында кеңселері бар CERINS тобының компаниялары аталады.</p>

<h2>2. Ақпарат тек анықтама үшін</h2>
<p>Сайттағы материалдар, соның ішінде жаңалықтар, «Білім» бөлімінің мақалалары, сұрақ-жауаптар және қызметтер сипаттамасы жалпы ақпарат беруге арналған. Мақалалар жарияланған күнгі нормативтік құқықтық актілер мен стандарттарды қысқаша баяндайды және кейінгі өзгерістерді көрсетпеуі мүмкін.</p>
<ul>
<li>Материалдар заң кеңесі болып табылмайды және нормативтік құқықтық актілер мен стандарттардың ресми мәтіндерін алмастырмайды.</li>
<li>Шешім қабылдамас бұрын уәкілетті органдар шығарған түпнұсқа мәтіндермен салыстырыңыз немесе нақты жағдайыңыз бойынша көмек алу үшін CERINS-ке хабарласыңыз.</li>
<li>Қызметтердің көлемі, бағасы және орындалу мерзімі сайттағы материалдар бойынша емес, жеке баға ұсынысында немесе шартта айқындалады.</li>
</ul>

<h2>3. Зияткерлік меншік</h2>
<p>CERINS сайт үшін дайындаған материалдар, соның ішінде мәтіндер, суреттер, сызбалар, логотиптер және интерфейс CERINS-ке немесе CERINS-ке пайдалануға рұқсат берген тараптарға тиесілі. Сіз дереккөзін нақты көрсете отырып, оларды жеке немесе ішкі пайдалану үшін қарай, басып шығара немесе сілтемесімен бөлісе аласыз. CERINS-тің жазбаша келісімінсіз көшіруге, өзгертуге, қайта жариялауға немесе коммерциялық мақсатта пайдалануға болмайды.</p>
<p>Сайтта аталған стандарттарға авторлық құқық оларды шығарған стандарттау ұйымдарына тиесілі. Сайт стандарттарды тек қысқаша баяндайды немесе оларға сілтеме жасайды, стандарттардың толық мәтінін ұсынбайды. Басқа ұйымдардың атаулары, тауар белгілері, сәйкестік белгілері және логотиптері олардың иелеріне тиесілі.</p>

<h2>4. Сіз жіберетін ақпарат</h2>
<p>Нысандарды, қызметке өтінімдерді немесе тіркелген файлдарды жібергенде сіз мыналарға кепілдік бересіз:</p>
<ul>
<li>Ақпарат толық және дұрыс, және сіздің оны, соның ішінде басқа адамдардың дербес деректерін беруге құқығыңыз бар.</li>
<li>Заңға қайшы, қорлайтын, алаяқтық мазмұнды, сұралмаған жарнаманы немесе зиянды код бар файлдарды жібермейсіз.</li>
<li>Басқа адамдардың зияткерлік меншік құқықтарын немесе коммерциялық құпиясын бұзатын құжаттарды жібермейсіз.</li>
</ul>
<p>Сіз жіберген дербес деректер <a href="/kk/privacy-policy" rel="noopener noreferrer" target="_blank">Құпиялылық саясатына</a> сәйкес өңделеді.</p>

<h2>5. Тіркелгі</h2>
<p>Сіз логин мен құпиясөзді құпия сақтауға және өз тіркелгіңіз арқылы жасалған әрекеттерге жауаптысыз. Тіркелгіңіз рұқсатсыз пайдаланылды деп күдіктенсеңіз, бұл туралы CERINS-ке дереу хабарлаңыз. CERINS осы Шарттарды бұзған тіркелгіні уақытша бұғаттай немесе жабуы мүмкін.</p>

<h2>6. Тыйым салынған әрекеттер</h2>
<ul>
<li>Сізге тиесілі емес жүйелерге, тіркелгілерге немесе деректерге рұқсатсыз кіру.</li>
<li>Сайттың жұмысын бұзу немесе оған шамадан тыс жүктеме түсіру, соның ішінде автоматтандырылған құралдар арқылы.</li>
<li>Автоматтандырылған құралдар арқылы сайттағы материалдарды немесе байланыс ақпаратын жаппай жинау.</li>
<li>CERINS атынан өзін таныстыру немесе CERINS атауы мен логотипін жаңылыстыратындай пайдалану.</li>
</ul>

<h2>7. Басқа сайттарға сілтемелер</h2>
<p>Сайтта мемлекеттік органдар, стандарттау ұйымдары, әлеуметтік желілер және мессенджерлер сияқты басқа тараптардың сайттары мен платформаларына сілтемелер бар. CERINS бұл сайттардың мазмұнын, қолжетімділігін немесе деректерді өңдеу тәсілін бақыламайды және олар үшін жауап бермейді.</p>

<h2>8. Жауапкершілікті шектеу</h2>
<p>CERINS ақпаратты дұрыс және өзекті күйде ұстауға тырысады, бірақ сайттың әрқашан толық, қатесіз немесе үздіксіз жұмыс істейтініне кепілдік бермейді. Заңнама рұқсат ететін шекте CERINS сайттағы ақпаратты CERINS-тің жеке растауынсыз пайдаланудан немесе оған сүйенуден туындаған залал үшін жауап бермейді. Бұл Шарттар заңнама бойынша алып тастауға болмайтын жауапкершілікті алып тастамайды.</p>

<h2>9. Сайт пен шарттардың өзгеруі</h2>
<p>CERINS сайттың бір бөлігін немесе толық сайтты өзгерте, уақытша тоқтата алады, сондай-ақ осы Шарттарды жаңарта алады. Жаңартылған күні беттің басында көрсетіледі. Жаңартудан кейін сайтты пайдалануды жалғастыруыңыз жаңа Шарттарды қабылдағаныңызды білдіреді.</p>

<h2>10. CERINS қызметтері</h2>
<p>Бұл Шарттар тек сайтты пайдалануға қолданылады. CERINS қызметтері осы Шарттар бойынша емес, баға ұсынысы мен оған қоса берілетін іскерлік шарттар бойынша көрсетіледі.</p>

<h2>11. Байланыс</h2>
<p>Осы Шарттар туралы сұрақтар: <a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>. Дербес деректер туралы сұрақтар: <a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>.</p>'), meta_title = 'Пайдалану шарттары', meta_description = 'CERINS сайтына кіру және оны пайдалану шарттары: анықтамалық ақпарат, зияткерлік меншік, тіркелгі, тыйым салынған әрекеттер, жауапкершілік.'
  WHERE page_id = @pid AND locale = 'kk';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'zh', '使用条款', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">您访问和使用 CERINS 网站时适用本条款。请在使用前仔细阅读。</p>
<p><strong>最后更新：</strong>2026年12月19日</p>

<h2>1. 接受条款</h2>
<p>访问或使用 CERINS 网站，即表示您同意本条款。如不同意，请停止使用本网站。</p>
<p>“CERINS”“我们”是指 CERINS 集团旗下的公司，在首尔（总部）、莫斯科、阿拉木图、塔什干、上海、古吉拉特和胡志明市设有办事处。</p>

<h2>2. 信息仅供参考</h2>
<p>本网站的内容，包括新闻、“专业知识”文章、问答和服务介绍，旨在提供一般性信息。文章概述的是发布时的法律法规和标准，可能未反映此后的变化。</p>
<ul>
<li>相关内容不构成法律意见，也不能替代正式的法律文件和标准。</li>
<li>在作出决定前，请核对有权机关发布的原文，或联系 CERINS 就具体情况获得支持。</li>
<li>服务的范围、价格和办理时间以单独的报价单或合同为准，而非以本网站内容为准。</li>
</ul>

<h2>3. 知识产权</h2>
<p>CERINS 在本网站上编写的内容，包括文字、图片、图表、标志和界面设计，归 CERINS 或授权 CERINS 使用的权利人所有。您可以在注明出处的前提下，为个人或内部用途浏览、打印或分享链接。未经 CERINS 书面同意，不得复制、修改、转载或用于商业目的。</p>
<p>本网站提及的标准，其版权归发布该标准的标准化组织所有。本网站仅概述或引用标准，不提供标准全文。其他组织的名称、商标、认证标志和标识归其各自所有者所有。</p>

<h2>4. 您提交的信息</h2>
<p>提交表单、服务申请或附件时，您承诺：</p>
<ul>
<li>信息完整、准确，且您有权提供这些信息，包括他人的个人信息。</li>
<li>不发送违法、侮辱性、欺诈性内容，未经请求的广告，或含有恶意代码的文件。</li>
<li>不发送侵犯他人知识产权或商业秘密的资料。</li>
</ul>
<p>您提交的个人信息将依照<a href="/zh/privacy-policy" rel="noopener noreferrer" target="_blank">隐私政策</a>处理。</p>

<h2>5. 账户</h2>
<p>您有责任对用户名和密码保密，并对通过您的账户进行的活动负责。如怀疑账户被他人未经授权使用，请立即通知 CERINS。CERINS 可暂停或终止违反本条款的账户。</p>

<h2>6. 禁止行为</h2>
<ul>
<li>未经授权访问不属于您的系统、账户或数据。</li>
<li>干扰网站运行或使网站超负荷，包括使用自动化工具。</li>
<li>使用自动化工具批量采集网站上的内容或联系信息。</li>
<li>冒充 CERINS，或以造成混淆的方式使用 CERINS 的名称、标志。</li>
</ul>

<h2>7. 指向其他网站的链接</h2>
<p>本网站含有指向其他方网站和平台的链接，例如国家机关、标准化组织、社交网络和即时通讯应用。CERINS 不控制这些网站的内容、可用性或信息处理方式，也不对此承担责任。</p>

<h2>8. 责任限制</h2>
<p>CERINS 努力保持信息准确、及时，但不保证网站始终完整、无错误或不间断运行。在法律允许的范围内，对于未经 CERINS 另行确认而使用或依赖本网站信息所产生的损失，CERINS 不承担责任。本条款不排除法律不允许排除的责任。</p>

<h2>9. 网站和条款的变更</h2>
<p>CERINS 可以变更、暂停部分或全部网站，并可更新本条款。更新日期标注于页面顶部。更新后您继续使用本网站，即视为您接受新条款。</p>

<h2>10. CERINS 的服务</h2>
<p>本条款仅适用于网站的使用。CERINS 服务的提供以报价单及所附的业务条件为准，而非以本条款为准。</p>

<h2>11. 联系方式</h2>
<p>有关本条款的问题：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>。有关个人信息的问题：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>。</p>'), '使用条款', '访问和使用 CERINS 网站的条款：参考信息、知识产权、账户、禁止行为和责任限制。' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'zh');
UPDATE page_translations SET title = '使用条款', content = JSON_QUOTE('<p class="lead">您访问和使用 CERINS 网站时适用本条款。请在使用前仔细阅读。</p>
<p><strong>最后更新：</strong>2026年12月19日</p>

<h2>1. 接受条款</h2>
<p>访问或使用 CERINS 网站，即表示您同意本条款。如不同意，请停止使用本网站。</p>
<p>“CERINS”“我们”是指 CERINS 集团旗下的公司，在首尔（总部）、莫斯科、阿拉木图、塔什干、上海、古吉拉特和胡志明市设有办事处。</p>

<h2>2. 信息仅供参考</h2>
<p>本网站的内容，包括新闻、“专业知识”文章、问答和服务介绍，旨在提供一般性信息。文章概述的是发布时的法律法规和标准，可能未反映此后的变化。</p>
<ul>
<li>相关内容不构成法律意见，也不能替代正式的法律文件和标准。</li>
<li>在作出决定前，请核对有权机关发布的原文，或联系 CERINS 就具体情况获得支持。</li>
<li>服务的范围、价格和办理时间以单独的报价单或合同为准，而非以本网站内容为准。</li>
</ul>

<h2>3. 知识产权</h2>
<p>CERINS 在本网站上编写的内容，包括文字、图片、图表、标志和界面设计，归 CERINS 或授权 CERINS 使用的权利人所有。您可以在注明出处的前提下，为个人或内部用途浏览、打印或分享链接。未经 CERINS 书面同意，不得复制、修改、转载或用于商业目的。</p>
<p>本网站提及的标准，其版权归发布该标准的标准化组织所有。本网站仅概述或引用标准，不提供标准全文。其他组织的名称、商标、认证标志和标识归其各自所有者所有。</p>

<h2>4. 您提交的信息</h2>
<p>提交表单、服务申请或附件时，您承诺：</p>
<ul>
<li>信息完整、准确，且您有权提供这些信息，包括他人的个人信息。</li>
<li>不发送违法、侮辱性、欺诈性内容，未经请求的广告，或含有恶意代码的文件。</li>
<li>不发送侵犯他人知识产权或商业秘密的资料。</li>
</ul>
<p>您提交的个人信息将依照<a href="/zh/privacy-policy" rel="noopener noreferrer" target="_blank">隐私政策</a>处理。</p>

<h2>5. 账户</h2>
<p>您有责任对用户名和密码保密，并对通过您的账户进行的活动负责。如怀疑账户被他人未经授权使用，请立即通知 CERINS。CERINS 可暂停或终止违反本条款的账户。</p>

<h2>6. 禁止行为</h2>
<ul>
<li>未经授权访问不属于您的系统、账户或数据。</li>
<li>干扰网站运行或使网站超负荷，包括使用自动化工具。</li>
<li>使用自动化工具批量采集网站上的内容或联系信息。</li>
<li>冒充 CERINS，或以造成混淆的方式使用 CERINS 的名称、标志。</li>
</ul>

<h2>7. 指向其他网站的链接</h2>
<p>本网站含有指向其他方网站和平台的链接，例如国家机关、标准化组织、社交网络和即时通讯应用。CERINS 不控制这些网站的内容、可用性或信息处理方式，也不对此承担责任。</p>

<h2>8. 责任限制</h2>
<p>CERINS 努力保持信息准确、及时，但不保证网站始终完整、无错误或不间断运行。在法律允许的范围内，对于未经 CERINS 另行确认而使用或依赖本网站信息所产生的损失，CERINS 不承担责任。本条款不排除法律不允许排除的责任。</p>

<h2>9. 网站和条款的变更</h2>
<p>CERINS 可以变更、暂停部分或全部网站，并可更新本条款。更新日期标注于页面顶部。更新后您继续使用本网站，即视为您接受新条款。</p>

<h2>10. CERINS 的服务</h2>
<p>本条款仅适用于网站的使用。CERINS 服务的提供以报价单及所附的业务条件为准，而非以本条款为准。</p>

<h2>11. 联系方式</h2>
<p>有关本条款的问题：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>。有关个人信息的问题：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>。</p>'), meta_title = '使用条款', meta_description = '访问和使用 CERINS 网站的条款：参考信息、知识产权、账户、禁止行为和责任限制。'
  WHERE page_id = @pid AND locale = 'zh';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description)
  SELECT @t, @pid, 'ja', '利用規約', NULL, NULL, NULL, JSON_QUOTE('<p class="lead">本規約は、お客様がCERINSのウェブサイトにアクセスし、利用する際に適用されます。ご利用の前によくお読みください。</p>
<p><strong>最終更新日：</strong>2026年12月19日</p>

<h2>1. 規約への同意</h2>
<p>CERINSのウェブサイトにアクセスし、または利用することにより、お客様は本規約に同意したものとみなされます。同意されない場合は、ウェブサイトの利用を中止してください。</p>
<p>「CERINS」「当社」とは、ソウル（本社）、モスクワ、アルマトイ、タシケント、上海、グジャラート、ホーチミン市に事務所を置くCERINSグループの各社をいいます。</p>

<h2>2. 情報は参考用です</h2>
<p>ニュース、ナレッジ記事、Q&amp;A、サービス紹介などのウェブサイト上のコンテンツは、一般的な情報の提供を目的としています。記事は掲載時点の法令および規格を要約したものであり、その後の変更が反映されていない場合があります。</p>
<ul>
<li>コンテンツは法的助言ではなく、法令や規格の正式な文書に代わるものではありません。</li>
<li>判断を行う前に、所管機関が発行した原文をご確認いただくか、個別の事案についてはCERINSにご相談ください。</li>
<li>サービスの範囲、料金および実施期間は、ウェブサイトの内容ではなく、個別の見積書または契約書で定めます。</li>
</ul>

<h2>3. 知的財産権</h2>
<p>文章、画像、図表、ロゴおよび画面デザインを含め、CERINSがウェブサイト上に作成したコンテンツは、CERINSまたはCERINSに利用を許諾した者に帰属します。お客様は、出典を明記したうえで、個人的または社内での利用のために閲覧、印刷し、またはリンクを共有することができます。CERINSの書面による同意なく、複製、改変、転載し、または商業目的で利用することはできません。</p>
<p>ウェブサイトで言及している規格の著作権は、当該規格を発行した標準化機関に帰属します。ウェブサイトは規格を要約または引用するのみであり、規格の全文は提供しません。他の組織の名称、商標、認証マークおよびロゴは、それぞれの所有者に帰属します。</p>

<h2>4. お客様が送信する情報</h2>
<p>フォーム、サービス依頼または添付ファイルを送信する際、お客様は以下を約束するものとします。</p>
<ul>
<li>情報が完全かつ正確であり、他の方の個人情報を含め、お客様がその情報を提供する権限を有していること。</li>
<li>違法、侮辱的もしくは詐欺的な内容、求められていない広告、または悪意のあるコードを含むファイルを送信しないこと。</li>
<li>他者の知的財産権または営業秘密を侵害する資料を送信しないこと。</li>
</ul>
<p>お客様が送信した個人情報は、<a href="/ja/privacy-policy" rel="noopener noreferrer" target="_blank">プライバシーポリシー</a>に従って取り扱われます。</p>

<h2>5. アカウント</h2>
<p>お客様は、ログインIDとパスワードを秘密に保つ責任、およびご自身のアカウントで行われた行為についての責任を負います。アカウントの不正利用が疑われる場合は、直ちにCERINSにご連絡ください。CERINSは、本規約に違反したアカウントを一時停止または削除することがあります。</p>

<h2>6. 禁止事項</h2>
<ul>
<li>お客様に属さないシステム、アカウントまたはデータへの不正アクセス。</li>
<li>自動化ツールによるものを含め、ウェブサイトの運営を妨害し、または過大な負荷をかける行為。</li>
<li>自動化ツールを用いてウェブサイト上のコンテンツや連絡先情報を大量に収集する行為。</li>
<li>CERINSになりすます行為、または誤認を招く方法でCERINSの名称やロゴを使用する行為。</li>
</ul>

<h2>7. 他のウェブサイトへのリンク</h2>
<p>本ウェブサイトには、国の機関、標準化機関、ソーシャルネットワーク、メッセージアプリなど、他者のウェブサイトやプラットフォームへのリンクがあります。CERINSは、これらのウェブサイトの内容、利用可能性または情報の取扱いを管理しておらず、責任を負いません。</p>

<h2>8. 責任の制限</h2>
<p>CERINSは情報を正確かつ最新に保つよう努めていますが、ウェブサイトが常に完全で、誤りがなく、中断なく稼働することを保証するものではありません。法令で認められる範囲において、CERINSは、CERINSによる個別の確認なしにウェブサイト上の情報を利用し、または依拠したことにより生じた損害について責任を負いません。本規約は、法令上除外できない責任を除外するものではありません。</p>

<h2>9. ウェブサイトおよび規約の変更</h2>
<p>CERINSは、ウェブサイトの一部または全部を変更もしくは一時停止し、また本規約を更新することがあります。更新日はページの冒頭に記載します。更新後もウェブサイトを引き続き利用された場合、お客様は新しい規約に同意したものとみなされます。</p>

<h2>10. CERINSのサービス</h2>
<p>本規約はウェブサイトの利用にのみ適用されます。CERINSのサービスの提供は、本規約ではなく、見積書およびそれに付随する取引条件に従います。</p>

<h2>11. お問い合わせ</h2>
<p>本規約に関するご質問：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>。個人情報に関するご質問：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>。</p>'), '利用規約', 'CERINSウェブサイトの利用規約：参考情報、知的財産権、アカウント、禁止事項、責任の制限。' FROM DUAL
  WHERE @pid IS NOT NULL AND NOT EXISTS (SELECT 1 FROM page_translations WHERE page_id = @pid AND locale = 'ja');
UPDATE page_translations SET title = '利用規約', content = JSON_QUOTE('<p class="lead">本規約は、お客様がCERINSのウェブサイトにアクセスし、利用する際に適用されます。ご利用の前によくお読みください。</p>
<p><strong>最終更新日：</strong>2026年12月19日</p>

<h2>1. 規約への同意</h2>
<p>CERINSのウェブサイトにアクセスし、または利用することにより、お客様は本規約に同意したものとみなされます。同意されない場合は、ウェブサイトの利用を中止してください。</p>
<p>「CERINS」「当社」とは、ソウル（本社）、モスクワ、アルマトイ、タシケント、上海、グジャラート、ホーチミン市に事務所を置くCERINSグループの各社をいいます。</p>

<h2>2. 情報は参考用です</h2>
<p>ニュース、ナレッジ記事、Q&amp;A、サービス紹介などのウェブサイト上のコンテンツは、一般的な情報の提供を目的としています。記事は掲載時点の法令および規格を要約したものであり、その後の変更が反映されていない場合があります。</p>
<ul>
<li>コンテンツは法的助言ではなく、法令や規格の正式な文書に代わるものではありません。</li>
<li>判断を行う前に、所管機関が発行した原文をご確認いただくか、個別の事案についてはCERINSにご相談ください。</li>
<li>サービスの範囲、料金および実施期間は、ウェブサイトの内容ではなく、個別の見積書または契約書で定めます。</li>
</ul>

<h2>3. 知的財産権</h2>
<p>文章、画像、図表、ロゴおよび画面デザインを含め、CERINSがウェブサイト上に作成したコンテンツは、CERINSまたはCERINSに利用を許諾した者に帰属します。お客様は、出典を明記したうえで、個人的または社内での利用のために閲覧、印刷し、またはリンクを共有することができます。CERINSの書面による同意なく、複製、改変、転載し、または商業目的で利用することはできません。</p>
<p>ウェブサイトで言及している規格の著作権は、当該規格を発行した標準化機関に帰属します。ウェブサイトは規格を要約または引用するのみであり、規格の全文は提供しません。他の組織の名称、商標、認証マークおよびロゴは、それぞれの所有者に帰属します。</p>

<h2>4. お客様が送信する情報</h2>
<p>フォーム、サービス依頼または添付ファイルを送信する際、お客様は以下を約束するものとします。</p>
<ul>
<li>情報が完全かつ正確であり、他の方の個人情報を含め、お客様がその情報を提供する権限を有していること。</li>
<li>違法、侮辱的もしくは詐欺的な内容、求められていない広告、または悪意のあるコードを含むファイルを送信しないこと。</li>
<li>他者の知的財産権または営業秘密を侵害する資料を送信しないこと。</li>
</ul>
<p>お客様が送信した個人情報は、<a href="/ja/privacy-policy" rel="noopener noreferrer" target="_blank">プライバシーポリシー</a>に従って取り扱われます。</p>

<h2>5. アカウント</h2>
<p>お客様は、ログインIDとパスワードを秘密に保つ責任、およびご自身のアカウントで行われた行為についての責任を負います。アカウントの不正利用が疑われる場合は、直ちにCERINSにご連絡ください。CERINSは、本規約に違反したアカウントを一時停止または削除することがあります。</p>

<h2>6. 禁止事項</h2>
<ul>
<li>お客様に属さないシステム、アカウントまたはデータへの不正アクセス。</li>
<li>自動化ツールによるものを含め、ウェブサイトの運営を妨害し、または過大な負荷をかける行為。</li>
<li>自動化ツールを用いてウェブサイト上のコンテンツや連絡先情報を大量に収集する行為。</li>
<li>CERINSになりすます行為、または誤認を招く方法でCERINSの名称やロゴを使用する行為。</li>
</ul>

<h2>7. 他のウェブサイトへのリンク</h2>
<p>本ウェブサイトには、国の機関、標準化機関、ソーシャルネットワーク、メッセージアプリなど、他者のウェブサイトやプラットフォームへのリンクがあります。CERINSは、これらのウェブサイトの内容、利用可能性または情報の取扱いを管理しておらず、責任を負いません。</p>

<h2>8. 責任の制限</h2>
<p>CERINSは情報を正確かつ最新に保つよう努めていますが、ウェブサイトが常に完全で、誤りがなく、中断なく稼働することを保証するものではありません。法令で認められる範囲において、CERINSは、CERINSによる個別の確認なしにウェブサイト上の情報を利用し、または依拠したことにより生じた損害について責任を負いません。本規約は、法令上除外できない責任を除外するものではありません。</p>

<h2>9. ウェブサイトおよび規約の変更</h2>
<p>CERINSは、ウェブサイトの一部または全部を変更もしくは一時停止し、また本規約を更新することがあります。更新日はページの冒頭に記載します。更新後もウェブサイトを引き続き利用された場合、お客様は新しい規約に同意したものとみなされます。</p>

<h2>10. CERINSのサービス</h2>
<p>本規約はウェブサイトの利用にのみ適用されます。CERINSのサービスの提供は、本規約ではなく、見積書およびそれに付随する取引条件に従います。</p>

<h2>11. お問い合わせ</h2>
<p>本規約に関するご質問：<a href="mailto:inquiry@cerins.net" rel="noopener noreferrer" target="_blank">inquiry@cerins.net</a>。個人情報に関するご質問：<a href="mailto:compliance@cerins.net" rel="noopener noreferrer" target="_blank">compliance@cerins.net</a>。</p>'), meta_title = '利用規約', meta_description = 'CERINSウェブサイトの利用規約：参考情報、知的財産権、アカウント、禁止事項、責任の制限。'
  WHERE page_id = @pid AND locale = 'ja';

SELECT p.slug, COUNT(pt.id) AS so_ngon_ngu FROM pages p LEFT JOIN page_translations pt ON pt.page_id = p.id WHERE p.slug IN ('privacy-policy', 'terms-of-use') GROUP BY p.slug;
