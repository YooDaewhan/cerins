-- 0129: GOST UZ (Uzbekistan) / TDS (Turkmenistan): noi dung viet lai theo van ban chinh thong (Brian duyet 08/12/2026), 7 ngon ngu,
--   luu do kieu moi (steps ribbon / frame). UZ: Luat ZRU-819/2023, NQ 43/2021, NQ 502/2024. TM: Luat 459-IV/2013, Lenh 161-is/2021.
--   Nguon: db/content/cert-<slug>-<ngon ngu>.html. Sao luu: bk_0129_page_translations. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0129_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('uzbekistan-gust-uz','turkmenistan-tds');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST UZ는 우즈베키스탄의 의무 적합성 인증을 일컫는 통칭입니다. 우즈베키스탄은 유라시아경제연합 회원국이 아니므로(2020년 12월 11일부터 옵서버국일 뿐) 자체 기술규정과 적합성 확인 절차를 적용합니다.</p>
<h2>현행 법적 근거</h2>
<p>2023년 8월 29일부터 우즈베키스탄의 인증은 2023년 2월 27일 자 기술규제법 제ZRU-819호에 따라 시행됩니다. 이 법은 1993년 제품 및 서비스 인증법, 2009년 기술규제법, 2013년 적합성 평가법을 대체했습니다. 주요 하위 법령:</p>
<ul>
<li>2021년 1월 30일 자 내각 결의 제43호: 의무 적합성 확인 대상 제품 목록으로, 인증서가 필요한 그룹과 적합성 선언만으로 충분한 그룹으로 나뉩니다.</li>
<li>2024년 8월 14일 자 내각 결의 제502호(2024년 11월 15일 시행): 제품 국가 등록 및 적합성 확인 절차에 관한 규정.</li>
<li>2023년 2월 27일 자 적합성평가기관 인정법 제ZRU-820호.</li>
</ul>
<p>많은 옛 자료에서 여전히 인용하는 2004년 7월 6일 자 결의 제318호는 2026년 9월 9일부로 효력을 상실했습니다. 관할 기관은 우즈베키스탄 기술규제청입니다. 인증기관과 시험소는 우즈베키스탄 인정센터가 인정합니다.</p>
<h2>인증인가, 적합성 선언인가?</h2>
<p>ZRU-819법은 의무 적합성 확인의 두 가지 형태로 인증과 적합성 선언을 규정하며, 두 형태는 동일한 법적 효력을 가집니다(제23조, 제24조). 이 밖에 기업은 자발적 인증을 받을 수 있습니다.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>적합성 인증</th><th>적합성 선언</th></tr></thead>
<tbody>
<tr><td>확인 주체</td><td>인정받은 인증기관이 신청인과의 계약에 따라 인증서 발급(제27조)</td><td>제조자, 권한을 위임받은 자, 판매자 또는 수입자가 직접 선언(제26조)</td></tr>
<tr><td>등록</td><td>등록부에 기재</td><td>인정받은 기관이 등록부에 등록하면 효력 발생</td></tr>
<tr><td>유효기간</td><td>로트: 제품의 사용기한 또는 보증기간에 따름. 양산: 3년(결의 제502호)</td><td>적용 기술규정에 따름</td></tr>
</tbody>
</table>
<h2>주요 국가 기술규정</h2>
<p>우즈베키스탄은 국가 기술규정(UzTR)을 내각 결의로 제정합니다. 기계·설비 관련 주요 규정:</p>
<table class="tbl-nb">
<thead><tr><th>규정</th><th>대상</th><th>결의</th></tr></thead>
<tbody>
<tr><td>UzTR.216-042:2025</td><td>저전압 전기설비</td><td>2025년 4월 9일 자 제216호</td></tr>
<tr><td>UzTR.389-010:2016</td><td>전자파 적합성</td><td>2016년 11월 21일 자 제389호</td></tr>
<tr><td>UzTR.493-019:2025</td><td>압력 설비</td><td>2025년 8월 4일 자 제493호</td></tr>
<tr><td>UzTR.2-029:2025</td><td>폭발성 분위기에서 사용하는 설비</td><td>2025년 1월 6일 자 제2호</td></tr>
<tr><td>UzTR.430-025:2025</td><td>승강기, 2026년 7월 1일부터 적용</td><td>2025년 7월 12일 자 제430호</td></tr>
<tr><td>UzTR.517-046:2025</td><td>전기·전자제품의 유해물질 사용 제한</td><td>2025년 8월 15일 자 제517호</td></tr>
</tbody>
</table>
<p>2026년 2월 16일 자 대통령령 제PF-25호에 따라 우즈베키스탄은 2027년 1월 1일부터 국가 적합성 마크 "Conformity Uzbekistan"(CUz)을 적용합니다.</p>
<h2>GOST UZ 인증 절차</h2>
<ol class="steps ribbon">
<li><span class="n">1</span><b>요건 확인</b><small>결의 제43호 목록 해당 여부, 적용 UzTR 규정, 인증 또는 선언</small></li>
<li><span class="n">2</span><b>서류 제출</b><small>인정받은 인증기관과의 계약, 기술문서</small></li>
<li><span class="n">3</span><b>시험 및 평가</b><small>시료 시험; 인증 스킴에서 요구하는 경우 생산 평가</small></li>
<li class="hl"><span class="n">4</span><b>발급 및 등록</b><small>인증서 발급 및 등록부 기재</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'uzbekistan-gust-uz' AND pt.locale = 'ko';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'en', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'uzbekistan-gust-uz' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'en');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST UZ is the common name for mandatory conformity certification in Uzbekistan. Uzbekistan is not a member of the Eurasian Economic Union (it has been an observer only since 11 December 2020), so it applies its own technical regulations and conformity confirmation procedures.</p>
<h2>Current Legal Framework</h2>
<p>Since 29 August 2023, certification in Uzbekistan has been carried out under Law No. ZRU-819 of 27 February 2023 on Technical Regulation. This law replaced the 1993 Law on Certification of Products and Services, the 2009 Law on Technical Regulation and the 2013 Law on Conformity Assessment. The main implementing acts:</p>
<ul>
<li>Cabinet of Ministers Resolution No. 43 of 30 January 2021: the list of products subject to mandatory conformity confirmation, divided into a group requiring a certificate and a group requiring only a declaration of conformity.</li>
<li>Cabinet of Ministers Resolution No. 502 of 14 August 2024, in force from 15 November 2024: regulation on state registration of products and conformity confirmation procedures.</li>
<li>Law No. ZRU-820 of 27 February 2023 on Accreditation of Conformity Assessment Bodies.</li>
</ul>
<p>Resolution No. 318 of 6 July 2004, still cited in many older documents, ceased to be in force on 9 September 2026. The competent authority is the Uzbek Agency for Technical Regulation. Certification bodies and testing laboratories are accredited by the Accreditation Center of Uzbekistan.</p>
<h2>Certification or Declaration of Conformity?</h2>
<p>Law ZRU-819 provides for two forms of mandatory conformity confirmation: certification and declaration of conformity, which have equal legal force (Articles 23 and 24). Companies may also apply for voluntary certification.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>Certification of conformity</th><th>Declaration of conformity</th></tr></thead>
<tbody>
<tr><td>Who confirms</td><td>An accredited certification body issues the certificate under a contract with the applicant (Article 27)</td><td>The manufacturer, authorized representative, seller or importer declares conformity itself (Article 26)</td></tr>
<tr><td>Registration</td><td>Entered in the register</td><td>Takes effect once registered in the register by an accredited body</td></tr>
<tr><td>Validity</td><td>Batch: according to the product\'s shelf life or warranty period. Serial production: 3 years (Resolution 502)</td><td>According to the applicable technical regulation</td></tr>
</tbody>
</table>
<h2>Common National Technical Regulations</h2>
<p>Uzbekistan adopts national technical regulations (designated UzTR) by resolutions of the Cabinet of Ministers. Some regulations for machinery and equipment:</p>
<table class="tbl-nb">
<thead><tr><th>Regulation</th><th>Scope</th><th>Resolution</th></tr></thead>
<tbody>
<tr><td>UzTR.216-042:2025</td><td>Low-voltage electrical equipment</td><td>No. 216 of 9 April 2025</td></tr>
<tr><td>UzTR.389-010:2016</td><td>Electromagnetic compatibility</td><td>No. 389 of 21 November 2016</td></tr>
<tr><td>UzTR.493-019:2025</td><td>Pressure equipment</td><td>No. 493 of 4 August 2025</td></tr>
<tr><td>UzTR.2-029:2025</td><td>Equipment for use in explosive atmospheres</td><td>No. 2 of 6 January 2025</td></tr>
<tr><td>UzTR.430-025:2025</td><td>Lifts, applicable from 1 July 2026</td><td>No. 430 of 12 July 2025</td></tr>
<tr><td>UzTR.517-046:2025</td><td>Restriction of hazardous substances in electrical and electronic products</td><td>No. 517 of 15 August 2025</td></tr>
</tbody>
</table>
<p>Under Presidential Decree No. PF-25 of 16 February 2026, from 1 January 2027 Uzbekistan applies the national conformity mark "Conformity Uzbekistan" (CUz).</p>
<h2>GOST UZ Certification Process</h2>
<ol class="steps ribbon">
<li><span class="n">1</span><b>Define Requirements</b><small>Whether the product is on the Resolution 43 list, the applicable UzTR regulation, certification or declaration</small></li>
<li><span class="n">2</span><b>Submit Documents</b><small>Contract with an accredited certification body, technical documentation</small></li>
<li><span class="n">3</span><b>Testing And Assessment</b><small>Sample testing; production assessment if required by the certification scheme</small></li>
<li class="hl"><span class="n">4</span><b>Issue And Register</b><small>Certificate issued and entered in the register</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'uzbekistan-gust-uz' AND pt.locale = 'en';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'vi', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'uzbekistan-gust-uz' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'vi');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST UZ là cách gọi quen thuộc của chứng nhận hợp quy bắt buộc tại Uzbekistan. Uzbekistan không phải thành viên Liên minh Kinh tế Á-Âu (chỉ là quan sát viên từ ngày 11/12/2020), vì vậy áp dụng quy chuẩn kỹ thuật và thủ tục xác nhận sự phù hợp riêng của mình.</p>
<h2>Cơ Sở Pháp Lý Hiện Hành</h2>
<p>Từ ngày 29/08/2023, chứng nhận tại Uzbekistan thực hiện theo Luật số ZRU-819 ngày 27/02/2023 về quản lý kỹ thuật. Luật này thay thế Luật về chứng nhận sản phẩm và dịch vụ năm 1993, Luật về quản lý kỹ thuật năm 2009 và Luật về đánh giá sự phù hợp năm 2013. Các văn bản hướng dẫn chính:</p>
<ul>
<li>Nghị quyết số 43 ngày 30/01/2021 của Nội các: danh mục sản phẩm phải xác nhận sự phù hợp bắt buộc, chia thành nhóm phải có giấy chứng nhận và nhóm chỉ cần tuyên bố hợp quy.</li>
<li>Nghị quyết số 502 ngày 14/08/2024 của Nội các, hiệu lực từ 15/11/2024: quy chế đăng ký nhà nước sản phẩm và thủ tục xác nhận sự phù hợp.</li>
<li>Luật số ZRU-820 ngày 27/02/2023 về công nhận tổ chức đánh giá sự phù hợp.</li>
</ul>
<p>Nghị quyết số 318 ngày 06/07/2004 mà nhiều tài liệu cũ còn dẫn đã hết hiệu lực từ ngày 09/09/2026. Cơ quan có thẩm quyền là Cơ quan Quản lý Kỹ thuật Uzbekistan. Tổ chức chứng nhận và phòng thử nghiệm do Trung tâm Công nhận Uzbekistan công nhận.</p>
<h2>Chứng Nhận Hay Tuyên Bố Hợp Quy?</h2>
<p>Luật ZRU-819 quy định hai hình thức xác nhận sự phù hợp bắt buộc: chứng nhận và tuyên bố hợp quy, có giá trị pháp lý như nhau (Điều 23, 24). Ngoài ra doanh nghiệp có thể xin chứng nhận tự nguyện.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>Chứng nhận hợp quy</th><th>Tuyên bố hợp quy</th></tr></thead>
<tbody>
<tr><td>Ai xác nhận</td><td>Tổ chức chứng nhận được công nhận cấp giấy chứng nhận theo hợp đồng với người nộp đơn (Điều 27)</td><td>Nhà sản xuất, người được ủy quyền, người bán hoặc nhà nhập khẩu tự tuyên bố (Điều 26)</td></tr>
<tr><td>Đăng ký</td><td>Ghi vào sổ đăng ký</td><td>Có hiệu lực khi được tổ chức được công nhận đăng ký vào sổ đăng ký</td></tr>
<tr><td>Thời hạn</td><td>Lô hàng: theo hạn sử dụng hoặc thời hạn bảo hành của sản phẩm. Sản xuất hàng loạt: 3 năm (Nghị quyết 502)</td><td>Theo quy chuẩn kỹ thuật áp dụng</td></tr>
</tbody>
</table>
<h2>Quy Chuẩn Kỹ Thuật Quốc Gia Thường Gặp</h2>
<p>Uzbekistan ban hành các quy chuẩn kỹ thuật quốc gia (ký hiệu UzTR) bằng nghị quyết của Nội các. Một số quy chuẩn với máy móc, thiết bị:</p>
<table class="tbl-nb">
<thead><tr><th>Quy chuẩn</th><th>Đối tượng</th><th>Nghị quyết</th></tr></thead>
<tbody>
<tr><td>UzTR.216-042:2025</td><td>Thiết bị điện hạ áp</td><td>Số 216 ngày 09/04/2025</td></tr>
<tr><td>UzTR.389-010:2016</td><td>Tương thích điện từ</td><td>Số 389 ngày 21/11/2016</td></tr>
<tr><td>UzTR.493-019:2025</td><td>Thiết bị làm việc dưới áp suất</td><td>Số 493 ngày 04/08/2025</td></tr>
<tr><td>UzTR.2-029:2025</td><td>Thiết bị dùng trong môi trường dễ nổ</td><td>Số 2 ngày 06/01/2025</td></tr>
<tr><td>UzTR.430-025:2025</td><td>Thang máy, áp dụng từ 01/07/2026</td><td>Số 430 ngày 12/07/2025</td></tr>
<tr><td>UzTR.517-046:2025</td><td>Hạn chế chất độc hại trong sản phẩm điện, điện tử</td><td>Số 517 ngày 15/08/2025</td></tr>
</tbody>
</table>
<p>Theo Sắc lệnh số PF-25 ngày 16/02/2026 của Tổng thống, từ ngày 01/01/2027 Uzbekistan áp dụng dấu phù hợp quốc gia "Conformity Uzbekistan" (CUz).</p>
<h2>Quy Trình Chứng Nhận GOST UZ</h2>
<ol class="steps ribbon">
<li><span class="n">1</span><b>Xác Định Yêu Cầu</b><small>Sản phẩm thuộc danh mục Nghị quyết 43, quy chuẩn UzTR áp dụng, chứng nhận hay tuyên bố</small></li>
<li><span class="n">2</span><b>Nộp Hồ Sơ</b><small>Hợp đồng với tổ chức chứng nhận được công nhận, hồ sơ kỹ thuật</small></li>
<li><span class="n">3</span><b>Thử Nghiệm Và Đánh Giá</b><small>Thử mẫu; đánh giá sản xuất nếu sơ đồ chứng nhận yêu cầu</small></li>
<li class="hl"><span class="n">4</span><b>Cấp Và Đăng Ký</b><small>Cấp giấy chứng nhận và ghi vào sổ đăng ký</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'uzbekistan-gust-uz' AND pt.locale = 'vi';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ru', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'uzbekistan-gust-uz' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ru');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST UZ — общепринятое название обязательной сертификации соответствия в Узбекистане. Узбекистан не является членом Евразийского экономического союза (с 11/12/2020 — только государство-наблюдатель), поэтому применяет собственные технические регламенты и процедуры подтверждения соответствия.</p>
<h2>Действующая правовая база</h2>
<p>С 29/08/2023 сертификация в Узбекистане осуществляется в соответствии с Законом «О техническом регулировании» № ЗРУ-819 от 27/02/2023. Этот закон заменил Закон «О сертификации продукции и услуг» 1993 года, Закон «О техническом регулировании» 2009 года и Закон «Об оценке соответствия» 2013 года. Основные подзаконные акты:</p>
<ul>
<li>Постановление Кабинета Министров № 43 от 30/01/2021: перечень продукции, подлежащей обязательному подтверждению соответствия, разделённый на группу, требующую сертификата соответствия, и группу, для которой достаточно декларации о соответствии.</li>
<li>Постановление Кабинета Министров № 502 от 14/08/2024, вступившее в силу 15/11/2024: положение о государственной регистрации продукции и порядке подтверждения соответствия.</li>
<li>Закон «Об аккредитации органов по оценке соответствия» № ЗРУ-820 от 27/02/2023.</li>
</ul>
<p>Постановление № 318 от 06/07/2004, на которое ещё ссылаются многие старые документы, утратило силу с 09/09/2026. Уполномоченный орган — Узбекское агентство по техническому регулированию. Органы по сертификации и испытательные лаборатории аккредитует Центр аккредитации Узбекистана.</p>
<h2>Сертификация или декларирование?</h2>
<p>Закон ЗРУ-819 предусматривает две формы обязательного подтверждения соответствия: сертификацию и декларирование соответствия, имеющие равную юридическую силу (статьи 23, 24). Кроме того, предприятие может пройти добровольную сертификацию.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>Сертификат соответствия</th><th>Декларация о соответствии</th></tr></thead>
<tbody>
<tr><td>Кто подтверждает</td><td>Аккредитованный орган по сертификации выдаёт сертификат по договору с заявителем (статья 27)</td><td>Изготовитель, уполномоченное лицо, продавец или импортёр принимает декларацию самостоятельно (статья 26)</td></tr>
<tr><td>Регистрация</td><td>Вносится в реестр</td><td>Вступает в силу после регистрации в реестре аккредитованным органом</td></tr>
<tr><td>Срок действия</td><td>Партия: по сроку годности или гарантийному сроку продукции. Серийное производство: 3 года (Постановление № 502)</td><td>В соответствии с применимым техническим регламентом</td></tr>
</tbody>
</table>
<h2>Часто применяемые национальные технические регламенты</h2>
<p>Узбекистан утверждает национальные технические регламенты (обозначение UzTR) постановлениями Кабинета Министров. Некоторые регламенты для машин и оборудования:</p>
<table class="tbl-nb">
<thead><tr><th>Регламент</th><th>Объект</th><th>Постановление</th></tr></thead>
<tbody>
<tr><td>UzTR.216-042:2025</td><td>Низковольтное электрооборудование</td><td>№ 216 от 09/04/2025</td></tr>
<tr><td>UzTR.389-010:2016</td><td>Электромагнитная совместимость</td><td>№ 389 от 21/11/2016</td></tr>
<tr><td>UzTR.493-019:2025</td><td>Оборудование, работающее под избыточным давлением</td><td>№ 493 от 04/08/2025</td></tr>
<tr><td>UzTR.2-029:2025</td><td>Оборудование для работы во взрывоопасных средах</td><td>№ 2 от 06/01/2025</td></tr>
<tr><td>UzTR.430-025:2025</td><td>Лифты, применяется с 01/07/2026</td><td>№ 430 от 12/07/2025</td></tr>
<tr><td>UzTR.517-046:2025</td><td>Ограничение применения опасных веществ в изделиях электротехники и радиоэлектроники</td><td>№ 517 от 15/08/2025</td></tr>
</tbody>
</table>
<p>Согласно Указу Президента № УП-25 от 16/02/2026, с 01/01/2027 в Узбекистане применяется национальный знак соответствия «Conformity Uzbekistan» (CUz).</p>
<h2>Процесс сертификации GOST UZ</h2>
<ol class="steps ribbon">
<li><span class="n">1</span><b>Определение требований</b><small>Входит ли продукция в перечень Постановления № 43, применимый регламент UzTR, сертификация или декларирование</small></li>
<li><span class="n">2</span><b>Подача документов</b><small>Договор с аккредитованным органом по сертификации, техническая документация</small></li>
<li><span class="n">3</span><b>Испытания и оценка</b><small>Испытания образцов; анализ производства, если этого требует схема сертификации</small></li>
<li class="hl"><span class="n">4</span><b>Выдача и регистрация</b><small>Выдача сертификата соответствия и внесение в реестр</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'uzbekistan-gust-uz' AND pt.locale = 'ru';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'kk', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'uzbekistan-gust-uz' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'kk');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST UZ – Өзбекстандағы міндетті сәйкестік сертификаттауының жалпы қабылданған атауы. Өзбекстан Еуразиялық экономикалық одақтың мүшесі емес (11/12/2020 бастап тек байқаушы мемлекет), сондықтан өзінің техникалық регламенттері мен сәйкестікті растау рәсімдерін қолданады.</p>
<h2>Қолданыстағы құқықтық негіз</h2>
<p>29/08/2023 бастап Өзбекстанда сертификаттау 27/02/2023 № ЗРУ-819 «Техникалық реттеу туралы» Заңға сәйкес жүргізіледі. Бұл заң 1993 жылғы «Өнімдер мен қызметтерді сертификаттау туралы» Заңның, 2009 жылғы «Техникалық реттеу туралы» Заңның және 2013 жылғы «Сәйкестікті бағалау туралы» Заңның орнына қабылданды. Негізгі заңға тәуелді актілер:</p>
<ul>
<li>Министрлер Кабинетінің 30/01/2021 № 43 қаулысы: сәйкестігі міндетті растауға жататын өнімдер тізбесі, ол сәйкестік сертификаты талап етілетін топқа және тек сәйкестік туралы декларация жеткілікті топқа бөлінген.</li>
<li>Министрлер Кабинетінің 14/08/2024 № 502 қаулысы, 15/11/2024 бастап күшіне енген: өнімдерді мемлекеттік тіркеу және сәйкестікті растау тәртібі туралы ереже.</li>
<li>27/02/2023 № ЗРУ-820 «Сәйкестікті бағалау жөніндегі органдарды аккредиттеу туралы» Заң.</li>
</ul>
<p>Көптеген ескі құжаттарда әлі де сілтеме жасалатын 06/07/2004 № 318 қаулы 09/09/2026 бастап күшін жойды. Уәкілетті орган – Өзбекстанның Техникалық реттеу агенттігі. Сертификаттау жөніндегі органдар мен сынақ зертханаларын Өзбекстанның Аккредиттеу орталығы аккредиттейді.</p>
<h2>Сертификаттау ма, әлде декларациялау ма?</h2>
<p>ЗРУ-819 Заңы сәйкестікті міндетті растаудың екі нысанын көздейді: сертификаттау және сәйкестікті декларациялау, олардың заңдық күші бірдей (23, 24-баптар). Бұдан басқа, кәсіпорын ерікті сертификаттаудан өте алады.</p>
<table class="tbl-nb">
<thead><tr><th></th><th>Сәйкестік сертификаты</th><th>Сәйкестік туралы декларация</th></tr></thead>
<tbody>
<tr><td>Кім растайды</td><td>Аккредиттелген сертификаттау жөніндегі орган өтініш берушімен шарт бойынша сертификат береді (27-бап)</td><td>Дайындаушы, уәкілетті тұлға, сатушы немесе импорттаушы өзі декларациялайды (26-бап)</td></tr>
<tr><td>Тіркеу</td><td>Тізілімге енгізіледі</td><td>Аккредиттелген орган тізілімге тіркегеннен кейін күшіне енеді</td></tr>
<tr><td>Жарамдылық мерзімі</td><td>Партия: өнімнің жарамдылық мерзімі немесе кепілдік мерзімі бойынша. Сериялық өндіріс: 3 жыл (№ 502 қаулы)</td><td>Қолданылатын техникалық регламентке сәйкес</td></tr>
</tbody>
</table>
<h2>Жиі кездесетін ұлттық техникалық регламенттер</h2>
<p>Өзбекстан ұлттық техникалық регламенттерді (UzTR белгісімен) Министрлер Кабинетінің қаулыларымен бекітеді. Машиналар мен жабдықтарға арналған кейбір регламенттер:</p>
<table class="tbl-nb">
<thead><tr><th>Регламент</th><th>Объект</th><th>Қаулы</th></tr></thead>
<tbody>
<tr><td>UzTR.216-042:2025</td><td>Төмен вольтты электр жабдықтары</td><td>09/04/2025 № 216</td></tr>
<tr><td>UzTR.389-010:2016</td><td>Электрмагниттік үйлесімділік</td><td>21/11/2016 № 389</td></tr>
<tr><td>UzTR.493-019:2025</td><td>Артық қысыммен жұмыс істейтін жабдықтар</td><td>04/08/2025 № 493</td></tr>
<tr><td>UzTR.2-029:2025</td><td>Жарылыс қаупі бар ортада жұмыс істеуге арналған жабдықтар</td><td>06/01/2025 № 2</td></tr>
<tr><td>UzTR.430-025:2025</td><td>Лифтілер, 01/07/2026 бастап қолданылады</td><td>12/07/2025 № 430</td></tr>
<tr><td>UzTR.517-046:2025</td><td>Электротехникалық және радиоэлектрондық бұйымдарда қауіпті заттарды қолдануды шектеу</td><td>15/08/2025 № 517</td></tr>
</tbody>
</table>
<p>Президенттің 16/02/2026 № УП-25 Жарлығына сәйкес, 01/01/2027 бастап Өзбекстанда «Conformity Uzbekistan» (CUz) ұлттық сәйкестік белгісі қолданылады.</p>
<h2>GOST UZ сертификаттау процесі</h2>
<ol class="steps ribbon">
<li><span class="n">1</span><b>Талаптарды анықтау</b><small>Өнімнің № 43 қаулы тізбесіне кіретіні, қолданылатын UzTR регламенті, сертификаттау немесе декларациялау</small></li>
<li><span class="n">2</span><b>Құжаттарды тапсыру</b><small>Аккредиттелген сертификаттау жөніндегі органмен шарт, техникалық құжаттама</small></li>
<li><span class="n">3</span><b>Сынақтар және бағалау</b><small>Үлгілерді сынау; сертификаттау схемасы талап етсе, өндірісті бағалау</small></li>
<li class="hl"><span class="n">4</span><b>Беру және тіркеу</b><small>Сәйкестік сертификатын беру және тізілімге енгізу</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'uzbekistan-gust-uz' AND pt.locale = 'kk';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'zh', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'uzbekistan-gust-uz' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'zh');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST UZ 是乌兹别克斯坦强制性合格认证的通称。乌兹别克斯坦不是欧亚经济联盟成员国（自2020年12月11日起仅为观察员国），因此适用本国的技术法规和合格确认程序。</p>
<h2>现行法律依据</h2>
<p>自2023年8月29日起，乌兹别克斯坦的认证依据2023年2月27日第ZRU-819号《技术监管法》实施。该法取代了1993年《产品和服务认证法》、2009年《技术监管法》和2013年《合格评定法》。主要配套法规：</p>
<ul>
<li>2021年1月30日内阁第43号决议：须进行强制性合格确认的产品清单，分为须取得证书的类别和仅须合格声明的类别。</li>
<li>2024年8月14日内阁第502号决议，自2024年11月15日起生效：产品国家注册及合格确认程序条例。</li>
<li>2023年2月27日第ZRU-820号《合格评定机构认可法》。</li>
</ul>
<p>许多旧资料仍在引用的2004年7月6日第318号决议已于2026年9月9日失效。主管机关为乌兹别克斯坦技术监管署。认证机构和检测实验室由乌兹别克斯坦认可中心认可。</p>
<h2>认证还是合格声明？</h2>
<p>ZRU-819法规定了强制性合格确认的两种形式：认证和合格声明，二者具有同等法律效力（第23条、第24条）。此外，企业也可以申请自愿认证。</p>
<table class="tbl-nb">
<thead><tr><th></th><th>合格认证</th><th>合格声明</th></tr></thead>
<tbody>
<tr><td>确认主体</td><td>经认可的认证机构根据与申请人签订的合同颁发证书（第27条）</td><td>制造商、授权人、销售商或进口商自行声明（第26条）</td></tr>
<tr><td>注册</td><td>录入登记册</td><td>经认可机构在登记册中注册后生效</td></tr>
<tr><td>有效期</td><td>批次：按产品的保质期或保修期。批量生产：3年（第502号决议）</td><td>按所适用的技术法规</td></tr>
</tbody>
</table>
<h2>常见国家技术法规</h2>
<p>乌兹别克斯坦通过内阁决议颁布国家技术法规（代号UzTR）。部分适用于机械设备的法规：</p>
<table class="tbl-nb">
<thead><tr><th>法规</th><th>对象</th><th>决议</th></tr></thead>
<tbody>
<tr><td>UzTR.216-042:2025</td><td>低压电气设备</td><td>2025年4月9日第216号</td></tr>
<tr><td>UzTR.389-010:2016</td><td>电磁兼容</td><td>2016年11月21日第389号</td></tr>
<tr><td>UzTR.493-019:2025</td><td>承压设备</td><td>2025年8月4日第493号</td></tr>
<tr><td>UzTR.2-029:2025</td><td>爆炸性环境用设备</td><td>2025年1月6日第2号</td></tr>
<tr><td>UzTR.430-025:2025</td><td>电梯，自2026年7月1日起适用</td><td>2025年7月12日第430号</td></tr>
<tr><td>UzTR.517-046:2025</td><td>电气电子产品中有害物质的限制使用</td><td>2025年8月15日第517号</td></tr>
</tbody>
</table>
<p>根据2026年2月16日第PF-25号总统令，乌兹别克斯坦自2027年1月1日起采用国家合格标志"Conformity Uzbekistan"（CUz）。</p>
<h2>GOST UZ 认证流程</h2>
<ol class="steps ribbon">
<li><span class="n">1</span><b>确定要求</b><small>产品是否列入第43号决议清单、适用的UzTR法规、认证或声明</small></li>
<li><span class="n">2</span><b>提交文件</b><small>与经认可的认证机构签订合同，技术文件</small></li>
<li><span class="n">3</span><b>检测与评估</b><small>样品检测；认证模式要求时进行生产评估</small></li>
<li class="hl"><span class="n">4</span><b>发证与注册</b><small>颁发证书并录入登记册</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'uzbekistan-gust-uz' AND pt.locale = 'zh';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ja', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'uzbekistan-gust-uz' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ja');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">GOST UZは、ウズベキスタンにおける強制適合性認証の通称です。ウズベキスタンはユーラシア経済連合の加盟国ではない（2020年12月11日以降オブザーバー国にとどまる）ため、独自の技術規則と適合性確認手続を適用しています。</p>
<h2>現行の法的根拠</h2>
<p>2023年8月29日以降、ウズベキスタンの認証は2023年2月27日付技術規制法第ZRU-819号に基づいて実施されています。同法は、1993年の製品・サービス認証法、2009年の技術規制法、2013年の適合性評価法に代わるものです。主な下位法令：</p>
<ul>
<li>2021年1月30日付内閣決議第43号：強制適合性確認の対象製品リスト。認証書が必要なグループと適合宣言のみで足りるグループに分かれています。</li>
<li>2024年8月14日付内閣決議第502号（2024年11月15日施行）：製品の国家登録および適合性確認手続に関する規程。</li>
<li>2023年2月27日付適合性評価機関の認定に関する法律第ZRU-820号。</li>
</ul>
<p>多くの古い資料でいまだに引用されている2004年7月6日付決議第318号は、2026年9月9日をもって失効しました。所管機関はウズベキスタン技術規制庁です。認証機関と試験所はウズベキスタン認定センターが認定します。</p>
<h2>認証か、適合宣言か</h2>
<p>ZRU-819法は、強制適合性確認の形式として認証と適合宣言の2つを定めており、両者は同等の法的効力を有します（第23条、第24条）。このほか、企業は任意認証を受けることもできます。</p>
<table class="tbl-nb">
<thead><tr><th></th><th>適合性認証</th><th>適合宣言</th></tr></thead>
<tbody>
<tr><td>確認する者</td><td>認定を受けた認証機関が申請者との契約に基づき認証書を発行（第27条）</td><td>製造者、授権代理人、販売者または輸入者が自ら宣言（第26条）</td></tr>
<tr><td>登録</td><td>登録簿に記載</td><td>認定を受けた機関が登録簿に登録した時点で効力発生</td></tr>
<tr><td>有効期間</td><td>ロット：製品の使用期限または保証期間による。量産：3年（決議第502号）</td><td>適用される技術規則による</td></tr>
</tbody>
</table>
<h2>主な国家技術規則</h2>
<p>ウズベキスタンは国家技術規則（記号UzTR）を内閣決議により制定しています。機械・設備に関する主な規則：</p>
<table class="tbl-nb">
<thead><tr><th>規則</th><th>対象</th><th>決議</th></tr></thead>
<tbody>
<tr><td>UzTR.216-042:2025</td><td>低電圧電気機器</td><td>2025年4月9日付第216号</td></tr>
<tr><td>UzTR.389-010:2016</td><td>電磁両立性</td><td>2016年11月21日付第389号</td></tr>
<tr><td>UzTR.493-019:2025</td><td>圧力機器</td><td>2025年8月4日付第493号</td></tr>
<tr><td>UzTR.2-029:2025</td><td>爆発性雰囲気で使用する機器</td><td>2025年1月6日付第2号</td></tr>
<tr><td>UzTR.430-025:2025</td><td>昇降機、2026年7月1日から適用</td><td>2025年7月12日付第430号</td></tr>
<tr><td>UzTR.517-046:2025</td><td>電気・電子製品における有害物質の使用制限</td><td>2025年8月15日付第517号</td></tr>
</tbody>
</table>
<p>2026年2月16日付大統領令第PF-25号により、ウズベキスタンは2027年1月1日から国家適合マーク「Conformity Uzbekistan」（CUz）を適用します。</p>
<h2>GOST UZ認証の流れ</h2>
<ol class="steps ribbon">
<li><span class="n">1</span><b>要求事項の確認</b><small>製品が決議第43号のリストに該当するか、適用されるUzTR規則、認証か宣言か</small></li>
<li><span class="n">2</span><b>書類の提出</b><small>認定を受けた認証機関との契約、技術文書</small></li>
<li><span class="n">3</span><b>試験と評価</b><small>サンプル試験；認証スキームで求められる場合は製造評価</small></li>
<li class="hl"><span class="n">4</span><b>発行と登録</b><small>認証書の発行と登録簿への記載</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'uzbekistan-gust-uz' AND pt.locale = 'ja';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TDS는 투르크메니스탄 국가표준의 기호이므로, 투르크메니스탄의 적합성 인증은 흔히 TDS 인증이라고 부릅니다. 투르크메니스탄은 유라시아경제연합 회원국이 아니며 자체 인증 제도를 운영하고, 이는 국가기관 Türkmenstandartlary가 관리합니다.</p>
<h2>법적 근거</h2>
<ul>
<li>2013년 12월 18일 인증에 관한 법률 제459-IV호(최종 개정 2020년 8월 22일). 1993년 제품 및 서비스 인증에 관한 법률을 대체했습니다.</li>
<li>Türkmenstandartlary의 2021년 5월 17일 명령 제161-iş호로 승인된 제품 인증 절차(법무부 2021년 6월 25일 제1482호 등록), 2022년 및 2025년 개정.</li>
<li>2012년 10월 19일 표준화에 관한 법률 제343-IV호 및 2012년 10월 19일 측정 단일성 보장에 관한 법률 제342-IV호.</li>
</ul>
<p>Türkmenstandartlary는 권한 있는 기관으로서 인증을 조직하고, 절차를 정하며, 외국 인증을 인정하고, 인증 국가등록부를 관리합니다(인증에 관한 법률 제12조).</p>
<h2>어떤 제품이 인증 대상입니까?</h2>
<p>투르크메니스탄에서 생산된 제품과 투르크메니스탄으로 수입되는 제품 모두 인증 대상입니다(제14조). 상업용 수입품에 대한 한정 목록은 없습니다. 법률은 수출품, 상업 목적이 아닌 개인 물품, 통과 물품, 일시 수입 및 이와 유사한 세관 절차 등 일부 경우에 대해 인증을 면제합니다.</p>
<p>인증서는 신고서와 함께 세관에 제출되며 수입 허가를 위한 필수 서류입니다(제16조). 인증서가 없는 제품은 광고하거나 판매할 수 없으며, 투르크메니스탄으로 물품을 공급하는 계약에는 제품의 품질과 안전을 증명하는 서류를 규정해야 합니다.</p>
<h2>유효 기간</h2>
<table class="tbl-nb">
<thead><tr><th>구분</th><th>기간</th></tr></thead>
<tbody>
<tr><td>수입품</td><td>제품 표준에 따라 건별로 정하며, 제품의 보관·판매·사용 기한을 초과할 수 없음</td></tr>
<tr><td>투르크메니스탄 내 생산</td><td>최대 3년, 최소 연 1회 사후관리</td></tr>
</tbody>
</table>
<p>따라서 수입품 인증서는 특정 화물(로트)에 연결되며 이후 화물에 다시 사용할 수 없습니다.</p>
<h2>외국 인증의 인정</h2>
<p>외국에서 발급된 품질·안전 증명 서류는 투르크메니스탄이 가입한 국제조약에 따라 인정되며, 조약이 없는 경우 Türkmenstandartlary의 절차에 따라 인정됩니다(제18조). 인정되는 경우에도 제품은 식별 및 외관 검사를 받고 시험을 받을 수 있으며, 신청인은 투르크메니스탄 인증서를 받습니다.</p>
<h2>측정기기</h2>
<p>측정기기는 시험을 바탕으로 형식 승인을 받아 측정기기 국가등록부에 등재되어야 합니다. 등록부에 등재되지 않은 측정기기는 사용하거나 판매할 수 없습니다(법률 제342-IV호 제16조). 시험은 제조사 공장 또는 외국의 인정받은 시험소에서 실시할 수 있습니다.</p>
<h2>수입품 인증 절차</h2>
<ol class="steps frame">
<li><span class="n">1</span><b>계약 및 서류</b><small>품질·안전 서류를 규정한 계약서, 인보이스, 세관 신고서</small></li>
<li><span class="n">2</span><b>신청</b><small>세관 검사 보고서 또는 임시 보관 서류를 첨부하여 Türkmenstandartlary에 제출</small></li>
<li><span class="n">3</span><b>식별 및 시험</b><small>식별, 외관 검사, 필요 시 시험, 외국 서류 인정 가능</small></li>
<li class="hl"><span class="n">4</span><b>발급 및 통관</b><small>인증서 발급, 국가등록부 등재, 신고서와 함께 세관 제출</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'turkmenistan-tds' AND pt.locale = 'ko';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'en', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'turkmenistan-tds' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'en');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TDS is the designation of the state standards of Turkmenistan, so conformity certification in Turkmenistan is commonly called TDS certification. Turkmenistan is not a member of the Eurasian Economic Union and has its own certification system, administered by the Main State Service Türkmenstandartlary.</p>
<h2>Legal Basis</h2>
<ul>
<li>Law No. 459-IV of 18 December 2013 on Certification, last amended on 22 August 2020, which replaced the 1993 law on certification of products and services.</li>
<li>Procedure for Certification of Products approved by Order No. 161-iş of Türkmenstandartlary dated 17 May 2021 (registered with the Ministry of Adalat under No. 1482 on 25 June 2021), amended in 2022 and 2025.</li>
<li>Law No. 343-IV of 19 October 2012 on Standardization and Law No. 342-IV of 19 October 2012 on Ensuring the Uniformity of Measurements.</li>
</ul>
<p>Türkmenstandartlary is the competent authority: it organizes certification, establishes the procedures, recognizes foreign certificates and maintains the State Register for Certification (Article 12 of the Law on Certification).</p>
<h2>Which Products Must Be Certified?</h2>
<p>Products manufactured in Turkmenistan and products imported into Turkmenistan are subject to certification (Article 14). There is no limited list for commercial imports. The law exempts certain cases, such as exported goods, personal goods not intended for commercial purposes, goods in transit, temporary imports and similar customs regimes.</p>
<p>The certificate is submitted to customs together with the declaration and is a mandatory document for import permission (Article 16). Products without a certificate may not be advertised or sold, and contracts for the supply of goods to Turkmenistan must provide for documents confirming the quality and safety of the products.</p>
<h2>Validity Period</h2>
<table class="tbl-nb">
<thead><tr><th>Case</th><th>Validity</th></tr></thead>
<tbody>
<tr><td>Imported goods</td><td>Set for each case according to the product standard, not exceeding the storage, sale or service life of the product</td></tr>
<tr><td>Manufactured in Turkmenistan</td><td>Up to 3 years, with surveillance at least once a year</td></tr>
</tbody>
</table>
<p>The certificate for imported goods is therefore tied to a specific consignment and cannot be reused for subsequent consignments.</p>
<h2>Recognition of Foreign Certificates</h2>
<p>Documents confirming quality and safety issued abroad are recognized under international treaties to which Turkmenistan is a party; in the absence of a treaty, recognition follows the procedure of Türkmenstandartlary (Article 18). Even when recognized, the products are still identified and visually inspected and may be tested, and the applicant still receives a certificate of Turkmenistan.</p>
<h2>Measuring Instruments</h2>
<p>Measuring instruments must undergo type approval based on tests and be entered in the State Register of Measuring Instruments. Measuring instruments not entered in the register may not be used or sold (Article 16 of Law No. 342-IV). Tests may be carried out at the manufacturer\'s plant or at an accredited laboratory abroad.</p>
<h2>Certification Process for Imported Goods</h2>
<ol class="steps frame">
<li><span class="n">1</span><b>Contract And Documents</b><small>Contract providing for quality and safety documents; invoice, customs declaration</small></li>
<li><span class="n">2</span><b>Application</b><small>Submitted to Türkmenstandartlary with the customs inspection report or temporary storage documents</small></li>
<li><span class="n">3</span><b>Identification And Testing</b><small>Identification, visual inspection; testing when needed, foreign documents may be recognized</small></li>
<li class="hl"><span class="n">4</span><b>Issuance And Customs Clearance</b><small>Certificate issued, entered in the State Register, submitted to customs with the declaration</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'turkmenistan-tds' AND pt.locale = 'en';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'vi', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'turkmenistan-tds' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'vi');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TDS là ký hiệu tiêu chuẩn nhà nước của Turkmenistan, nên chứng nhận hợp chuẩn tại Turkmenistan thường được gọi là chứng nhận TDS. Turkmenistan không thuộc Liên minh Kinh tế Á-Âu và có hệ thống chứng nhận riêng, do Cơ quan Nhà nước Türkmenstandartlary quản lý.</p>
<h2>Cơ Sở Pháp Lý</h2>
<ul>
<li>Luật số 459-IV ngày 18/12/2013 về chứng nhận, sửa đổi gần nhất ngày 22/08/2020, thay cho luật về chứng nhận sản phẩm và dịch vụ năm 1993.</li>
<li>Quy trình chứng nhận sản phẩm ban hành theo Lệnh số 161-iş ngày 17/05/2021 của Türkmenstandartlary (đăng ký tại Bộ Tư pháp số 1482 ngày 25/06/2021), sửa đổi năm 2022 và 2025.</li>
<li>Luật số 343-IV ngày 19/10/2012 về tiêu chuẩn hóa và Luật số 342-IV ngày 19/10/2012 về bảo đảm tính thống nhất của phép đo.</li>
</ul>
<p>Türkmenstandartlary là cơ quan có thẩm quyền: tổ chức chứng nhận, ban hành thủ tục, công nhận chứng nhận nước ngoài và quản lý Sổ đăng ký nhà nước về chứng nhận (Điều 12 Luật về chứng nhận).</p>
<h2>Sản Phẩm Nào Phải Chứng Nhận?</h2>
<p>Sản phẩm sản xuất tại Turkmenistan và sản phẩm nhập khẩu vào Turkmenistan đều phải chứng nhận (Điều 14). Không có danh mục giới hạn cho hàng nhập khẩu thương mại. Luật miễn chứng nhận cho một số trường hợp như hàng xuất khẩu, hàng cá nhân không nhằm mục đích kinh doanh, hàng quá cảnh, tạm nhập và các chế độ hải quan tương tự.</p>
<p>Giấy chứng nhận được nộp cho hải quan cùng tờ khai và là giấy tờ bắt buộc để được phép nhập khẩu (Điều 16). Sản phẩm chưa có giấy chứng nhận không được quảng cáo hay bán, và hợp đồng cung cấp hàng vào Turkmenistan phải quy định có tài liệu chứng minh chất lượng, an toàn của sản phẩm.</p>
<h2>Thời Hạn Hiệu Lực</h2>
<table class="tbl-nb">
<thead><tr><th>Trường hợp</th><th>Thời hạn</th></tr></thead>
<tbody>
<tr><td>Hàng nhập khẩu</td><td>Xác định cho từng trường hợp theo tiêu chuẩn của sản phẩm, không vượt quá thời hạn bảo quản, bán hoặc sử dụng của sản phẩm</td></tr>
<tr><td>Sản xuất tại Turkmenistan</td><td>Tối đa 3 năm, giám sát ít nhất mỗi năm một lần</td></tr>
</tbody>
</table>
<p>Vì vậy giấy chứng nhận cho hàng nhập khẩu gắn với lô hàng cụ thể, không dùng lại cho các lô sau.</p>
<h2>Công Nhận Chứng Nhận Nước Ngoài</h2>
<p>Tài liệu chứng minh chất lượng, an toàn cấp ở nước ngoài được công nhận theo điều ước quốc tế mà Turkmenistan tham gia; khi không có điều ước, việc công nhận theo thủ tục của Türkmenstandartlary (Điều 18). Kể cả khi công nhận, sản phẩm vẫn được nhận dạng, kiểm tra bên ngoài, có thể thử nghiệm, và người nộp đơn vẫn nhận giấy chứng nhận của Turkmenistan.</p>
<h2>Phương Tiện Đo</h2>
<p>Phương tiện đo phải được phê duyệt mẫu trên cơ sở thử nghiệm và ghi vào Sổ đăng ký nhà nước về phương tiện đo. Phương tiện đo chưa có trong sổ đăng ký thì không được sử dụng hay bán (Điều 16 Luật số 342-IV). Thử nghiệm có thể thực hiện tại nhà máy của nhà sản xuất hoặc tại phòng thử nghiệm được công nhận ở nước ngoài.</p>
<h2>Quy Trình Chứng Nhận Hàng Nhập Khẩu</h2>
<ol class="steps frame">
<li><span class="n">1</span><b>Hợp Đồng Và Chứng Từ</b><small>Hợp đồng quy định tài liệu chất lượng, an toàn; hóa đơn, tờ khai hải quan</small></li>
<li><span class="n">2</span><b>Nộp Đơn</b><small>Gửi Türkmenstandartlary kèm biên bản kiểm tra hải quan hoặc chứng từ lưu kho tạm</small></li>
<li><span class="n">3</span><b>Nhận Dạng Và Thử Nghiệm</b><small>Nhận dạng, kiểm tra bên ngoài; thử nghiệm khi cần, có thể công nhận tài liệu nước ngoài</small></li>
<li class="hl"><span class="n">4</span><b>Cấp Và Thông Quan</b><small>Cấp giấy chứng nhận, ghi vào Sổ đăng ký nhà nước, nộp hải quan cùng tờ khai</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'turkmenistan-tds' AND pt.locale = 'vi';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ru', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'turkmenistan-tds' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ru');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TDS – обозначение государственных стандартов Туркменистана, поэтому сертификацию соответствия в Туркменистане обычно называют сертификацией TDS. Туркменистан не входит в Евразийский экономический союз и имеет собственную систему сертификации, которой управляет Главная государственная служба «Туркменстандартлары».</p>
<h2>Правовая основа</h2>
<ul>
<li>Закон Туркменистана «О сертификации» № 459-IV от 18.12.2013, последние изменения от 22.08.2020; заменил закон 1993 года о сертификации продукции и услуг.</li>
<li>Порядок сертификации продукции, утверждённый приказом «Туркменстандартлары» № 161-iş от 17.05.2021 (зарегистрирован Министерством адалат № 1482 от 25.06.2021), с изменениями 2022 и 2025 годов.</li>
<li>Закон Туркменистана «О стандартизации» № 343-IV от 19.10.2012 и Закон Туркменистана «Об обеспечении единства измерений» № 342-IV от 19.10.2012.</li>
</ul>
<p>«Туркменстандартлары» – уполномоченный орган: организует сертификацию, устанавливает порядок, признаёт иностранные сертификаты и ведёт Государственный реестр по сертификации (статья 12 Закона «О сертификации»).</p>
<h2>Какая продукция подлежит сертификации?</h2>
<p>Сертификации подлежат как продукция, произведённая в Туркменистане, так и продукция, ввозимая в Туркменистан (статья 14). Ограниченного перечня для коммерческого импорта нет. Закон освобождает от сертификации ряд случаев: экспортируемые товары, личные товары не для коммерческих целей, товары в транзите, временный ввоз и аналогичные таможенные режимы.</p>
<p>Сертификат представляется в таможню вместе с декларацией и является обязательным документом для разрешения ввоза (статья 16). Продукцию без сертификата нельзя рекламировать и продавать, а в договорах на поставку товаров в Туркменистан должны предусматриваться документы, подтверждающие качество и безопасность продукции.</p>
<h2>Срок действия</h2>
<table class="tbl-nb">
<thead><tr><th>Случай</th><th>Срок</th></tr></thead>
<tbody>
<tr><td>Импортная продукция</td><td>Устанавливается в каждом случае по стандарту на продукцию, не более срока хранения, реализации или службы продукции</td></tr>
<tr><td>Производство в Туркменистане</td><td>Не более 3 лет, инспекционный контроль не реже одного раза в год</td></tr>
</tbody>
</table>
<p>Поэтому сертификат на импортную продукцию привязан к конкретной партии и не используется повторно для последующих партий.</p>
<h2>Признание иностранных сертификатов</h2>
<p>Документы, подтверждающие качество и безопасность, выданные за рубежом, признаются в соответствии с международными договорами, участником которых является Туркменистан; при отсутствии договора признание осуществляется в порядке, установленном «Туркменстандартлары» (статья 18). Даже при признании продукция проходит идентификацию и внешний осмотр, может быть испытана, а заявитель всё равно получает сертификат Туркменистана.</p>
<h2>Средства измерений</h2>
<p>Средства измерений должны пройти утверждение типа средств измерений на основании испытаний и быть внесены в Государственный реестр средств измерений. Средства измерений, не внесённые в реестр, не допускаются к применению и продаже (статья 16 Закона № 342-IV). Испытания могут проводиться на заводе изготовителя или в аккредитованной лаборатории за рубежом.</p>
<h2>Процесс сертификации импортной продукции</h2>
<ol class="steps frame">
<li><span class="n">1</span><b>Договор и документы</b><small>Договор с условием о документах по качеству и безопасности; инвойс, таможенная декларация</small></li>
<li><span class="n">2</span><b>Подача заявки</b><small>В «Туркменстандартлары» с актом таможенного досмотра или документами временного хранения</small></li>
<li><span class="n">3</span><b>Идентификация и испытания</b><small>Идентификация, внешний осмотр; испытания при необходимости, возможно признание иностранных документов</small></li>
<li class="hl"><span class="n">4</span><b>Выдача и таможенное оформление</b><small>Выдача сертификата, внесение в Государственный реестр, представление в таможню вместе с декларацией</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'turkmenistan-tds' AND pt.locale = 'ru';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'kk', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'turkmenistan-tds' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'kk');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TDS – Түрікменстанның мемлекеттік стандарттарының белгісі, сондықтан Түрікменстандағы сәйкестікті сертификаттау әдетте TDS сертификаттауы деп аталады. Түрікменстан Еуразиялық экономикалық одаққа кірмейді және «Түрікменстандарттары» мемлекеттік қызметі басқаратын өз сертификаттау жүйесі бар.</p>
<h2>Құқықтық негіз</h2>
<ul>
<li>Түрікменстанның 18.12.2013 № 459-IV «Сертификаттау туралы» Заңы, соңғы өзгерістер 22.08.2020; 1993 жылғы өнімдер мен қызметтерді сертификаттау туралы заңның орнына қабылданған.</li>
<li>«Түрікменстандарттары» қызметінің 17.05.2021 № 161-iş бұйрығымен бекітілген Өнімді сертификаттау тәртібі (Адалат министрлігінде 25.06.2021 № 1482 болып тіркелген), 2022 және 2025 жылдары өзгертілген.</li>
<li>Түрікменстанның 19.10.2012 № 343-IV «Стандарттау туралы» Заңы және 19.10.2012 № 342-IV «Өлшем бірлігін қамтамасыз ету туралы» Заңы.</li>
</ul>
<p>«Түрікменстандарттары» – уәкілетті орган: сертификаттауды ұйымдастырады, тәртіпті белгілейді, шетелдік сертификаттарды таниды және Сертификаттау жөніндегі мемлекеттік тізілімді жүргізеді («Сертификаттау туралы» Заңның 12-бабы).</p>
<h2>Қандай өнімдер сертификатталуы тиіс?</h2>
<p>Түрікменстанда өндірілген өнім де, Түрікменстанға әкелінетін өнім де сертификаттауға жатады (14-бап). Коммерциялық импорт үшін шектеулі тізбе жоқ. Заң кейбір жағдайларды сертификаттаудан босатады: экспортталатын тауарлар, коммерциялық мақсатқа арналмаған жеке тауарлар, транзиттік тауарлар, уақытша әкелу және соған ұқсас кедендік рәсімдер.</p>
<p>Сертификат кедендік органға декларациямен бірге ұсынылады және әкелуге рұқсат алу үшін міндетті құжат болып табылады (16-бап). Сертификаты жоқ өнімді жарнамалауға және сатуға болмайды, ал Түрікменстанға тауар жеткізу шарттарында өнімнің сапасы мен қауіпсіздігін растайтын құжаттар көзделуі тиіс.</p>
<h2>Жарамдылық мерзімі</h2>
<table class="tbl-nb">
<thead><tr><th>Жағдай</th><th>Мерзім</th></tr></thead>
<tbody>
<tr><td>Импорттық өнім</td><td>Әр жағдайда өнімге арналған стандарт бойынша белгіленеді, өнімнің сақтау, өткізу немесе пайдалану мерзімінен аспайды</td></tr>
<tr><td>Түрікменстанда өндіру</td><td>3 жылға дейін, инспекциялық бақылау жылына кемінде бір рет</td></tr>
</tbody>
</table>
<p>Сондықтан импорттық өнімге берілген сертификат нақты партияға байланысты және кейінгі партиялар үшін қайта пайдаланылмайды.</p>
<h2>Шетелдік сертификаттарды тану</h2>
<p>Шетелде берілген сапа мен қауіпсіздікті растайтын құжаттар Түрікменстан қатысушысы болып табылатын халықаралық шарттарға сәйкес танылады; шарт болмаған жағдайда тану «Түрікменстандарттары» белгілеген тәртіппен жүзеге асырылады (18-бап). Танылған жағдайда да өнім сәйкестендіруден және сыртқы тексеруден өтеді, сыналуы мүмкін, ал өтініш беруші бәрібір Түрікменстан сертификатын алады.</p>
<h2>Өлшеу құралдары</h2>
<p>Өлшеу құралдары сынақтар негізінде өлшеу құралдарының типін бекітуден өтіп, Өлшеу құралдарының мемлекеттік тізіліміне енгізілуі тиіс. Тізілімге енгізілмеген өлшеу құралдарын қолдануға және сатуға болмайды (№ 342-IV Заңның 16-бабы). Сынақтар дайындаушының зауытында немесе шетелдегі аккредиттелген зертханада жүргізілуі мүмкін.</p>
<h2>Импорттық өнімді сертификаттау процесі</h2>
<ol class="steps frame">
<li><span class="n">1</span><b>Шарт және құжаттар</b><small>Сапа мен қауіпсіздік құжаттары көзделген шарт; инвойс, кедендік декларация</small></li>
<li><span class="n">2</span><b>Өтініш беру</b><small>«Түрікменстандарттары» қызметіне кедендік тексеру актісімен немесе уақытша сақтау құжаттарымен бірге</small></li>
<li><span class="n">3</span><b>Сәйкестендіру және сынақтар</b><small>Сәйкестендіру, сыртқы тексеру; қажет болса сынақ, шетелдік құжаттарды тану мүмкін</small></li>
<li class="hl"><span class="n">4</span><b>Беру және кедендік ресімдеу</b><small>Сертификат беріледі, Мемлекеттік тізілімге енгізіледі, декларациямен бірге кеденге ұсынылады</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'turkmenistan-tds' AND pt.locale = 'kk';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'zh', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'turkmenistan-tds' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'zh');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TDS是土库曼斯坦国家标准的代号，因此土库曼斯坦的合格认证通常称为TDS认证。土库曼斯坦不是欧亚经济联盟成员国，拥有独立的认证体系，由国家机构Türkmenstandartlary管理。</p>
<h2>法律依据</h2>
<ul>
<li>2013年12月18日第459-IV号《认证法》，最近一次修订于2020年8月22日，取代了1993年的产品和服务认证法。</li>
<li>Türkmenstandartlary于2021年5月17日以第161-iş号令批准的《产品认证程序》（于2021年6月25日在司法部登记，编号1482），2022年和2025年修订。</li>
<li>2012年10月19日第343-IV号《标准化法》和2012年10月19日第342-IV号《保障测量统一法》。</li>
</ul>
<p>Türkmenstandartlary是主管机关：组织认证、制定程序、承认外国证书，并管理国家认证登记册（《认证法》第12条）。</p>
<h2>哪些产品需要认证？</h2>
<p>在土库曼斯坦生产的产品和进口到土库曼斯坦的产品均须认证（第14条）。商业进口没有限定目录。法律对部分情形免于认证，如出口货物、非商业用途的个人物品、过境货物、暂时进口及类似海关程序。</p>
<p>证书与报关单一并提交海关，是获准进口的必备文件（第16条）。未取得证书的产品不得做广告或销售，向土库曼斯坦供货的合同必须规定提供证明产品质量和安全的文件。</p>
<h2>有效期</h2>
<table class="tbl-nb">
<thead><tr><th>情形</th><th>期限</th></tr></thead>
<tbody>
<tr><td>进口产品</td><td>根据产品标准逐案确定，不超过产品的储存、销售或使用期限</td></tr>
<tr><td>在土库曼斯坦生产</td><td>最长3年，每年至少监督一次</td></tr>
</tbody>
</table>
<p>因此，进口产品的证书与具体批次挂钩，不能用于后续批次。</p>
<h2>外国证书的承认</h2>
<p>在国外签发的质量和安全证明文件，依据土库曼斯坦参加的国际条约予以承认；无条约时，按照Türkmenstandartlary的程序承认（第18条）。即使获得承认，产品仍须进行识别和外观检查，可能需要检测，申请人仍将获得土库曼斯坦证书。</p>
<h2>计量器具</h2>
<p>计量器具须在检测基础上进行型式批准，并列入国家计量器具登记册。未列入登记册的计量器具不得使用或销售（第342-IV号法律第16条）。检测可在制造商工厂或国外经认可的实验室进行。</p>
<h2>进口产品认证流程</h2>
<ol class="steps frame">
<li><span class="n">1</span><b>合同与单据</b><small>合同规定质量和安全文件；发票、报关单</small></li>
<li><span class="n">2</span><b>提交申请</b><small>向Türkmenstandartlary提交，附海关查验记录或临时仓储单据</small></li>
<li><span class="n">3</span><b>识别与检测</b><small>识别、外观检查；必要时检测，可承认外国文件</small></li>
<li class="hl"><span class="n">4</span><b>发证与清关</b><small>签发证书，列入国家登记册，与报关单一并提交海关</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'turkmenistan-tds' AND pt.locale = 'zh';
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
SELECT m.mx + 1, k.page_id, 'ja', k.title, k.subtitle, k.hero_image, k.side_image, k.content, k.meta_title, k.meta_description, k.meta_keywords
FROM (SELECT MAX(id) mx FROM page_translations) m
JOIN page_translations k ON k.locale = 'ko' AND k.page_id = (SELECT id FROM pages WHERE template = 'certification' AND slug = 'turkmenistan-tds' LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = k.page_id AND x.locale = 'ja');
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE('<p class="lead">TDSはトルクメニスタン国家規格の記号であり、トルクメニスタンの適合性認証は一般にTDS認証と呼ばれます。トルクメニスタンはユーラシア経済連合に加盟しておらず、国家機関Türkmenstandartlaryが管理する独自の認証制度を有しています。</p>
<h2>法的根拠</h2>
<ul>
<li>2013年12月18日付認証法第459-IV号（最終改正2020年8月22日）。1993年の製品およびサービスの認証に関する法律に代わるものです。</li>
<li>Türkmenstandartlaryの2021年5月17日付命令第161-iş号により承認された製品認証手続（法務省に2021年6月25日付第1482号として登録）、2022年および2025年改正。</li>
<li>2012年10月19日付標準化法第343-IV号および2012年10月19日付測定の統一性確保法第342-IV号。</li>
</ul>
<p>Türkmenstandartlaryは所管機関として、認証の組織、手続の制定、外国認証の承認、認証国家登録簿の管理を行います（認証法第12条）。</p>
<h2>どの製品が認証対象ですか？</h2>
<p>トルクメニスタンで製造された製品とトルクメニスタンに輸入される製品は、いずれも認証の対象です（第14条）。商業輸入品について限定的なリストはありません。法律は、輸出品、商業目的でない個人用品、通過貨物、一時輸入および類似の税関手続など、一部の場合について認証を免除しています。</p>
<p>認証書は申告書とともに税関に提出され、輸入許可に必須の書類です（第16条）。認証書のない製品は広告・販売できず、トルクメニスタンへの物品供給契約には製品の品質・安全を証明する書類を定めなければなりません。</p>
<h2>有効期間</h2>
<table class="tbl-nb">
<thead><tr><th>区分</th><th>期間</th></tr></thead>
<tbody>
<tr><td>輸入品</td><td>製品の規格に基づき案件ごとに定め、製品の保管・販売・使用期限を超えない</td></tr>
<tr><td>トルクメニスタン国内製造</td><td>最長3年、少なくとも年1回の監督</td></tr>
</tbody>
</table>
<p>そのため、輸入品の認証書は特定のロットに結び付けられ、以降のロットには再利用できません。</p>
<h2>外国認証の承認</h2>
<p>外国で発行された品質・安全の証明書類は、トルクメニスタンが締結している国際条約に基づき承認されます。条約がない場合は、Türkmenstandartlaryの手続に従って承認されます（第18条）。承認された場合でも、製品は識別と外観検査を受け、試験が行われることがあり、申請者はトルクメニスタンの認証書を受け取ります。</p>
<h2>計量器</h2>
<p>計量器は試験に基づく型式承認を受け、計量器国家登録簿に登録されなければなりません。登録簿に登録されていない計量器は使用・販売できません（法律第342-IV号第16条）。試験は製造者の工場または外国の認定試験所で実施できます。</p>
<h2>輸入品の認証プロセス</h2>
<ol class="steps frame">
<li><span class="n">1</span><b>契約と書類</b><small>品質・安全書類を定めた契約、インボイス、税関申告書</small></li>
<li><span class="n">2</span><b>申請</b><small>税関検査記録または一時保管書類を添えてTürkmenstandartlaryに提出</small></li>
<li><span class="n">3</span><b>識別と試験</b><small>識別、外観検査、必要に応じて試験、外国書類の承認も可能</small></li>
<li class="hl"><span class="n">4</span><b>発行と通関</b><small>認証書の発行、国家登録簿への登録、申告書とともに税関へ提出</small></li>
</ol>')
 WHERE p.template = 'certification' AND p.slug = 'turkmenistan-tds' AND pt.locale = 'ja';
SELECT p.slug, pt.locale, (JSON_UNQUOTE(pt.content) LIKE '%steps ribbon%' OR JSON_UNQUOTE(pt.content) LIKE '%steps frame%') AS moi FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('uzbekistan-gust-uz','turkmenistan-tds') ORDER BY p.slug, pt.locale;
