-- 0123: TR CU / GOST R / GOST K: noi dung viet lai theo van ban goc (Brian chot 07-08/12/2026), 7 ngon ngu,
--   luu do kieu moi (steps zigzag / stair / orbit), so cong nhan chinh thuc (RU RA.RU.11NK31, KZ KZ.O.02.E1097 / KZ.T.04.E1118).
--   Nguon: db/content/cert-<slug>-<ngon ngu>.html. Sao luu: bk_0123_page_translations. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0123_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('russia-trcu','russia-gost-r','kazakhstan-gost-k');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TR CU는 관세동맹(현 유라시아경제연합)의 공통 기술규정입니다. TR CU 적용 대상 제품은 5개 회원국(러시아, 벨라루스, 카자흐스탄, 아르메니아, 키르기스스탄)에서 유통하기 전에 EAC 인증서 또는 적합성 선언이 필요합니다.</p>
<h2>TR CU 인증과 EAC 마크란?</h2>
<p>유라시아경제연합 조약은 2014년 5월 29일 아스타나에서 서명되어 2015년 1월 1일 발효되었습니다. 아르메니아는 2015년 1월 2일, 키르기스스탄은 2015년 8월 12일부터 회원국입니다. 관세동맹 체제에서 채택된 기술규정(TR CU 표기)은 연합 전역에서 계속 적용됩니다.</p>
<p>한 회원국에서 발급된 EAC 인증서 또는 적합성 선언은 5개 회원국 모두에서 유효합니다. 제품이 인증을 받거나 적합성 선언이 등록되면 단일 유통 마크인 EAC 마크를 표시합니다(관세동맹위원회 2011년 7월 15일 결정 제711호). EAC 마크는 각 제품, 포장 또는 동봉 서류에 표시하며, 인증서에는 인쇄되지 않습니다.</p>
<h2>EAC 인증 대상 제품</h2>
<p>공통 의무 요건 적용 대상 단일 제품 목록은 관세동맹위원회 2011년 1월 28일 결정 제526호로 채택되었습니다. 각 TR CU 규정은 인증서가 필요한 제품과 적합성 선언만 필요한 제품을 구분해 정하고 있습니다. 기계·설비에 자주 적용되는 규정은 다음과 같습니다.</p>
<table class="tbl-nb">
<thead><tr><th>규정</th><th>적용 범위</th><th>시행일</th></tr></thead>
<tbody>
<tr><td>TR CU 004/2011</td><td>저전압 설비의 안전</td><td>2013년 2월 15일</td></tr>
<tr><td>TR CU 010/2011</td><td>기계 및 설비의 안전</td><td>2013년 2월 15일</td></tr>
<tr><td>TR CU 012/2011</td><td>폭발 위험 환경용 설비의 안전</td><td>2013년 2월 15일</td></tr>
<tr><td>TR CU 016/2011</td><td>가스 연료 사용 기기의 안전</td><td>2013년 2월 15일</td></tr>
<tr><td>TR CU 020/2011</td><td>기술 제품의 전자기 적합성</td><td>2013년 2월 15일</td></tr>
<tr><td>TR CU 032/2013</td><td>과압 상태에서 작동하는 설비의 안전</td><td>2014년 2월 1일</td></tr>
</tbody>
</table>
<p>어떤 TR CU 규정에도 해당하지 않는 제품도 국가 인증이 필요할 수 있습니다. 예: <a href="/certification/russia/russia-gost-r">러시아 GOST R</a>, <a href="/certification/kazakhstan/kazakhstan-gost-k">카자흐스탄 GOST K</a>.</p>
<h2>인증서인가, 적합성 선언인가?</h2>
<p>유라시아경제위원회 이사회 2018년 4월 18일 결정 제44호는 표준 적합성 평가 체계로 인증 체계 9종과 선언 체계 6종을 규정하고 있습니다.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>적합성 인증서</th><th>적합성 선언</th></tr></thead>
<tbody>
<tr><td>확인 주체</td><td>인정 인증기관이 인증서 발급</td><td>신청인이 시험 결과를 바탕으로 적합성을 선언하고, 선언을 등록</td></tr>
<tr><td>양산 제품</td><td>최대 5년(규정에 달리 정한 경우 제외)</td><td>최대 5년(규정에 달리 정한 경우 제외)</td></tr>
<tr><td>로트</td><td>기간 제한 없음, 명시된 로트에만 적용</td><td>기간 제한 없음, 명시된 로트에만 적용</td></tr>
<tr><td>신청인</td><td colspan="2">양산 제품: 제조사 또는 제조사가 위임한 자. 로트 또는 단일 제품: 판매자 또는 수입자도 신청할 수 있습니다. 신청인은 회원국에 등록된 자여야 합니다.</td></tr>
</tbody>
</table>
<p>모든 인증서와 적합성 선언은 연합의 통합 등록부에 등재되므로 조회할 수 있습니다.</p>
<h2>EAC 인증 절차</h2>
<ol class="steps zigzag">
<li><span class="n">1</span><b>적용 규정 확인</b><small>적용 TR CU, 인증서 또는 선언, 적합한 체계</small></li>
<li><span class="n">2</span><b>기술문서</b><small>도면, 매뉴얼, 위험성 평가, 적용 표준 목록</small></li>
<li><span class="n">3</span><b>시험</b><small>인정 시험소에서 시료 시험, 체계에 따라 생산 평가</small></li>
<li><span class="n">4</span><b>발급 및 등록</b><small>인증서 발급 또는 선언을 통합 등록부에 등록</small></li>
<li class="hl"><span class="n">5</span><b>EAC 마크 표시</b><small>제품, 포장 또는 동봉 서류에 표시</small></li>
</ol>
<p>CERINS는 러시아(인정 번호 RA.RU.11НК31, TR CU 010/2011 및 TR CU 032/2013)와 카자흐스탄(인정 번호 KZ.O.02.E1097, TR CU 004/2011, 010/2011, 016/2011, 020/2011, 032/2013 및 TR EAEU 037/2016)에 인정 인증기관을, 알마티에 인정 시험소(인정 번호 KZ.T.04.E1118)를 보유하고 있습니다.</p>')
 WHERE p.template = 'certification' AND p.slug = 'russia-trcu' AND pt.locale = 'ko';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'en', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-trcu' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'en');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TR CU are the common technical regulations of the Customs Union, now the Eurasian Economic Union. A product covered by a TR CU regulation needs an EAC certificate or declaration of conformity before it can be placed on the market in the 5 member states: Russia, Belarus, Kazakhstan, Armenia and Kyrgyzstan.</p>
<h2>What Are TR CU Certification and the EAC Mark?</h2>
<p>The Treaty on the Eurasian Economic Union was signed on 29/05/2014 in Astana and entered into force on 01/01/2015. Armenia has been a member since 02/01/2015 and Kyrgyzstan since 12/08/2015. The technical regulations adopted under the Customs Union (marked TR CU) continue to apply across the union.</p>
<p>An EAC certificate or declaration of conformity issued in one member state is valid in all 5. Once the product is certified or the declaration is registered, it carries the single EAC circulation mark (Customs Union Commission Decision No. 711 of 15/07/2011). The EAC mark is placed on each product, on the packaging or in the accompanying documents; it is not printed on the certificate.</p>
<h2>Which Products Need EAC Certification?</h2>
<p>The single list of products subject to common mandatory requirements was adopted by Customs Union Commission Decision No. 526 of 28/01/2011. Each TR CU regulation states which products need a certificate and which only need a declaration of conformity. Regulations often met for machinery and equipment:</p>
<table class="tbl-nb">
<thead><tr><th>Regulation</th><th>Scope</th><th>Applies from</th></tr></thead>
<tbody>
<tr><td>TR CU 004/2011</td><td>Safety of low-voltage equipment</td><td>15/02/2013</td></tr>
<tr><td>TR CU 010/2011</td><td>Safety of machinery and equipment</td><td>15/02/2013</td></tr>
<tr><td>TR CU 012/2011</td><td>Safety of equipment for explosive atmospheres</td><td>15/02/2013</td></tr>
<tr><td>TR CU 016/2011</td><td>Safety of gas-fuelled appliances</td><td>15/02/2013</td></tr>
<tr><td>TR CU 020/2011</td><td>Electromagnetic compatibility of technical products</td><td>15/02/2013</td></tr>
<tr><td>TR CU 032/2013</td><td>Safety of equipment operating under excess pressure</td><td>01/02/2014</td></tr>
</tbody>
</table>
<p>Products not covered by any TR CU regulation may still need national certification, for example <a href="/en/certification/russia/russia-gost-r">GOST-R in Russia</a> or <a href="/en/certification/kazakhstan/kazakhstan-gost-k">GOST-K in Kazakhstan</a>.</p>
<h2>Certificate or Declaration of Conformity?</h2>
<p>Eurasian Economic Commission Council Decision No. 44 of 18/04/2018 sets out the typical conformity assessment schemes: 9 certification schemes and 6 declaration schemes.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>Certificate of conformity</th><th>Declaration of conformity</th></tr></thead>
<tbody>
<tr><td>Who confirms</td><td>An accredited certification body issues the certificate</td><td>The applicant declares conformity based on test results; the declaration is registered</td></tr>
<tr><td>Serial production</td><td>Up to 5 years, unless the regulation states otherwise</td><td>Up to 5 years, unless the regulation states otherwise</td></tr>
<tr><td>Batch</td><td>No fixed term; covers only the stated batch</td><td>No fixed term; covers only the stated batch</td></tr>
<tr><td>Applicant</td><td colspan="2">Serial production: the manufacturer or a person authorised by the manufacturer. Batch or single item: the seller or importer may also apply. The applicant must be registered in a member state.</td></tr>
</tbody>
</table>
<p>All certificates and declarations are entered in the union\'s single register, so they can be checked.</p>
<h2>EAC Certification Process</h2>
<ol class="steps zigzag">
<li><span class="n">1</span><b>Identify the Regulation</b><small>Applicable TR CU, certificate or declaration, suitable scheme</small></li>
<li><span class="n">2</span><b>Technical File</b><small>Drawings, manuals, risk assessment, list of standards</small></li>
<li><span class="n">3</span><b>Testing</b><small>Sample tests in an accredited laboratory; production assessment if the scheme requires it</small></li>
<li><span class="n">4</span><b>Issue and Register</b><small>Certificate issued or declaration registered in the single register</small></li>
<li class="hl"><span class="n">5</span><b>Apply the EAC Mark</b><small>On the product, packaging or accompanying documents</small></li>
</ol>
<p>CERINS has accredited certification bodies in Russia (accreditation No. RA.RU.11НК31, for TR CU 010/2011 and TR CU 032/2013) and in Kazakhstan (accreditation No. KZ.O.02.E1097, for TR CU 004/2011, 010/2011, 016/2011, 020/2011, 032/2013 and TR EAEU 037/2016), and an accredited testing laboratory in Almaty (accreditation No. KZ.T.04.E1118).</p>')
 WHERE p.template = 'certification' AND p.slug = 'russia-trcu' AND pt.locale = 'en';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'vi', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-trcu' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'vi');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TR CU là các quy chuẩn kỹ thuật chung của Liên minh Hải quan, nay là Liên minh Kinh tế Á-Âu. Sản phẩm thuộc phạm vi một quy chuẩn TR CU phải có chứng nhận hoặc tuyên bố hợp chuẩn EAC trước khi lưu thông tại 5 nước thành viên: Nga, Belarus, Kazakhstan, Armenia và Kyrgyzstan.</p>
<h2>Chứng Nhận TR CU Và Dấu EAC Là Gì?</h2>
<p>Hiệp ước về Liên minh Kinh tế Á-Âu ký ngày 29/05/2014 tại Astana, có hiệu lực từ 01/01/2015. Armenia là thành viên từ 02/01/2015, Kyrgyzstan từ 12/08/2015. Các quy chuẩn kỹ thuật ban hành từ thời Liên minh Hải quan (ký hiệu TR CU) tiếp tục áp dụng chung cho cả liên minh.</p>
<p>Một chứng nhận hoặc tuyên bố hợp chuẩn EAC cấp tại một nước thành viên có giá trị tại cả 5 nước. Sau khi được chứng nhận hoặc đăng ký tuyên bố, sản phẩm được gắn dấu lưu thông thống nhất EAC (Quyết định số 711 ngày 15/07/2011 của Ủy ban Liên minh Hải quan). Dấu EAC được gắn trên từng sản phẩm, trên bao bì hoặc trên tài liệu kèm theo, không in trên giấy chứng nhận.</p>
<h2>Sản Phẩm Nào Phải Có Chứng Nhận EAC?</h2>
<p>Danh mục sản phẩm áp dụng yêu cầu bắt buộc chung được ban hành theo Quyết định số 526 ngày 28/01/2011 của Ủy ban Liên minh Hải quan. Mỗi quy chuẩn TR CU quy định cụ thể sản phẩm nào phải có chứng nhận, sản phẩm nào chỉ cần tuyên bố hợp chuẩn. Một số quy chuẩn thường gặp với máy móc, thiết bị:</p>
<table class="tbl-nb">
<thead><tr><th>Quy chuẩn</th><th>Đối tượng</th><th>Áp dụng từ</th></tr></thead>
<tbody>
<tr><td>TR CU 004/2011</td><td>An toàn thiết bị điện hạ áp</td><td>15/02/2013</td></tr>
<tr><td>TR CU 010/2011</td><td>An toàn máy và thiết bị</td><td>15/02/2013</td></tr>
<tr><td>TR CU 012/2011</td><td>An toàn thiết bị dùng trong môi trường dễ nổ</td><td>15/02/2013</td></tr>
<tr><td>TR CU 016/2011</td><td>An toàn thiết bị dùng nhiên liệu khí</td><td>15/02/2013</td></tr>
<tr><td>TR CU 020/2011</td><td>Tương thích điện từ của sản phẩm kỹ thuật</td><td>15/02/2013</td></tr>
<tr><td>TR CU 032/2013</td><td>An toàn thiết bị làm việc dưới áp suất dư</td><td>01/02/2014</td></tr>
</tbody>
</table>
<p>Sản phẩm chưa thuộc quy chuẩn TR CU nào vẫn có thể phải chứng nhận theo quy định quốc gia, ví dụ <a href="/vi/certification/russia/russia-gost-r">GOST-R tại Nga</a> hoặc <a href="/vi/certification/kazakhstan/kazakhstan-gost-k">GOST-K tại Kazakhstan</a>.</p>
<h2>Chứng Nhận Hay Tuyên Bố Hợp Chuẩn?</h2>
<p>Quyết định số 44 ngày 18/04/2018 của Hội đồng Ủy ban Kinh tế Á-Âu quy định các sơ đồ đánh giá sự phù hợp điển hình: 9 sơ đồ chứng nhận và 6 sơ đồ tuyên bố.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>Chứng nhận hợp chuẩn</th><th>Tuyên bố hợp chuẩn</th></tr></thead>
<tbody>
<tr><td>Ai xác nhận</td><td>Tổ chức chứng nhận được công nhận cấp giấy chứng nhận</td><td>Người nộp đơn tự tuyên bố, dựa trên kết quả thử nghiệm; tuyên bố được đăng ký</td></tr>
<tr><td>Sản xuất hàng loạt</td><td>Tối đa 5 năm, trừ khi quy chuẩn quy định khác</td><td>Tối đa 5 năm, trừ khi quy chuẩn quy định khác</td></tr>
<tr><td>Lô hàng</td><td>Không ấn định thời hạn, chỉ áp dụng cho lô hàng đã ghi</td><td>Không ấn định thời hạn, chỉ áp dụng cho lô hàng đã ghi</td></tr>
<tr><td>Người nộp đơn</td><td colspan="2">Sản xuất hàng loạt: nhà sản xuất hoặc người được nhà sản xuất ủy quyền. Lô hàng hoặc từng sản phẩm: có thể là người bán hoặc nhà nhập khẩu. Người nộp đơn phải đăng ký tại một nước thành viên.</td></tr>
</tbody>
</table>
<p>Mọi giấy chứng nhận và tuyên bố hợp chuẩn đều được ghi vào sổ đăng ký thống nhất của liên minh, nên có thể tra cứu.</p>
<h2>Quy Trình Chứng Nhận EAC</h2>
<ol class="steps zigzag">
<li><span class="n">1</span><b>Xác Định Quy Chuẩn</b><small>Quy chuẩn TR CU áp dụng, chứng nhận hay tuyên bố, sơ đồ phù hợp</small></li>
<li><span class="n">2</span><b>Hồ Sơ Kỹ Thuật</b><small>Bản vẽ, hướng dẫn sử dụng, đánh giá rủi ro, danh mục tiêu chuẩn</small></li>
<li><span class="n">3</span><b>Thử Nghiệm</b><small>Thử mẫu tại phòng thử nghiệm được công nhận; đánh giá sản xuất nếu sơ đồ yêu cầu</small></li>
<li><span class="n">4</span><b>Cấp Và Đăng Ký</b><small>Cấp chứng nhận hoặc đăng ký tuyên bố vào sổ đăng ký thống nhất</small></li>
<li class="hl"><span class="n">5</span><b>Gắn Dấu EAC</b><small>Trên sản phẩm, bao bì hoặc tài liệu kèm theo</small></li>
</ol>
<p>CERINS có tổ chức chứng nhận được công nhận tại Nga (số công nhận RA.RU.11НК31, cho TR CU 010/2011 và TR CU 032/2013) và tại Kazakhstan (số công nhận KZ.O.02.E1097, cho TR CU 004/2011, 010/2011, 016/2011, 020/2011, 032/2013 và TR EAEU 037/2016), cùng phòng thử nghiệm được công nhận tại Almaty (số công nhận KZ.T.04.E1118).</p>')
 WHERE p.template = 'certification' AND p.slug = 'russia-trcu' AND pt.locale = 'vi';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ru', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-trcu' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ru');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">ТР ТС — единые технические регламенты Таможенного союза, ныне Евразийского экономического союза. Продукция, на которую распространяется регламент ТР ТС, должна иметь сертификат или декларацию о соответствии EAC до выпуска в обращение в 5 государствах-членах: России, Беларуси, Казахстане, Армении и Кыргызстане.</p>
<h2>Что такое сертификация ТР ТС и знак EAC?</h2>
<p>Договор о Евразийском экономическом союзе подписан 29.05.2014 в Астане и вступил в силу 01.01.2015. Армения является членом с 02.01.2015, Кыргызстан — с 12.08.2015. Технические регламенты, принятые в рамках Таможенного союза (с обозначением ТР ТС), продолжают действовать на всей территории Союза.</p>
<p>Сертификат или декларация о соответствии EAC, оформленные в одном государстве-члене, действуют во всех 5. После сертификации продукции или регистрации декларации продукция маркируется единым знаком обращения продукции на рынке ЕАЭС (Решение Комиссии Таможенного союза № 711 от 15.07.2011). Знак EAC наносится на каждое изделие, на упаковку или в сопроводительные документы; на сертификате он не печатается.</p>
<h2>Какая продукция подлежит сертификации EAC?</h2>
<p>Единый перечень продукции, в отношении которой устанавливаются обязательные требования, утверждён Решением Комиссии Таможенного союза № 526 от 28.01.2011. В каждом регламенте ТР ТС указано, какая продукция подлежит сертификации, а какая — только декларированию соответствия. Регламенты, часто применяемые к машинам и оборудованию:</p>
<table class="tbl-nb">
<thead><tr><th>Регламент</th><th>Область применения</th><th>Действует с</th></tr></thead>
<tbody>
<tr><td>ТР ТС 004/2011</td><td>«О безопасности низковольтного оборудования»</td><td>15.02.2013</td></tr>
<tr><td>ТР ТС 010/2011</td><td>«О безопасности машин и оборудования»</td><td>15.02.2013</td></tr>
<tr><td>ТР ТС 012/2011</td><td>«О безопасности оборудования для работы во взрывоопасных средах»</td><td>15.02.2013</td></tr>
<tr><td>ТР ТС 016/2011</td><td>«О безопасности аппаратов, работающих на газообразном топливе»</td><td>15.02.2013</td></tr>
<tr><td>ТР ТС 020/2011</td><td>«Электромагнитная совместимость технических средств»</td><td>15.02.2013</td></tr>
<tr><td>ТР ТС 032/2013</td><td>«О безопасности оборудования, работающего под избыточным давлением»</td><td>01.02.2014</td></tr>
</tbody>
</table>
<p>Продукция, на которую не распространяется ни один регламент ТР ТС, может подлежать национальной сертификации, например <a href="/ru/certification/russia/russia-gost-r">ГОСТ Р в России</a> или <a href="/ru/certification/kazakhstan/kazakhstan-gost-k">ГОСТ К в Казахстане</a>.</p>
<h2>Сертификат или декларация о соответствии?</h2>
<p>Решение Совета ЕЭК № 44 от 18.04.2018 устанавливает типовые схемы оценки соответствия: 9 схем сертификации и 6 схем декларирования.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>Сертификат соответствия</th><th>Декларация о соответствии</th></tr></thead>
<tbody>
<tr><td>Кто подтверждает</td><td>Сертификат выдаёт аккредитованный орган по сертификации</td><td>Заявитель декларирует соответствие на основании результатов испытаний; декларация подлежит регистрации</td></tr>
<tr><td>Серийное производство</td><td>До 5 лет, если регламентом не установлено иное</td><td>До 5 лет, если регламентом не установлено иное</td></tr>
<tr><td>Партия</td><td>Без установленного срока; распространяется только на указанную партию</td><td>Без установленного срока; распространяется только на указанную партию</td></tr>
<tr><td>Заявитель</td><td colspan="2">Серийное производство: изготовитель или уполномоченное изготовителем лицо. Партия или единичное изделие: заявителем может быть также продавец или импортёр. Заявитель должен быть зарегистрирован в государстве-члене.</td></tr>
</tbody>
</table>
<p>Все сертификаты и декларации вносятся в единый реестр Союза, поэтому их можно проверить.</p>
<h2>Процесс сертификации EAC</h2>
<ol class="steps zigzag">
<li><span class="n">1</span><b>Определение регламента</b><small>Применимый ТР ТС, сертификат или декларация, подходящая схема</small></li>
<li><span class="n">2</span><b>Техническая документация</b><small>Чертежи, руководства, оценка рисков, перечень стандартов</small></li>
<li><span class="n">3</span><b>Испытания</b><small>Испытания образцов в аккредитованной лаборатории; анализ производства, если требует схема</small></li>
<li><span class="n">4</span><b>Выдача и регистрация</b><small>Выдача сертификата или регистрация декларации в едином реестре</small></li>
<li class="hl"><span class="n">5</span><b>Нанесение знака EAC</b><small>На изделие, упаковку или в сопроводительные документы</small></li>
</ol>
<p>CERINS имеет аккредитованные органы по сертификации в России (аттестат аккредитации № RA.RU.11НК31, по ТР ТС 010/2011 и ТР ТС 032/2013) и в Казахстане (аттестат аккредитации № KZ.O.02.E1097, по ТР ТС 004/2011, 010/2011, 016/2011, 020/2011, 032/2013 и ТР ЕАЭС 037/2016), а также аккредитованную испытательную лабораторию в Алматы (аттестат аккредитации № KZ.T.04.E1118).</p>')
 WHERE p.template = 'certification' AND p.slug = 'russia-trcu' AND pt.locale = 'ru';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'kk', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-trcu' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'kk');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">КО ТР – Кеден одағының, қазіргі Еуразиялық экономикалық одақтың ортақ техникалық регламенттері. КО ТР регламентіне жататын өнім одаққа мүше 5 мемлекетте – Ресей, Беларусь, Қазақстан, Армения және Қырғызстанда – нарыққа шығарылмас бұрын EAC сәйкестік сертификатын немесе сәйкестік туралы декларацияны алуы тиіс.</p>
<h2>КО ТР сертификаттауы және EAC таңбасы дегеніміз не?</h2>
<p>Еуразиялық экономикалық одақ туралы шартқа 29.05.2014 Астанада қол қойылып, ол 01.01.2015 күшіне енді. Армения 02.01.2015 бастап, Қырғызстан 12.08.2015 бастап мүше. Кеден одағы шеңберінде қабылданған техникалық регламенттер (КО ТР деп белгіленген) бүкіл одақта қолданылуын жалғастыруда.</p>
<p>Бір мүше мемлекетте берілген EAC сәйкестік сертификаты немесе сәйкестік туралы декларация барлық 5 мемлекетте жарамды. Өнім сертификатталғаннан немесе декларация тіркелгеннен кейін оған өнімнің нарықта айналысының бірыңғай EAC белгісі қойылады (Кеден одағы Комиссиясының 15.07.2011 № 711 шешімі). EAC таңбасы әрбір өнімге, қаптамаға немесе ілеспе құжаттарға қойылады; ол сертификатқа басылмайды.</p>
<h2>Қандай өнімдерге EAC сертификаттауы қажет?</h2>
<p>Міндетті талаптар белгіленетін өнімдердің бірыңғай тізбесі Кеден одағы Комиссиясының 28.01.2011 № 526 шешімімен бекітілген. Әрбір КО ТР регламенті қай өнімдерге сертификат, қайсысына тек сәйкестік туралы декларация қажет екенін белгілейді. Машиналар мен жабдықтар үшін жиі кездесетін регламенттер:</p>
<table class="tbl-nb">
<thead><tr><th>Регламент</th><th>Қолданылу аясы</th><th>Қолданылу басталған күн</th></tr></thead>
<tbody>
<tr><td>КО ТР 004/2011</td><td>Төмен вольтты жабдықтың қауіпсіздігі</td><td>15.02.2013</td></tr>
<tr><td>КО ТР 010/2011</td><td>Машиналар мен жабдықтардың қауіпсіздігі</td><td>15.02.2013</td></tr>
<tr><td>КО ТР 012/2011</td><td>Жарылыс қаупі бар ортада жұмыс істеуге арналған жабдықтың қауіпсіздігі</td><td>15.02.2013</td></tr>
<tr><td>КО ТР 016/2011</td><td>Газ отынымен жұмыс істейтін аппараттардың қауіпсіздігі</td><td>15.02.2013</td></tr>
<tr><td>КО ТР 020/2011</td><td>Техникалық құралдардың электромагниттік үйлесімділігі</td><td>15.02.2013</td></tr>
<tr><td>КО ТР 032/2013</td><td>Артық қысыммен жұмыс істейтін жабдықтың қауіпсіздігі</td><td>01.02.2014</td></tr>
</tbody>
</table>
<p>Ешбір КО ТР регламентіне жатпайтын өнімдерге ұлттық сертификаттау қажет болуы мүмкін, мысалы, <a href="/kk/certification/russia/russia-gost-r">Ресейде ГОСТ Р</a> немесе <a href="/kk/certification/kazakhstan/kazakhstan-gost-k">Қазақстанда ГОСТ К</a>.</p>
<h2>Сертификат па, әлде сәйкестік туралы декларация ма?</h2>
<p>Еуразиялық экономикалық комиссия Кеңесінің 18.04.2018 № 44 шешімі сәйкестікті бағалаудың үлгілік схемаларын белгілейді: сертификаттаудың 9 схемасы және декларациялаудың 6 схемасы.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>Сәйкестік сертификаты</th><th>Сәйкестік туралы декларация</th></tr></thead>
<tbody>
<tr><td>Кім растайды</td><td>Сертификатты аккредиттелген сертификаттау жөніндегі орган береді</td><td>Өтініш беруші сынақ нәтижелері негізінде сәйкестікті мәлімдейді; декларация тіркеледі</td></tr>
<tr><td>Сериялық өндіріс</td><td>Регламентте өзгеше көзделмесе, 5 жылға дейін</td><td>Регламентте өзгеше көзделмесе, 5 жылға дейін</td></tr>
<tr><td>Партия</td><td>Мерзімі белгіленбейді; тек көрсетілген партияға қолданылады</td><td>Мерзімі белгіленбейді; тек көрсетілген партияға қолданылады</td></tr>
<tr><td>Өтініш беруші</td><td colspan="2">Сериялық өндіріс: дайындаушы немесе дайындаушы уәкілеттік берген тұлға. Партия немесе бірлі-жарым бұйым: сатушы немесе импорттаушы да өтініш бере алады. Өтініш беруші мүше мемлекетте тіркелген болуы тиіс.</td></tr>
</tbody>
</table>
<p>Барлық сертификаттар мен декларациялар одақтың бірыңғай тізіліміне енгізіледі, сондықтан оларды тексеруге болады.</p>
<h2>EAC сертификаттау процесі</h2>
<ol class="steps zigzag">
<li><span class="n">1</span><b>Регламентті анықтау</b><small>Қолданылатын КО ТР, сертификат немесе декларация, тиісті схема</small></li>
<li><span class="n">2</span><b>Техникалық құжаттама</b><small>Сызбалар, нұсқаулықтар, тәуекелді бағалау, стандарттар тізбесі</small></li>
<li><span class="n">3</span><b>Сынақтар</b><small>Аккредиттелген зертханада үлгілерді сынау; схема талап етсе, өндірісті бағалау</small></li>
<li><span class="n">4</span><b>Беру және тіркеу</b><small>Сертификат беріледі немесе декларация бірыңғай тізілімге тіркеледі</small></li>
<li class="hl"><span class="n">5</span><b>EAC таңбасын қою</b><small>Өнімге, қаптамаға немесе ілеспе құжаттарға</small></li>
</ol>
<p>CERINS-тің Ресейде (аккредиттеу аттестаты № RA.RU.11НК31, КО ТР 010/2011 және КО ТР 032/2013 бойынша) және Қазақстанда (аккредиттеу аттестаты № KZ.O.02.E1097, КО ТР 004/2011, 010/2011, 016/2011, 020/2011, 032/2013 және ЕАЭО ТР 037/2016 бойынша) аккредиттелген сертификаттау жөніндегі органдары, сондай-ақ Алматыда аккредиттелген сынақ зертханасы (аккредиттеу аттестаты № KZ.T.04.E1118) бар.</p>')
 WHERE p.template = 'certification' AND p.slug = 'russia-trcu' AND pt.locale = 'kk';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'zh', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-trcu' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'zh');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TR CU是海关联盟（现欧亚经济联盟）的统一技术法规。属于TR CU法规范围的产品，须先取得EAC合格证书或符合性声明，方可在5个成员国投放市场：俄罗斯、白俄罗斯、哈萨克斯坦、亚美尼亚和吉尔吉斯斯坦。</p>
<h2>什么是TR CU认证和EAC标志？</h2>
<p>《欧亚经济联盟条约》于2014年5月29日在阿斯塔纳签署，2015年1月1日生效。亚美尼亚自2015年1月2日起成为成员国，吉尔吉斯斯坦自2015年8月12日起成为成员国。海关联盟框架下通过的技术法规（标为TR CU）继续在整个联盟内适用。</p>
<p>在一个成员国颁发的EAC合格证书或符合性声明在全部5个成员国均有效。产品取得证书或声明完成注册后，须加贴统一的EAC流通标志（海关联盟委员会2011年7月15日第711号决定）。EAC标志加贴在每件产品、包装或随附文件上，不印在证书上。</p>
<h2>哪些产品需要EAC认证？</h2>
<p>适用统一强制性要求的产品统一清单由海关联盟委员会2011年1月28日第526号决定通过。每项TR CU法规都规定了哪些产品须取得证书、哪些产品只需符合性声明。机械设备常涉及的法规：</p>
<table class="tbl-nb">
<thead><tr><th>法规</th><th>范围</th><th>适用日期</th></tr></thead>
<tbody>
<tr><td>TR CU 004/2011</td><td>低压设备安全</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 010/2011</td><td>机械设备安全</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 012/2011</td><td>爆炸性环境用设备安全</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 016/2011</td><td>燃气用具安全</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 020/2011</td><td>技术产品电磁兼容性</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 032/2013</td><td>承压设备安全</td><td>2014年2月1日</td></tr>
</tbody>
</table>
<p>不属于任何TR CU法规范围的产品仍可能需要国家认证，例如<a href="/zh/certification/russia/russia-gost-r">俄罗斯GOST-R</a>或<a href="/zh/certification/kazakhstan/kazakhstan-gost-k">哈萨克斯坦GOST-K</a>。</p>
<h2>合格证书还是符合性声明？</h2>
<p>欧亚经济委员会理事会2018年4月18日第44号决定规定了典型合格评定模式：9种认证模式和6种声明模式。</p>
<table class="tbl-nb">
<thead><tr><th></th><th>合格证书</th><th>符合性声明</th></tr></thead>
<tbody>
<tr><td>确认方</td><td>由认可认证机构颁发证书</td><td>申请人根据检测结果声明符合性，声明须注册</td></tr>
<tr><td>批量生产</td><td>最长5年，法规另有规定的除外</td><td>最长5年，法规另有规定的除外</td></tr>
<tr><td>单批</td><td>无固定期限，仅涵盖所申报批次</td><td>无固定期限，仅涵盖所申报批次</td></tr>
<tr><td>申请人</td><td colspan="2">批量生产：制造商或制造商授权人。单批或单件：销售商或进口商也可申请。申请人须在成员国注册。</td></tr>
</tbody>
</table>
<p>所有证书和声明均录入联盟统一登记册，可供查询。</p>
<h2>EAC认证流程</h2>
<ol class="steps zigzag">
<li><span class="n">1</span><b>确定法规</b><small>适用的TR CU、证书或声明、合适的模式</small></li>
<li><span class="n">2</span><b>技术文件</b><small>图纸、说明书、风险评估、标准清单</small></li>
<li><span class="n">3</span><b>检测</b><small>在认可实验室进行样品检测；模式要求时进行生产评估</small></li>
<li><span class="n">4</span><b>颁发与注册</b><small>颁发证书或在统一登记册中注册声明</small></li>
<li class="hl"><span class="n">5</span><b>加贴EAC标志</b><small>加贴在产品、包装或随附文件上</small></li>
</ol>
<p>CERINS在俄罗斯（认可证书编号RA.RU.11НК31，适用于TR CU 010/2011和TR CU 032/2013）和哈萨克斯坦（认可证书编号KZ.O.02.E1097，适用于TR CU 004/2011、010/2011、016/2011、020/2011、032/2013和TR EAEU 037/2016）设有认可认证机构，并在阿拉木图设有认可检测实验室（认可证书编号KZ.T.04.E1118）。</p>')
 WHERE p.template = 'certification' AND p.slug = 'russia-trcu' AND pt.locale = 'zh';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ja', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-trcu' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ja');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TR CUは関税同盟（現ユーラシア経済連合）の共通技術規則です。TR CU規則の対象製品は、5つの加盟国（ロシア、ベラルーシ、カザフスタン、アルメニア、キルギス）の市場に投入する前に、EAC適合証明書または適合宣言が必要です。</p>
<h2>TR CU認証とEACマークとは？</h2>
<p>ユーラシア経済連合条約は2014年5月29日にアスタナで署名され、2015年1月1日に発効しました。アルメニアは2015年1月2日から、キルギスは2015年8月12日から加盟国です。関税同盟の枠組みで採択された技術規則（TR CUと表記）は、引き続き連合全域で適用されます。</p>
<p>1つの加盟国で発行されたEAC適合証明書または適合宣言は、5か国すべてで有効です。製品が認証されるか適合宣言が登録されると、統一流通マークであるEACマークが付されます（関税同盟委員会決定第711号、2011年7月15日）。EACマークは各製品、包装または添付書類に表示され、証明書には印刷されません。</p>
<h2>EAC認証が必要な製品は？</h2>
<p>共通の強制要求事項の対象となる製品の統一リストは、関税同盟委員会決定第526号（2011年1月28日）により採択されました。各TR CU規則は、どの製品に適合証明書が必要で、どの製品は適合宣言のみでよいかを定めています。機械・設備でよく該当する規則：</p>
<table class="tbl-nb">
<thead><tr><th>規則</th><th>対象範囲</th><th>適用開始日</th></tr></thead>
<tbody>
<tr><td>TR CU 004/2011</td><td>低電圧機器の安全性</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 010/2011</td><td>機械・設備の安全性</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 012/2011</td><td>爆発性雰囲気で使用する機器の安全性</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 016/2011</td><td>ガス燃料機器の安全性</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 020/2011</td><td>技術製品の電磁両立性</td><td>2013年2月15日</td></tr>
<tr><td>TR CU 032/2013</td><td>過剰圧力下で作動する設備の安全性</td><td>2014年2月1日</td></tr>
</tbody>
</table>
<p>どのTR CU規則の対象にもならない製品でも、国家認証が必要な場合があります。例：<a href="/ja/certification/russia/russia-gost-r">ロシアのGOST R</a>、<a href="/ja/certification/kazakhstan/kazakhstan-gost-k">カザフスタンのGOST K</a>。</p>
<h2>適合証明書か適合宣言か？</h2>
<p>ユーラシア経済委員会評議会決定第44号（2018年4月18日）は、典型的な適合性評価スキームとして、認証スキーム9種類と適合宣言スキーム6種類を定めています。</p>
<table class="tbl-nb">
<thead><tr><th></th><th>適合証明書</th><th>適合宣言</th></tr></thead>
<tbody>
<tr><td>確認する者</td><td>認定認証機関が証明書を発行します</td><td>申請者が試験結果に基づき適合を宣言し、宣言が登録されます</td></tr>
<tr><td>量産品</td><td>規則に別段の定めがない限り、最長5年</td><td>規則に別段の定めがない限り、最長5年</td></tr>
<tr><td>ロット</td><td>期間の定めなし。記載されたロットのみが対象</td><td>期間の定めなし。記載されたロットのみが対象</td></tr>
<tr><td>申請者</td><td colspan="2">量産品：製造者または製造者から委任を受けた者。ロットまたは単品：販売者または輸入者も申請できます。申請者は加盟国で登録されている必要があります。</td></tr>
</tbody>
</table>
<p>すべての適合証明書と適合宣言は連合の統一登録簿に記載されるため、確認することができます。</p>
<h2>EAC認証のプロセス</h2>
<ol class="steps zigzag">
<li><span class="n">1</span><b>規則の特定</b><small>適用されるTR CU、証明書か宣言か、適切なスキーム</small></li>
<li><span class="n">2</span><b>技術文書</b><small>図面、取扱説明書、リスクアセスメント、規格リスト</small></li>
<li><span class="n">3</span><b>試験</b><small>認定試験所でのサンプル試験。スキームが求める場合は製造評価</small></li>
<li><span class="n">4</span><b>発行・登録</b><small>証明書の発行または宣言の統一登録簿への登録</small></li>
<li class="hl"><span class="n">5</span><b>EACマークの表示</b><small>製品、包装または添付書類に表示</small></li>
</ol>
<p>CERINSは、ロシア（認定番号RA.RU.11НК31、TR CU 010/2011およびTR CU 032/2013）とカザフスタン（認定番号KZ.O.02.E1097、TR CU 004/2011、010/2011、016/2011、020/2011、032/2013およびTR EAEU 037/2016）に認定認証機関を、アルマトイに認定試験所（認定番号KZ.T.04.E1118）を有しています。</p>')
 WHERE p.template = 'certification' AND p.slug = 'russia-trcu' AND pt.locale = 'ja';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST R은 유라시아경제연합 공통 기술규정(TR CU)이 적용되지 않는 제품에 대한 러시아 국가 인증입니다. 의무 인증 외에 기업은 GOST R 자율 인증도 받을 수 있습니다.</p>
<h2>GOST R이 필요한 경우</h2>
<p>TR CU 적용 대상 제품은 <a href="/certification/russia/russia-trcu">EAC 인증</a>이 필요합니다. TR CU 적용 대상이 아니지만 러시아 국가 목록에 포함된 제품은 GOST R 인증서 또는 적합성 선언이 필요합니다.</p>
<p>현행 목록은 러시아 정부 2021년 12월 23일 결의 제2425호로 채택되었으며, 의무 인증 대상 제품 목록과 적합성 선언 대상 제품 목록으로 구성됩니다. 이 결의는 2022년 9월 1일부터 2028년 9월 1일까지 적용되며 결의 제982호를 대체했습니다. 결의 제982호에 따라 발급된 인증서와 적합성 선언은 늦어도 2025년 9월 1일까지 유효했습니다.</p>
<p>목록에 포함된 제품은 OKPD2 분류 코드(OK 034-2014)로 식별하며, 이 코드는 2017년 1월 1일부터 기존 OKP 코드를 대체했습니다.</p>
<h2>GOST R 인증 유형</h2>
<p>기술규정에 관한 연방법 제184-FZ호는 다음 3가지 형태를 규정하고 있습니다.</p>
<table class="tbl-nb">
<thead><tr><th>형태</th><th>법적 근거</th><th>신청인</th></tr></thead>
<tbody>
<tr><td>의무 인증</td><td>제25조</td><td>해당 제품의 기술규정에서 정한 자</td></tr>
<tr><td>적합성 선언</td><td>제24조</td><td>러시아에 등록된 법인 또는 개인사업자: 제조사, 판매자, 또는 계약에 따라 외국 제조사를 대리하는 자</td></tr>
<tr><td>자율 인증</td><td>제21조</td><td>인증기관과 계약을 체결한 모든 기업</td></tr>
</tbody>
</table>
<p>자율 인증은 의무 인증을 대체하지 않지만, 러시아 수입자와 구매자가 제품 품질의 증빙으로 요구하는 경우가 많습니다.</p>
<p>의무 인증서와 적합성 선언은 러시아 국가 인정기관이 관리하는 등록부에 전자서명과 함께 등재됩니다(법률 184-FZ 제23조). 유효기간은 각 인증서에 명시되며 인증 체계와 제품에 따라 다릅니다.</p>
<h2>GOST R 인증 절차</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>OKPD2 코드 확인</b><small>제품이 TR CU 또는 결의 제2425호 목록에 해당하는지 확인</small></li>
<li><span class="n">2</span><b>인증 형태 선택</b><small>의무 인증, 적합성 선언 또는 자율 인증</small></li>
<li><span class="n">3</span><b>서류 및 시험</b><small>기술문서, 인정 시험소에서 시료 시험</small></li>
<li class="hl"><span class="n">4</span><b>발급 및 등록</b><small>국가 등록부에 등재</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'russia-gost-r' AND pt.locale = 'ko';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'en', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-gost-r' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'en');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST R is Russia\'s national certification for products not covered by the common technical regulations of the Eurasian Economic Union (TR CU). Besides mandatory certification, companies can also obtain voluntary GOST R certification.</p>
<h2>When Is GOST R Needed?</h2>
<p>A product covered by a TR CU regulation needs <a href="/en/certification/russia/russia-trcu">EAC certification</a>. A product outside TR CU but on Russia\'s national lists needs a GOST R certificate or declaration of conformity.</p>
<p>The current lists were adopted by Russian Government Resolution No. 2425 of 23/12/2021: one list of products subject to mandatory certification and one of products subject to declaration of conformity. The resolution applies from 01/09/2022 to 01/09/2028 and replaced Resolution No. 982. Certificates and declarations issued under Resolution 982 remained valid until 01/09/2025 at the latest.</p>
<p>Products on the lists are identified by their OKPD2 classification code (OK 034-2014), which replaced the old OKP code from 01/01/2017.</p>
<h2>Types of GOST R Certification</h2>
<p>Federal Law No. 184-FZ on technical regulation provides for three forms:</p>
<table class="tbl-nb">
<thead><tr><th>Form</th><th>Legal basis</th><th>Applicant</th></tr></thead>
<tbody>
<tr><td>Mandatory certification</td><td>Article 25</td><td>As set by the technical regulation for the product</td></tr>
<tr><td>Declaration of conformity</td><td>Article 24</td><td>A legal entity or sole trader registered in Russia: the manufacturer, the seller, or a person acting for a foreign manufacturer under contract</td></tr>
<tr><td>Voluntary certification</td><td>Article 21</td><td>Any company, under a contract with a certification body</td></tr>
</tbody>
</table>
<p>Voluntary certification does not replace mandatory certification, but Russian importers and buyers often ask for it as proof of product quality.</p>
<p>Mandatory certificates and declarations are entered in a register kept by Russia\'s national accreditation body, with an electronic signature (Article 23, Law 184-FZ). The validity period is stated on each certificate and depends on the scheme and the product.</p>
<h2>GOST R Certification Process</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>Identify the OKPD2 Code</b><small>Check whether the product falls under TR CU or the Resolution 2425 lists</small></li>
<li><span class="n">2</span><b>Choose the Form</b><small>Mandatory certification, declaration or voluntary certification</small></li>
<li><span class="n">3</span><b>File and Testing</b><small>Technical file, sample tests in an accredited laboratory</small></li>
<li class="hl"><span class="n">4</span><b>Issue and Register</b><small>Entered in the national register</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'russia-gost-r' AND pt.locale = 'en';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'vi', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-gost-r' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'vi');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST R là chứng nhận quốc gia của Nga, áp dụng cho sản phẩm chưa thuộc quy chuẩn kỹ thuật chung của Liên minh Kinh tế Á-Âu (TR CU). Ngoài chứng nhận bắt buộc, doanh nghiệp còn có thể xin chứng nhận tự nguyện GOST R.</p>
<h2>Khi Nào Cần GOST R?</h2>
<p>Sản phẩm thuộc phạm vi một quy chuẩn TR CU thì phải có <a href="/vi/certification/russia/russia-trcu">chứng nhận EAC</a>. Sản phẩm không thuộc TR CU nhưng nằm trong danh mục quốc gia của Nga thì phải có chứng nhận hoặc tuyên bố hợp chuẩn GOST R.</p>
<p>Danh mục hiện hành ban hành theo Nghị định số 2425 ngày 23/12/2021 của Chính phủ Nga, gồm danh mục sản phẩm phải chứng nhận bắt buộc và danh mục sản phẩm phải tuyên bố hợp chuẩn. Nghị định có hiệu lực từ 01/09/2022 đến 01/09/2028, thay cho Nghị định số 982. Chứng nhận và tuyên bố cấp theo Nghị định 982 chỉ còn hiệu lực đến chậm nhất 01/09/2025.</p>
<p>Sản phẩm trong danh mục được xác định theo mã phân loại OKPD2 (OK 034-2014), áp dụng từ 01/01/2017 thay cho mã OKP cũ.</p>
<h2>Các Hình Thức Chứng Nhận GOST R</h2>
<p>Luật Liên bang số 184-FZ về quy chuẩn kỹ thuật quy định ba hình thức:</p>
<table class="tbl-nb">
<thead><tr><th>Hình thức</th><th>Căn cứ</th><th>Người nộp đơn</th></tr></thead>
<tbody>
<tr><td>Chứng nhận bắt buộc</td><td>Điều 25</td><td>Theo quy chuẩn kỹ thuật áp dụng cho sản phẩm</td></tr>
<tr><td>Tuyên bố hợp chuẩn</td><td>Điều 24</td><td>Pháp nhân hoặc hộ kinh doanh đăng ký tại Nga: nhà sản xuất, người bán, hoặc người thực hiện chức năng của nhà sản xuất nước ngoài theo hợp đồng</td></tr>
<tr><td>Chứng nhận tự nguyện</td><td>Điều 21</td><td>Bất kỳ doanh nghiệp nào, theo hợp đồng với tổ chức chứng nhận</td></tr>
</tbody>
</table>
<p>Chứng nhận tự nguyện không thay được chứng nhận bắt buộc, nhưng thường được nhà nhập khẩu hoặc khách hàng tại Nga yêu cầu để chứng minh chất lượng sản phẩm.</p>
<p>Chứng nhận và tuyên bố hợp chuẩn bắt buộc được ghi vào sổ đăng ký do cơ quan công nhận quốc gia của Nga quản lý, có chữ ký điện tử (Điều 23 Luật 184-FZ). Thời hạn hiệu lực ghi trên từng giấy chứng nhận, tùy sơ đồ chứng nhận và loại sản phẩm.</p>
<h2>Quy Trình Chứng Nhận GOST R</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>Xác Định Mã OKPD2</b><small>Kiểm tra sản phẩm thuộc TR CU hay danh mục Nghị định 2425</small></li>
<li><span class="n">2</span><b>Chọn Hình Thức</b><small>Chứng nhận bắt buộc, tuyên bố hoặc chứng nhận tự nguyện</small></li>
<li><span class="n">3</span><b>Hồ Sơ Và Thử Nghiệm</b><small>Hồ sơ kỹ thuật, thử mẫu tại phòng thử nghiệm được công nhận</small></li>
<li class="hl"><span class="n">4</span><b>Cấp Và Đăng Ký</b><small>Ghi vào sổ đăng ký quốc gia</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'russia-gost-r' AND pt.locale = 'vi';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ru', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-gost-r' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ru');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">ГОСТ Р — национальная сертификация России для продукции, на которую не распространяются единые технические регламенты Евразийского экономического союза (ТР ТС). Помимо обязательной сертификации, компании могут пройти и добровольную сертификацию ГОСТ Р.</p>
<h2>Когда нужен ГОСТ Р?</h2>
<p>Продукция, на которую распространяется регламент ТР ТС, подлежит <a href="/ru/certification/russia/russia-trcu">сертификации EAC</a>. Продукция вне ТР ТС, но включённая в национальные перечни России, должна иметь сертификат или декларацию о соответствии ГОСТ Р.</p>
<p>Действующие перечни утверждены Постановлением Правительства РФ № 2425 от 23.12.2021: перечень продукции, подлежащей обязательной сертификации, и перечень продукции, подлежащей декларированию соответствия. Постановление действует с 01.09.2022 по 01.09.2028 и заменило Постановление № 982. Сертификаты и декларации, оформленные по Постановлению № 982, действовали не позднее 01.09.2025.</p>
<p>Продукция в перечнях определяется по коду ОКПД2 (ОК 034-2014), который с 01.01.2017 заменил прежний код ОКП.</p>
<h2>Виды сертификации ГОСТ Р</h2>
<p>Федеральный закон № 184-ФЗ «О техническом регулировании» предусматривает три формы:</p>
<table class="tbl-nb">
<thead><tr><th>Форма</th><th>Правовое основание</th><th>Заявитель</th></tr></thead>
<tbody>
<tr><td>Обязательная сертификация</td><td>Статья 25</td><td>В соответствии с техническим регламентом на продукцию</td></tr>
<tr><td>Декларирование соответствия</td><td>Статья 24</td><td>Юридическое лицо или индивидуальный предприниматель, зарегистрированные в России: изготовитель, продавец или лицо, выполняющее функции иностранного изготовителя по договору</td></tr>
<tr><td>Добровольная сертификация</td><td>Статья 21</td><td>Любая компания по договору с органом по сертификации</td></tr>
</tbody>
</table>
<p>Добровольная сертификация не заменяет обязательную, однако российские импортёры и покупатели часто запрашивают её как подтверждение качества продукции.</p>
<p>Сертификаты и декларации обязательного подтверждения соответствия вносятся в реестр, который ведёт национальный орган по аккредитации России, с электронной подписью (статья 23 Закона № 184-ФЗ). Срок действия указывается в каждом сертификате и зависит от схемы и продукции.</p>
<h2>Процесс сертификации ГОСТ Р</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>Определение кода ОКПД2</b><small>Проверка, подпадает ли продукция под ТР ТС или перечни Постановления № 2425</small></li>
<li><span class="n">2</span><b>Выбор формы</b><small>Обязательная сертификация, декларирование или добровольная сертификация</small></li>
<li><span class="n">3</span><b>Документы и испытания</b><small>Техническая документация, испытания образцов в аккредитованной лаборатории</small></li>
<li class="hl"><span class="n">4</span><b>Выдача и регистрация</b><small>Внесение в национальный реестр</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'russia-gost-r' AND pt.locale = 'ru';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'kk', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-gost-r' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'kk');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">ГОСТ Р – Еуразиялық экономикалық одақтың ортақ техникалық регламенттері (КО ТР) қамтымайтын өнімдерге арналған Ресейдің ұлттық сертификаттауы. Міндетті сертификаттаудан бөлек, компаниялар ГОСТ Р бойынша ерікті сертификаттаудан да өте алады.</p>
<h2>ГОСТ Р қашан қажет?</h2>
<p>КО ТР регламентіне жататын өнімге <a href="/kk/certification/russia/russia-trcu">EAC сертификаттауы</a> қажет. КО ТР аясынан тыс, бірақ Ресейдің ұлттық тізбелеріне енген өнімге ГОСТ Р сәйкестік сертификаты немесе сәйкестік туралы декларация қажет.</p>
<p>Қолданыстағы тізбелер Ресей Үкіметінің 23.12.2021 № 2425 қаулысымен бекітілген: міндетті сертификаттауға жататын өнімдер тізбесі және сәйкестік туралы декларацияға жататын өнімдер тізбесі. Қаулы 01.09.2022 бастап 01.09.2028 дейін қолданылады және № 982 қаулының орнын басты. № 982 қаулы бойынша берілген сертификаттар мен декларациялар кейінгі дегенде 01.09.2025 дейін жарамды болды.</p>
<p>Тізбелердегі өнімдер ОКПД2 жіктеу кодымен (ОК 034-2014) анықталады, ол 01.01.2017 бастап бұрынғы ОКП кодының орнын басты.</p>
<h2>ГОСТ Р сертификаттауының түрлері</h2>
<p>Техникалық реттеу туралы № 184-ФЗ Федералдық заң үш нысанды көздейді:</p>
<table class="tbl-nb">
<thead><tr><th>Нысаны</th><th>Құқықтық негіз</th><th>Өтініш беруші</th></tr></thead>
<tbody>
<tr><td>Міндетті сертификаттау</td><td>25-бап</td><td>Өнімге арналған техникалық регламентте белгіленгендей</td></tr>
<tr><td>Сәйкестік туралы декларация</td><td>24-бап</td><td>Ресейде тіркелген заңды тұлға немесе жеке кәсіпкер: дайындаушы, сатушы немесе шарт бойынша шетелдік дайындаушының атынан әрекет ететін тұлға</td></tr>
<tr><td>Ерікті сертификаттау</td><td>21-бап</td><td>Сертификаттау жөніндегі органмен шарт бойынша кез келген компания</td></tr>
</tbody>
</table>
<p>Ерікті сертификаттау міндетті сертификаттаудың орнын баспайды, бірақ ресейлік импорттаушылар мен сатып алушылар оны өнім сапасының дәлелі ретінде жиі талап етеді.</p>
<p>Міндетті сертификаттар мен декларациялар Ресейдің ұлттық аккредиттеу органы жүргізетін тізілімге электрондық қолтаңбамен енгізіледі (№ 184-ФЗ Заңның 23-бабы). Жарамдылық мерзімі әр сертификатта көрсетіледі және схема мен өнімге байланысты.</p>
<h2>ГОСТ Р сертификаттау процесі</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>ОКПД2 кодын анықтау</b><small>Өнім КО ТР-ға немесе № 2425 қаулы тізбелеріне жата ма, тексеру</small></li>
<li><span class="n">2</span><b>Нысанды таңдау</b><small>Міндетті сертификаттау, декларация немесе ерікті сертификаттау</small></li>
<li><span class="n">3</span><b>Құжаттама және сынақтар</b><small>Техникалық құжаттама, аккредиттелген зертханада үлгілерді сынау</small></li>
<li class="hl"><span class="n">4</span><b>Беру және тіркеу</b><small>Ұлттық тізілімге енгізіледі</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'russia-gost-r' AND pt.locale = 'kk';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'zh', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-gost-r' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'zh');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST R是俄罗斯的国家认证，适用于不属于欧亚经济联盟统一技术法规（TR CU）范围的产品。除强制性认证外，企业还可申请GOST R自愿认证。</p>
<h2>何时需要GOST R？</h2>
<p>属于TR CU法规范围的产品须取得<a href="/zh/certification/russia/russia-trcu">EAC认证</a>。不属于TR CU范围但列入俄罗斯国家清单的产品，须取得GOST R合格证书或符合性声明。</p>
<p>现行清单由俄罗斯政府2021年12月23日第2425号决议通过：一份为强制性认证产品清单，一份为符合性声明产品清单。该决议适用期为2022年9月1日至2028年9月1日，取代了第982号决议。依据第982号决议颁发的证书和声明最迟有效至2025年9月1日。</p>
<p>清单中的产品按OKPD2分类代码（OK 034-2014）识别，该代码自2017年1月1日起取代旧的OKP代码。</p>
<h2>GOST R认证类型</h2>
<p>联邦法律第184-FZ号《技术法规法》规定了三种形式：</p>
<table class="tbl-nb">
<thead><tr><th>形式</th><th>法律依据</th><th>申请人</th></tr></thead>
<tbody>
<tr><td>强制性认证</td><td>第25条</td><td>按该产品技术法规的规定</td></tr>
<tr><td>符合性声明</td><td>第24条</td><td>在俄罗斯注册的法人或个体经营者：制造商、销售商，或根据合同代表外国制造商的人</td></tr>
<tr><td>自愿认证</td><td>第21条</td><td>任何企业，与认证机构签订合同</td></tr>
</tbody>
</table>
<p>自愿认证不能替代强制性认证，但俄罗斯进口商和买家常要求提供，作为产品质量证明。</p>
<p>强制性证书和声明以电子签名方式录入俄罗斯国家认可机构维护的登记册（第184-FZ号法律第23条）。有效期载明于每份证书，取决于认证模式和产品。</p>
<h2>GOST R认证流程</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>确定OKPD2代码</b><small>核查产品是否属于TR CU或第2425号决议清单</small></li>
<li><span class="n">2</span><b>选择形式</b><small>强制性认证、符合性声明或自愿认证</small></li>
<li><span class="n">3</span><b>文件与检测</b><small>技术文件，在认可实验室进行样品检测</small></li>
<li class="hl"><span class="n">4</span><b>颁发与注册</b><small>录入国家登记册</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'russia-gost-r' AND pt.locale = 'zh';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ja', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'russia-gost-r' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ja');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST Rは、ユーラシア経済連合の共通技術規則（TR CU）の対象外製品に適用されるロシアの国家認証です。強制認証のほか、企業は任意のGOST R認証を取得することもできます。</p>
<h2>GOST Rが必要になるのはどんな場合？</h2>
<p>TR CU規則の対象製品には<a href="/ja/certification/russia/russia-trcu">EAC認証</a>が必要です。TR CUの対象外でロシアの国家リストに含まれる製品には、GOST R適合証明書または適合宣言が必要です。</p>
<p>現行のリストはロシア政府決定第2425号（2021年12月23日）により採択されました。強制認証の対象製品リストと、適合宣言の対象製品リストの2つです。この決定は2022年9月1日から2028年9月1日まで適用され、決定第982号に代わるものです。決定第982号に基づいて発行された証明書と宣言は、遅くとも2025年9月1日まで有効でした。</p>
<p>リスト上の製品はOKPD2分類コード（OK 034-2014）で識別されます。このコードは2017年1月1日から旧OKPコードに代わって使われています。</p>
<h2>GOST R認証の種類</h2>
<p>連邦法第184-FZ号「技術規制について」は、次の3つの形態を定めています。</p>
<table class="tbl-nb">
<thead><tr><th>形態</th><th>法的根拠</th><th>申請者</th></tr></thead>
<tbody>
<tr><td>強制認証</td><td>第25条</td><td>製品の技術規則で定められた者</td></tr>
<tr><td>適合宣言</td><td>第24条</td><td>ロシアで登録された法人または個人事業主：製造者、販売者、または契約に基づき外国製造者のために行動する者</td></tr>
<tr><td>任意認証</td><td>第21条</td><td>認証機関と契約を結んだすべての企業</td></tr>
</tbody>
</table>
<p>任意認証は強制認証に代わるものではありませんが、ロシアの輸入者や購入者は製品品質の証明としてこれを求めることがよくあります。</p>
<p>強制認証の証明書と適合宣言は、ロシアの国家認定機関が管理する登録簿に電子署名付きで記載されます（法律第184-FZ号第23条）。有効期間は各証明書に記載され、スキームと製品によって異なります。</p>
<h2>GOST R認証のプロセス</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>OKPD2コードの特定</b><small>製品がTR CUまたは決定第2425号のリストに該当するかを確認</small></li>
<li><span class="n">2</span><b>形態の選択</b><small>強制認証、適合宣言または任意認証</small></li>
<li><span class="n">3</span><b>書類・試験</b><small>技術文書、認定試験所でのサンプル試験</small></li>
<li class="hl"><span class="n">4</span><b>発行・登録</b><small>国家登録簿への記載</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'russia-gost-r' AND pt.locale = 'ja';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST K는 유라시아경제연합 공통 기술규정(TR CU)이 적용되지 않는 제품에 대한 카자흐스탄 국가 인증과 자율 인증을 통칭하는 이름입니다. CERINS는 알마티에 인정 인증기관과 시험소를 보유하고 있습니다.</p>
<h2>현행 법적 근거</h2>
<p>의무 적합성 확인에 관한 카자흐스탄 정부 결의 제367호는 폐지되었습니다(2020년 6월 10일 결의 제368호). 2021년부터 카자흐스탄의 인증은 다음 법령에 따릅니다.</p>
<ul>
<li>2020년 12월 30일 기술규정에 관한 법률 제396-VI호: 의무 적합성 확인 대상 제품은 기술규정에서 정합니다(제26조). 연합 목록에 포함되지 않은 제품은 제품 일반 안전에 관한 자율 선언을 할 수 있습니다(제27조).</li>
<li>무역통합부 2021년 6월 29일 명령 제433-НҚ호로 승인된 적합성 평가 규칙: 인증 체계, 유효기간 및 절차.</li>
</ul>
<p>관할 기관은 무역통합부 기술규정·계량위원회입니다. 인증기관과 시험소의 인정은 국가인정센터가 담당합니다.</p>
<h2>인증 체계별 유효기간</h2>
<p>인증기관은 선택한 인증 체계에 따라 유효기간을 정합니다(적합성 평가 규칙 부속서 2).</p>
<table class="tbl-nb">
<thead><tr><th>체계</th><th>평가 방식</th><th>최대 유효기간</th></tr></thead>
<tbody>
<tr><td>1</td><td>형식 시험</td><td>6개월</td></tr>
<tr><td>2, 3</td><td>형식 시험, 생산 평가 또는 정기 시료 시험</td><td>12개월</td></tr>
<tr><td>4</td><td>형식 시험, 생산 평가, 정기 시료 시험</td><td>18개월</td></tr>
<tr><td>5, 6</td><td>인증된 품질경영시스템 포함</td><td>36개월</td></tr>
<tr><td>7, 8</td><td>로트 또는 단일 제품 시험</td><td>제품 사용기한 이내</td></tr>
</tbody>
</table>
<p>신청인(법률 396-VI 제17조): 수입 양산 제품은 카자흐스탄 내 외국 제조사의 위임을 받은 자, 수입 로트는 수입자입니다.</p>
<h2>CERINS 카자흐스탄 인증 절차</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>요구사항 확인</b><small>TR CU, 국가 규정 또는 자율 인증 확인 후 체계 선택</small></li>
<li><span class="n">2</span><b>서류 제출</b><small>기술문서, 위임장 또는 수입 계약서</small></li>
<li><span class="n">3</span><b>시험</b><small>알마티 CERINS 시험소(인정 번호 KZ.T.04.E1118)</small></li>
<li class="hl"><span class="n">4</span><b>인증서 발급</b><small>CERINS 인증기관(인정 번호 KZ.O.02.E1097)이 발급하고 등록부에 등재</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'kazakhstan-gost-k' AND pt.locale = 'ko';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'en', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'kazakhstan-gost-k' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'en');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST K is the common name for national certification in Kazakhstan, for products not covered by the common technical regulations of the Eurasian Economic Union (TR CU), together with voluntary certification. CERINS has an accredited certification body and testing laboratory in Almaty.</p>
<h2>Current Legal Basis</h2>
<p>Kazakh Government Decree No. 367 on mandatory conformity confirmation has been repealed (Decree No. 368 of 10/06/2020). Since 2021, certification in Kazakhstan follows:</p>
<ul>
<li>Law No. 396-VI of 30/12/2020 on technical regulation: products subject to mandatory conformity confirmation are defined by the technical regulations (Article 26). Products outside the union\'s list may carry a voluntary declaration of general product safety (Article 27).</li>
<li>The Conformity Assessment Rules approved by Order No. 433-НҚ of 29/06/2021 of the Ministry of Trade and Integration: certification schemes, validity periods and procedure.</li>
</ul>
<p>The competent authority is the Committee of Technical Regulation and Metrology of the Ministry of Trade and Integration. Certification bodies and laboratories are accredited by the National Accreditation Center.</p>
<h2>Validity by Certification Scheme</h2>
<p>The certification body sets the validity according to the chosen scheme (Annex 2, Conformity Assessment Rules):</p>
<table class="tbl-nb">
<thead><tr><th>Scheme</th><th>Assessment</th><th>Maximum validity</th></tr></thead>
<tbody>
<tr><td>1</td><td>Type testing</td><td>6 months</td></tr>
<tr><td>2, 3</td><td>Type testing, production assessment or periodic sample tests</td><td>12 months</td></tr>
<tr><td>4</td><td>Type testing, production assessment, periodic sample tests</td><td>18 months</td></tr>
<tr><td>5, 6</td><td>With a certified quality management system</td><td>36 months</td></tr>
<tr><td>7, 8</td><td>Testing of a batch or a single item</td><td>Not beyond the product\'s shelf life</td></tr>
</tbody>
</table>
<p>Applicant (Article 17, Law 396-VI): for imported serial products, the foreign manufacturer\'s authorised person in Kazakhstan; for imported batches, the importer.</p>
<h2>Certification Process at CERINS Kazakhstan</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>Define the Requirements</b><small>TR CU, national regulation or voluntary certification; choose the scheme</small></li>
<li><span class="n">2</span><b>Submit the File</b><small>Technical file, power of attorney or import contract</small></li>
<li><span class="n">3</span><b>Testing</b><small>At the CERINS laboratory in Almaty (accreditation No. KZ.T.04.E1118)</small></li>
<li class="hl"><span class="n">4</span><b>Certificate Issued</b><small>Issued by the CERINS certification body (accreditation No. KZ.O.02.E1097) and entered in the register</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'kazakhstan-gost-k' AND pt.locale = 'en';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'vi', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'kazakhstan-gost-k' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'vi');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST K là cách gọi quen thuộc của chứng nhận quốc gia tại Kazakhstan, áp dụng cho sản phẩm chưa thuộc quy chuẩn kỹ thuật chung của Liên minh Kinh tế Á-Âu (TR CU), cùng với chứng nhận tự nguyện. CERINS có tổ chức chứng nhận và phòng thử nghiệm được công nhận tại Almaty.</p>
<h2>Căn Cứ Pháp Lý Hiện Hành</h2>
<p>Nghị định số 367 của Chính phủ Kazakhstan về xác nhận sự phù hợp bắt buộc đã bị bãi bỏ (Nghị định số 368 ngày 10/06/2020). Từ năm 2021, chứng nhận tại Kazakhstan thực hiện theo:</p>
<ul>
<li>Luật số 396-VI ngày 30/12/2020 về quy chuẩn kỹ thuật: sản phẩm phải xác nhận sự phù hợp bắt buộc do các quy chuẩn kỹ thuật xác định (Điều 26). Sản phẩm ngoài danh mục của liên minh có thể lập tuyên bố tự nguyện về an toàn chung của sản phẩm (Điều 27).</li>
<li>Quy tắc đánh giá sự phù hợp ban hành theo Lệnh số 433-НҚ ngày 29/06/2021 của Bộ Thương mại và Hội nhập: các sơ đồ chứng nhận, thời hạn hiệu lực, trình tự cấp.</li>
</ul>
<p>Cơ quan quản lý là Ủy ban Quy chuẩn Kỹ thuật và Đo lường thuộc Bộ Thương mại và Hội nhập. Việc công nhận tổ chức chứng nhận và phòng thử nghiệm do Trung tâm Công nhận Quốc gia thực hiện.</p>
<h2>Thời Hạn Hiệu Lực Theo Sơ Đồ Chứng Nhận</h2>
<p>Tổ chức chứng nhận ấn định thời hạn theo sơ đồ đã chọn (Phụ lục 2, Quy tắc đánh giá sự phù hợp):</p>
<table class="tbl-nb">
<thead><tr><th>Sơ đồ</th><th>Cách đánh giá</th><th>Thời hạn tối đa</th></tr></thead>
<tbody>
<tr><td>1</td><td>Thử nghiệm mẫu điển hình</td><td>6 tháng</td></tr>
<tr><td>2, 3</td><td>Thử nghiệm mẫu điển hình, đánh giá sản xuất hoặc thử mẫu định kỳ</td><td>12 tháng</td></tr>
<tr><td>4</td><td>Thử nghiệm mẫu điển hình, đánh giá sản xuất, thử mẫu định kỳ</td><td>18 tháng</td></tr>
<tr><td>5, 6</td><td>Có chứng nhận hệ thống quản lý chất lượng</td><td>36 tháng</td></tr>
<tr><td>7, 8</td><td>Thử nghiệm lô hàng hoặc từng sản phẩm</td><td>Không quá hạn sử dụng của sản phẩm</td></tr>
</tbody>
</table>
<p>Người nộp đơn (Điều 17 Luật 396-VI): hàng nhập khẩu sản xuất hàng loạt do người được nhà sản xuất nước ngoài ủy quyền tại Kazakhstan nộp; lô hàng nhập khẩu do nhà nhập khẩu nộp.</p>
<h2>Quy Trình Chứng Nhận Tại CERINS Kazakhstan</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>Xác Định Yêu Cầu</b><small>Sản phẩm thuộc TR CU, quy chuẩn quốc gia hay chứng nhận tự nguyện; chọn sơ đồ</small></li>
<li><span class="n">2</span><b>Nộp Hồ Sơ</b><small>Hồ sơ kỹ thuật, giấy ủy quyền hoặc hợp đồng nhập khẩu</small></li>
<li><span class="n">3</span><b>Thử Nghiệm</b><small>Tại phòng thử nghiệm của CERINS ở Almaty (số công nhận KZ.T.04.E1118)</small></li>
<li class="hl"><span class="n">4</span><b>Cấp Chứng Nhận</b><small>Tổ chức chứng nhận CERINS (số công nhận KZ.O.02.E1097) cấp và ghi vào sổ đăng ký</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'kazakhstan-gost-k' AND pt.locale = 'vi';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ru', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'kazakhstan-gost-k' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ru');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">ГОСТ К — общее название национальной сертификации в Казахстане для продукции, на которую не распространяются единые технические регламенты Евразийского экономического союза (ТР ТС), а также добровольной сертификации. CERINS имеет аккредитованный орган по сертификации и испытательную лабораторию в Алматы.</p>
<h2>Действующая правовая база</h2>
<p>Постановление Правительства РК № 367 об обязательном подтверждении соответствия продукции утратило силу (Постановление № 368 от 10.06.2020). С 2021 года сертификация в Казахстане осуществляется в соответствии с:</p>
<ul>
<li>Законом РК № 396-VI от 30.12.2020 «О техническом регулировании»: продукция, подлежащая обязательному подтверждению соответствия, определяется техническими регламентами (статья 26). На продукцию вне перечня Союза может приниматься добровольная декларация об общей безопасности продукции (статья 27).</li>
<li>Правилами оценки соответствия, утверждёнными приказом Министра торговли и интеграции РК № 433-НҚ от 29.06.2021: схемы сертификации, сроки действия и порядок.</li>
</ul>
<p>Уполномоченный орган — Комитет технического регулирования и метрологии Министерства торговли и интеграции РК. Органы по сертификации и лаборатории аккредитует Национальный центр аккредитации.</p>
<h2>Срок действия по схемам сертификации</h2>
<p>Орган по сертификации устанавливает срок действия в зависимости от выбранной схемы (приложение 2 к Правилам оценки соответствия):</p>
<table class="tbl-nb">
<thead><tr><th>Схема</th><th>Оценка</th><th>Максимальный срок действия</th></tr></thead>
<tbody>
<tr><td>1</td><td>Испытания типа</td><td>6 месяцев</td></tr>
<tr><td>2, 3</td><td>Испытания типа, анализ производства или периодические испытания образцов</td><td>12 месяцев</td></tr>
<tr><td>4</td><td>Испытания типа, анализ производства, периодические испытания образцов</td><td>18 месяцев</td></tr>
<tr><td>5, 6</td><td>При наличии сертифицированной системы менеджмента качества</td><td>36 месяцев</td></tr>
<tr><td>7, 8</td><td>Испытания партии или единичного изделия</td><td>Не более срока годности продукции</td></tr>
</tbody>
</table>
<p>Заявитель (статья 17 Закона № 396-VI): для импортной серийной продукции — уполномоченное иностранным изготовителем лицо в Казахстане; для импортных партий — импортёр.</p>
<h2>Процесс сертификации в CERINS Казахстан</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>Определение требований</b><small>ТР ТС, национальный регламент или добровольная сертификация; выбор схемы</small></li>
<li><span class="n">2</span><b>Подача документов</b><small>Техническая документация, доверенность или контракт на импорт</small></li>
<li><span class="n">3</span><b>Испытания</b><small>В лаборатории CERINS в Алматы (аттестат аккредитации № KZ.T.04.E1118)</small></li>
<li class="hl"><span class="n">4</span><b>Выдача сертификата</b><small>Выдаёт орган по сертификации CERINS (аттестат аккредитации № KZ.O.02.E1097), сертификат вносится в реестр</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'kazakhstan-gost-k' AND pt.locale = 'ru';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'kk', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'kazakhstan-gost-k' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'kk');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">ГОСТ К – Еуразиялық экономикалық одақтың ортақ техникалық регламенттері (КО ТР) қамтымайтын өнімдерге арналған Қазақстандағы ұлттық сертификаттаудың, сондай-ақ ерікті сертификаттаудың жалпы атауы. CERINS-тің Алматыда аккредиттелген сертификаттау жөніндегі органы мен сынақ зертханасы бар.</p>
<h2>Қолданыстағы құқықтық негіз</h2>
<p>Сәйкестікті міндетті растау туралы ҚР Үкіметінің № 367 қаулысы күшін жойды (10.06.2020 № 368 қаулы). 2021 жылдан бастап Қазақстандағы сертификаттау мыналарға сәйкес жүргізіледі:</p>
<ul>
<li>ҚР 30.12.2020 № 396-VI «Техникалық реттеу туралы» Заңы: сәйкестігі міндетті растауға жататын өнімдер техникалық регламенттерде айқындалады (26-бап). Одақтың тізбесіне кірмейтін өнімдерге өнімнің жалпы қауіпсіздігі туралы ерікті декларация қабылдануы мүмкін (27-бап).</li>
<li>Сауда және интеграция министрлігінің 29.06.2021 № 433-НҚ бұйрығымен бекітілген Сәйкестікті бағалау қағидалары: сертификаттау схемалары, жарамдылық мерзімдері және тәртібі.</li>
</ul>
<p>Уәкілетті орган – Сауда және интеграция министрлігінің Техникалық реттеу және метрология комитеті. Сертификаттау жөніндегі органдар мен зертханаларды Ұлттық аккредиттеу орталығы аккредиттейді.</p>
<h2>Сертификаттау схемасы бойынша жарамдылық мерзімі</h2>
<p>Сертификаттау жөніндегі орган жарамдылық мерзімін таңдалған схемаға сәйкес белгілейді (Сәйкестікті бағалау қағидаларының 2-қосымшасы):</p>
<table class="tbl-nb">
<thead><tr><th>Схема</th><th>Бағалау</th><th>Ең ұзақ жарамдылық мерзімі</th></tr></thead>
<tbody>
<tr><td>1</td><td>Типтік сынақтар</td><td>6 ай</td></tr>
<tr><td>2, 3</td><td>Типтік сынақтар, өндірісті бағалау немесе үлгілерді кезеңдік сынау</td><td>12 ай</td></tr>
<tr><td>4</td><td>Типтік сынақтар, өндірісті бағалау, үлгілерді кезеңдік сынау</td><td>18 ай</td></tr>
<tr><td>5, 6</td><td>Сертификатталған сапа менеджменті жүйесімен</td><td>36 ай</td></tr>
<tr><td>7, 8</td><td>Партияны немесе бірлі-жарым бұйымды сынау</td><td>Өнімнің жарамдылық мерзімінен аспайды</td></tr>
</tbody>
</table>
<p>Өтініш беруші (№ 396-VI Заңның 17-бабы): импортталатын сериялық өнім үшін – шетелдік дайындаушының Қазақстандағы уәкілетті тұлғасы; импортталатын партиялар үшін – импорттаушы.</p>
<h2>CERINS Қазақстандағы сертификаттау процесі</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>Талаптарды анықтау</b><small>КО ТР, ұлттық реттеу немесе ерікті сертификаттау; схеманы таңдау</small></li>
<li><span class="n">2</span><b>Құжаттарды тапсыру</b><small>Техникалық құжаттама, сенімхат немесе импорт келісімшарты</small></li>
<li><span class="n">3</span><b>Сынақтар</b><small>Алматыдағы CERINS зертханасында (аккредиттеу аттестаты № KZ.T.04.E1118)</small></li>
<li class="hl"><span class="n">4</span><b>Сертификат беру</b><small>CERINS сертификаттау жөніндегі органы береді (аккредиттеу аттестаты № KZ.O.02.E1097) және тізілімге енгізеді</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'kazakhstan-gost-k' AND pt.locale = 'kk';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'zh', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'kazakhstan-gost-k' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'zh');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST K是哈萨克斯坦国家认证的通称，适用于不属于欧亚经济联盟统一技术法规（TR CU）范围的产品，也包括自愿认证。CERINS在阿拉木图设有认可认证机构和检测实验室。</p>
<h2>现行法律依据</h2>
<p>哈萨克斯坦政府关于强制性合格确认的第367号决议已废止（2020年6月10日第368号决议）。自2021年起，哈萨克斯坦的认证依据：</p>
<ul>
<li>2020年12月30日哈萨克斯坦《技术法规法》第396-VI号：须进行强制性合格确认的产品由技术法规规定（第26条）。联盟清单以外的产品可进行产品通用安全自愿声明（第27条）。</li>
<li>贸易与一体化部2021年6月29日第433-НҚ号令批准的《合格评定规则》：认证模式、有效期和程序。</li>
</ul>
<p>主管机关为贸易与一体化部技术法规和计量委员会。认证机构和实验室由国家认可中心认可。</p>
<h2>各认证模式的有效期</h2>
<p>认证机构根据所选模式确定有效期（《合格评定规则》附件2）：</p>
<table class="tbl-nb">
<thead><tr><th>模式</th><th>评定内容</th><th>最长有效期</th></tr></thead>
<tbody>
<tr><td>1</td><td>型式检测</td><td>6个月</td></tr>
<tr><td>2, 3</td><td>型式检测，生产评估或定期样品检测</td><td>12个月</td></tr>
<tr><td>4</td><td>型式检测，生产评估，定期样品检测</td><td>18个月</td></tr>
<tr><td>5, 6</td><td>结合已认证的质量管理体系</td><td>36个月</td></tr>
<tr><td>7, 8</td><td>单批或单件检测</td><td>不超过产品保质期</td></tr>
</tbody>
</table>
<p>申请人（第396-VI号法律第17条）：进口批量生产产品为外国制造商在哈萨克斯坦的授权人；进口单批产品为进口商。</p>
<h2>CERINS哈萨克斯坦认证流程</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>确定要求</b><small>TR CU、国家法规或自愿认证；选择模式</small></li>
<li><span class="n">2</span><b>提交文件</b><small>技术文件、授权书或进口合同</small></li>
<li><span class="n">3</span><b>检测</b><small>在CERINS阿拉木图实验室进行（认可证书编号KZ.T.04.E1118）</small></li>
<li class="hl"><span class="n">4</span><b>颁发证书</b><small>由CERINS认证机构颁发（认可证书编号KZ.O.02.E1097）并录入登记册</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'kazakhstan-gost-k' AND pt.locale = 'zh';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ja', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'kazakhstan-gost-k' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ja');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST Kは、ユーラシア経済連合の共通技術規則（TR CU）の対象外製品に適用されるカザフスタンの国家認証と、任意認証を合わせた通称です。CERINSはアルマトイに認定認証機関と試験所を有しています。</p>
<h2>現行の法的根拠</h2>
<p>強制適合確認に関するカザフスタン政府決定第367号は廃止されました（決定第368号、2020年6月10日）。2021年以降、カザフスタンの認証は次に基づいて行われます。</p>
<ul>
<li>カザフスタン技術規制法第396-VI号（2020年12月30日）：強制適合確認の対象製品は技術規則で定められます（第26条）。連合のリスト外の製品は、製品の一般安全に関する任意宣言を行うことができます（第27条）。</li>
<li>商業・統合省命令第433-НҚ号（2021年6月29日）で承認された適合性評価規則：認証スキーム、有効期間および手続き。</li>
</ul>
<p>所管機関は商業・統合省技術規制・計量委員会です。認証機関と試験所は国家認定センターが認定します。</p>
<h2>認証スキーム別の有効期間</h2>
<p>認証機関は、選択されたスキームに応じて有効期間を定めます（適合性評価規則 附属書2）。</p>
<table class="tbl-nb">
<thead><tr><th>スキーム</th><th>評価内容</th><th>最長有効期間</th></tr></thead>
<tbody>
<tr><td>1</td><td>型式試験</td><td>6か月</td></tr>
<tr><td>2, 3</td><td>型式試験、製造評価または定期サンプル試験</td><td>12か月</td></tr>
<tr><td>4</td><td>型式試験、製造評価、定期サンプル試験</td><td>18か月</td></tr>
<tr><td>5, 6</td><td>認証された品質マネジメントシステムを伴うもの</td><td>36か月</td></tr>
<tr><td>7, 8</td><td>ロットまたは単品の試験</td><td>製品の保存期間を超えない</td></tr>
</tbody>
</table>
<p>申請者（法律第396-VI号第17条）：輸入される量産品は、カザフスタンにおける外国製造者の委任を受けた者。輸入ロットは、輸入者。</p>
<h2>CERINSカザフスタンでの認証プロセス</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>要求事項の確認</b><small>TR CU、国家規則または任意認証。スキームの選択</small></li>
<li><span class="n">2</span><b>書類の提出</b><small>技術文書、委任状または輸入契約書</small></li>
<li><span class="n">3</span><b>試験</b><small>アルマトイのCERINS試験所で実施（認定番号KZ.T.04.E1118）</small></li>
<li class="hl"><span class="n">4</span><b>証明書の発行</b><small>CERINSの認証機関（認定番号KZ.O.02.E1097）が発行し、登録簿に記載</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'kazakhstan-gost-k' AND pt.locale = 'ja';
SELECT p.slug, pt.locale, (JSON_UNQUOTE(pt.content) LIKE '%steps zigzag%' OR JSON_UNQUOTE(pt.content) LIKE '%steps stair%' OR JSON_UNQUOTE(pt.content) LIKE '%steps orbit%') AS moi FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('russia-trcu','russia-gost-r','kazakhstan-gost-k') ORDER BY p.slug, pt.locale;
