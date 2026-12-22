-- 0222 (Brian duyet 22/12/2026): noi dung 2 trang Chung Nhan > Kazakhstan > TR CU / TR CU Ex, 7 ngon ngu.
--   TR CU: so cong nhan KZ.O.02.E1097 / KZ.T.04.E1118, pham vi 004/010/016/020/032/037. TR CU Ex: theo TR CU 012/2011 (QD 825), khong nhac vai tro CERINS.
--   Nguon: db/content/cert-kazakhstan-trcu(-ex)-<ngon ngu>.html (qua sanitizePostHtml). Sao luu: bk_0222_page_translations. Hoan tac: -hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0222_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('kazakhstan-trcu','kazakhstan-trcu-ex');

-- kazakhstan-trcu
SET @pid := (SELECT id FROM pages WHERE template = 'certification' AND slug = 'kazakhstan-trcu' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'vi', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'vi');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">Kazakhstan là thành viên Liên minh Kinh tế Á-Âu (EAEU), nên sản phẩm thuộc phạm vi một quy chuẩn TR CU phải có chứng nhận hoặc tuyên bố hợp chuẩn EAC trước khi lưu thông tại Kazakhstan. Chứng nhận cấp tại Kazakhstan có giá trị tại cả 5 nước thành viên: Nga, Belarus, Kazakhstan, Armenia và Kyrgyzstan.</p>
<h2>CERINS Tại Kazakhstan</h2>
<p>CERINS có tổ chức chứng nhận và phòng thử nghiệm được công nhận tại Almaty:</p>
<table class="tbl-nb"><thead><tr><th>Đơn vị</th><th>Số công nhận</th><th>Thời hạn</th></tr></thead><tbody>
<tr><td>Tổ chức chứng nhận</td><td>KZ.O.02.E1097</td><td>15/06/2022 – 15/06/2027</td></tr>
<tr><td>Phòng thử nghiệm</td><td>KZ.T.04.E1118</td><td>22/06/2022 – 22/06/2027</td></tr>
</tbody></table>
<h2>Quy Chuẩn Trong Phạm Vi Chứng Nhận</h2>
<p>Phạm vi công nhận của tổ chức chứng nhận CERINS tại Kazakhstan gồm các quy chuẩn sau:</p>
<table class="tbl-nb"><thead><tr><th>Quy chuẩn</th><th>Đối tượng</th></tr></thead><tbody>
<tr><td>TR CU 004/2011</td><td>An toàn thiết bị điện hạ áp</td></tr>
<tr><td>TR CU 010/2011</td><td>An toàn máy và thiết bị</td></tr>
<tr><td>TR CU 016/2011</td><td>An toàn thiết bị dùng nhiên liệu khí</td></tr>
<tr><td>TR CU 020/2011</td><td>Tương thích điện từ của sản phẩm kỹ thuật</td></tr>
<tr><td>TR CU 032/2013</td><td>An toàn thiết bị làm việc dưới áp suất dư</td></tr>
<tr><td>TR EAEU 037/2016</td><td>Hạn chế chất nguy hại trong sản phẩm điện và điện tử</td></tr>
</tbody></table>
<p>Sản phẩm chưa thuộc quy chuẩn TR CU nào có thể phải chứng nhận theo hệ thống quốc gia, xem trang <a href="/vi/certification/kazakhstan/kazakhstan-gost-k" rel="noopener noreferrer" target="_blank">GOST K</a>.</p>
<h2>Chứng Nhận Hay Tuyên Bố Hợp Chuẩn?</h2>
<p>Mỗi quy chuẩn TR CU quy định sản phẩm nào phải chứng nhận, sản phẩm nào chỉ cần tuyên bố hợp chuẩn. Quyết định số 44 ngày 18/04/2018 của Hội đồng Ủy ban Kinh tế Á-Âu quy định các sơ đồ điển hình: 9 sơ đồ chứng nhận và 6 sơ đồ tuyên bố.</p>
<ul>
<li><b>Sản xuất hàng loạt:</b> chứng nhận hoặc tuyên bố có thời hạn tối đa 5 năm, trừ khi quy chuẩn quy định khác.</li>
<li><b>Lô hàng hoặc từng sản phẩm:</b> không ấn định thời hạn, chỉ áp dụng cho lô hàng đã ghi.</li>
<li><b>Người nộp đơn</b> phải đăng ký tại một nước thành viên EAEU. Với sản xuất hàng loạt là nhà sản xuất hoặc người được nhà sản xuất ủy quyền; với lô hàng có thể là người bán hoặc nhà nhập khẩu.</li>
</ul>
<h2>Quy Trình Chứng Nhận Tại Kazakhstan</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>Xác Định Quy Chuẩn</b><small>Quy chuẩn áp dụng, chứng nhận hay tuyên bố, sơ đồ phù hợp</small></li>
<li><span class="n">2</span><b>Hồ Sơ Kỹ Thuật</b><small>Bản vẽ, hướng dẫn sử dụng, đánh giá rủi ro, danh mục tiêu chuẩn</small></li>
<li><span class="n">3</span><b>Thử Nghiệm Tại Almaty</b><small>Thử mẫu tại phòng thử nghiệm được công nhận; đánh giá sản xuất nếu sơ đồ yêu cầu</small></li>
<li><span class="n">4</span><b>Cấp Và Đăng Ký</b><small>Cấp chứng nhận, ghi vào sổ đăng ký thống nhất của liên minh</small></li>
<li class="hl"><span class="n">5</span><b>Gắn Dấu EAC</b><small>Trên sản phẩm, bao bì hoặc tài liệu kèm theo</small></li>
</ol>') WHERE page_id = @pid AND locale = 'vi';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'en', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'en');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">Kazakhstan is a member of the Eurasian Economic Union (EAEU), so a product covered by a TR CU regulation needs an EAC certificate or declaration of conformity before it can be placed on the market in Kazakhstan. A certificate issued in Kazakhstan is valid in all 5 member states: Russia, Belarus, Kazakhstan, Armenia and Kyrgyzstan.</p>
<h2>CERINS in Kazakhstan</h2>
<p>CERINS has an accredited certification body and testing laboratory in Almaty:</p>
<table class="tbl-nb"><thead><tr><th>Unit</th><th>Accreditation No.</th><th>Validity</th></tr></thead><tbody>
<tr><td>Certification body</td><td>KZ.O.02.E1097</td><td>15/06/2022 – 15/06/2027</td></tr>
<tr><td>Testing laboratory</td><td>KZ.T.04.E1118</td><td>22/06/2022 – 22/06/2027</td></tr>
</tbody></table>
<h2>Regulations in the Certification Scope</h2>
<p>The accreditation scope of the CERINS certification body in Kazakhstan covers the following regulations:</p>
<table class="tbl-nb"><thead><tr><th>Regulation</th><th>Subject</th></tr></thead><tbody>
<tr><td>TR CU 004/2011</td><td>Safety of low-voltage equipment</td></tr>
<tr><td>TR CU 010/2011</td><td>Safety of machinery and equipment</td></tr>
<tr><td>TR CU 016/2011</td><td>Safety of gas-fuelled appliances</td></tr>
<tr><td>TR CU 020/2011</td><td>Electromagnetic compatibility of technical products</td></tr>
<tr><td>TR CU 032/2013</td><td>Safety of equipment operating under excess pressure</td></tr>
<tr><td>TR EAEU 037/2016</td><td>Restriction of hazardous substances in electrical and electronic products</td></tr>
</tbody></table>
<p>Products not covered by any TR CU regulation may need certification under the national system, see <a href="/en/certification/kazakhstan/kazakhstan-gost-k" rel="noopener noreferrer" target="_blank">GOST K</a>.</p>
<h2>Certificate or Declaration?</h2>
<p>Each TR CU regulation states which products need a certificate and which only need a declaration of conformity. Eurasian Economic Commission Council Decision No. 44 of 18/04/2018 sets out the typical schemes: 9 certification schemes and 6 declaration schemes.</p>
<ul>
<li><b>Serial production:</b> a certificate or declaration is valid for up to 5 years, unless the regulation states otherwise.</li>
<li><b>Batch or single item:</b> no fixed term; covers only the stated batch.</li>
<li><b>The applicant</b> must be registered in an EAEU member state. For serial production it is the manufacturer or a person authorised by the manufacturer; for a batch the seller or importer may also apply.</li>
</ul>
<h2>Certification Process in Kazakhstan</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>Identify the Regulation</b><small>Applicable regulation, certificate or declaration, suitable scheme</small></li>
<li><span class="n">2</span><b>Technical File</b><small>Drawings, manuals, risk assessment, list of standards</small></li>
<li><span class="n">3</span><b>Testing in Almaty</b><small>Sample tests in the accredited laboratory; production assessment if the scheme requires it</small></li>
<li><span class="n">4</span><b>Issue and Register</b><small>Certificate issued and entered in the union''s single register</small></li>
<li class="hl"><span class="n">5</span><b>Apply the EAC Mark</b><small>On the product, packaging or accompanying documents</small></li>
</ol>') WHERE page_id = @pid AND locale = 'en';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'ko', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'ko');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">카자흐스탄은 유라시아경제연합(EAEU) 회원국이므로, TR CU 적용 대상 제품은 카자흐스탄에서 유통하기 전에 EAC 인증서 또는 적합성 선언이 필요합니다. 카자흐스탄에서 발급된 인증서는 5개 회원국(러시아, 벨라루스, 카자흐스탄, 아르메니아, 키르기스스탄) 모두에서 유효합니다.</p>
<h2>카자흐스탄의 CERINS</h2>
<p>CERINS는 알마티에 인정받은 인증기관과 시험소를 보유하고 있습니다.</p>
<table class="tbl-nb"><thead><tr><th>기관</th><th>인정 번호</th><th>유효 기간</th></tr></thead><tbody>
<tr><td>인증기관</td><td>KZ.O.02.E1097</td><td>2022년 6월 15일 – 2027년 6월 15일</td></tr>
<tr><td>시험소</td><td>KZ.T.04.E1118</td><td>2022년 6월 22일 – 2027년 6월 22일</td></tr>
</tbody></table>
<h2>인증 범위에 포함된 기술규정</h2>
<p>카자흐스탄 CERINS 인증기관의 인정 범위에는 다음 기술규정이 포함됩니다.</p>
<table class="tbl-nb"><thead><tr><th>기술규정</th><th>대상</th></tr></thead><tbody>
<tr><td>TR CU 004/2011</td><td>저전압 설비의 안전</td></tr>
<tr><td>TR CU 010/2011</td><td>기계 및 설비의 안전</td></tr>
<tr><td>TR CU 016/2011</td><td>가스 연료 사용 기기의 안전</td></tr>
<tr><td>TR CU 020/2011</td><td>기술 제품의 전자기 적합성</td></tr>
<tr><td>TR CU 032/2013</td><td>과압 상태에서 작동하는 설비의 안전</td></tr>
<tr><td>TR EAEU 037/2016</td><td>전기·전자 제품의 유해물질 사용 제한</td></tr>
</tbody></table>
<p>어떤 TR CU에도 해당하지 않는 제품은 국가 인증 제도에 따라 인증이 필요할 수 있습니다. <a href="/certification/kazakhstan/kazakhstan-gost-k" rel="noopener noreferrer" target="_blank">GOST K</a> 페이지를 참고하십시오.</p>
<h2>인증서인가, 적합성 선언인가?</h2>
<p>각 TR CU는 인증서가 필요한 제품과 적합성 선언만으로 되는 제품을 규정합니다. 유라시아경제위원회 이사회 2018년 4월 18일 결정 제44호는 표준 체계로 인증 체계 9종과 선언 체계 6종을 규정하고 있습니다.</p>
<ul>
<li><b>양산 제품:</b> 인증서 또는 선언의 유효 기간은 최대 5년입니다(기술규정에 달리 정한 경우 제외).</li>
<li><b>로트 또는 단일 제품:</b> 기간 제한 없음, 명시된 로트에만 적용됩니다.</li>
<li><b>신청인</b>은 EAEU 회원국에 등록된 자여야 합니다. 양산 제품은 제조사 또는 제조사가 위임한 자, 로트는 판매자 또는 수입자도 신청할 수 있습니다.</li>
</ul>
<h2>카자흐스탄 인증 절차</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>적용 규정 확인</b><small>적용 기술규정, 인증서 또는 선언, 적합한 체계</small></li>
<li><span class="n">2</span><b>기술문서</b><small>도면, 매뉴얼, 위험성 평가, 적용 표준 목록</small></li>
<li><span class="n">3</span><b>알마티 시험</b><small>인정 시험소에서 시료 시험, 체계에 따라 생산 평가</small></li>
<li><span class="n">4</span><b>발급 및 등록</b><small>인증서 발급 및 연합 통합 등록부 등록</small></li>
<li class="hl"><span class="n">5</span><b>EAC 마크 표시</b><small>제품, 포장 또는 동봉 서류에 표시</small></li>
</ol>') WHERE page_id = @pid AND locale = 'ko';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'ru', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'ru');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">Казахстан является членом Евразийского экономического союза (ЕАЭС), поэтому продукция, подпадающая под технический регламент ТР ТС, до выпуска в обращение в Казахстане должна иметь сертификат или декларацию о соответствии ЕАЭС. Сертификат, выданный в Казахстане, действует во всех 5 государствах-членах: России, Беларуси, Казахстане, Армении и Кыргызстане.</p>
<h2>CERINS в Казахстане</h2>
<p>CERINS имеет аккредитованный орган по сертификации и испытательную лабораторию в Алматы:</p>
<table class="tbl-nb"><thead><tr><th>Подразделение</th><th>Номер аттестата</th><th>Срок действия</th></tr></thead><tbody>
<tr><td>Орган по сертификации</td><td>KZ.O.02.E1097</td><td>15.06.2022 – 15.06.2027</td></tr>
<tr><td>Испытательная лаборатория</td><td>KZ.T.04.E1118</td><td>22.06.2022 – 22.06.2027</td></tr>
</tbody></table>
<h2>Регламенты в области сертификации</h2>
<p>Область аккредитации органа по сертификации CERINS в Казахстане включает следующие регламенты:</p>
<table class="tbl-nb"><thead><tr><th>Регламент</th><th>Объект</th></tr></thead><tbody>
<tr><td>ТР ТС 004/2011</td><td>«О безопасности низковольтного оборудования»</td></tr>
<tr><td>ТР ТС 010/2011</td><td>«О безопасности машин и оборудования»</td></tr>
<tr><td>ТР ТС 016/2011</td><td>«О безопасности аппаратов, работающих на газообразном топливе»</td></tr>
<tr><td>ТР ТС 020/2011</td><td>«Электромагнитная совместимость технических средств»</td></tr>
<tr><td>ТР ТС 032/2013</td><td>«О безопасности оборудования, работающего под избыточным давлением»</td></tr>
<tr><td>ТР ЕАЭС 037/2016</td><td>«Об ограничении применения опасных веществ в изделиях электротехники и радиоэлектроники»</td></tr>
</tbody></table>
<p>Продукция, не подпадающая ни под один ТР ТС, может подлежать сертификации в национальной системе, см. страницу <a href="/ru/certification/kazakhstan/kazakhstan-gost-k" rel="noopener noreferrer" target="_blank">ГОСТ К</a>.</p>
<h2>Сертификат или декларация?</h2>
<p>Каждый ТР ТС определяет, какая продукция подлежит сертификации, а какая — декларированию. Решение Совета ЕЭК № 44 от 18.04.2018 устанавливает типовые схемы: 9 схем сертификации и 6 схем декларирования.</p>
<ul>
<li><b>Серийное производство:</b> сертификат или декларация действует не более 5 лет, если регламентом не установлено иное.</li>
<li><b>Партия или единичное изделие:</b> без установленного срока; распространяется только на указанную партию.</li>
<li><b>Заявитель</b> должен быть зарегистрирован в государстве — члене ЕАЭС. Для серийного производства — изготовитель или уполномоченное изготовителем лицо; для партии заявителем может быть также продавец или импортер.</li>
</ul>
<h2>Порядок сертификации в Казахстане</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>Определение регламента</b><small>Применимый регламент, сертификат или декларация, подходящая схема</small></li>
<li><span class="n">2</span><b>Техническая документация</b><small>Чертежи, руководства, оценка рисков, перечень стандартов</small></li>
<li><span class="n">3</span><b>Испытания в Алматы</b><small>Испытания образцов в аккредитованной лаборатории; анализ производства, если требует схема</small></li>
<li><span class="n">4</span><b>Выдача и регистрация</b><small>Выдача сертификата и внесение в единый реестр союза</small></li>
<li class="hl"><span class="n">5</span><b>Нанесение знака EAC</b><small>На изделие, упаковку или в сопроводительные документы</small></li>
</ol>') WHERE page_id = @pid AND locale = 'ru';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'kk', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'kk');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">Қазақстан Еуразиялық экономикалық одақтың (ЕАЭО) мүшесі болғандықтан, КО ТР қолданылатын өнім Қазақстанда айналымға шығарылғанға дейін EAC сәйкестік сертификатын немесе декларациясын алуы тиіс. Қазақстанда берілген сертификат 5 мүше мемлекеттің барлығында жарамды: Ресей, Беларусь, Қазақстан, Армения және Қырғызстан.</p>
<h2>Қазақстандағы CERINS</h2>
<p>CERINS-тің Алматыда аккредиттелген сертификаттау органы мен сынақ зертханасы бар:</p>
<table class="tbl-nb"><thead><tr><th>Бөлімше</th><th>Аккредиттеу нөмірі</th><th>Қолданылу мерзімі</th></tr></thead><tbody>
<tr><td>Сертификаттау органы</td><td>KZ.O.02.E1097</td><td>15.06.2022 – 15.06.2027</td></tr>
<tr><td>Сынақ зертханасы</td><td>KZ.T.04.E1118</td><td>22.06.2022 – 22.06.2027</td></tr>
</tbody></table>
<h2>Сертификаттау саласындағы регламенттер</h2>
<p>Қазақстандағы CERINS сертификаттау органының аккредиттеу саласы келесі регламенттерді қамтиды:</p>
<table class="tbl-nb"><thead><tr><th>Регламент</th><th>Объект</th></tr></thead><tbody>
<tr><td>КО ТР 004/2011</td><td>Төмен вольтты жабдықтың қауіпсіздігі</td></tr>
<tr><td>КО ТР 010/2011</td><td>Машиналар мен жабдықтардың қауіпсіздігі</td></tr>
<tr><td>КО ТР 016/2011</td><td>Газ отынымен жұмыс істейтін аппараттардың қауіпсіздігі</td></tr>
<tr><td>КО ТР 020/2011</td><td>Техникалық құралдардың электромагниттік үйлесімділігі</td></tr>
<tr><td>КО ТР 032/2013</td><td>Артық қысыммен жұмыс істейтін жабдықтың қауіпсіздігі</td></tr>
<tr><td>ЕАЭО ТР 037/2016</td><td>Электротехника және радиоэлектроника бұйымдарында қауіпті заттарды қолдануды шектеу</td></tr>
</tbody></table>
<p>Ешбір КО ТР-ға жатпайтын өнім ұлттық жүйе бойынша сертификаттауды қажет етуі мүмкін, <a href="/kk/certification/kazakhstan/kazakhstan-gost-k" rel="noopener noreferrer" target="_blank">ГОСТ К</a> бетін қараңыз.</p>
<h2>Сертификат па, декларация ма?</h2>
<p>Әрбір КО ТР қандай өнімге сертификат, қандай өнімге тек сәйкестік декларациясы қажет екенін белгілейді. Еуразиялық экономикалық комиссия Кеңесінің 18.04.2018 № 44 шешімі үлгілік схемаларды белгілейді: сертификаттаудың 9 схемасы және декларациялаудың 6 схемасы.</p>
<ul>
<li><b>Сериялық өндіріс:</b> сертификат немесе декларация 5 жылға дейін жарамды, егер регламентте өзгеше белгіленбесе.</li>
<li><b>Партия немесе бірлі-жарым бұйым:</b> мерзімі белгіленбейді; тек көрсетілген партияға қолданылады.</li>
<li><b>Өтініш беруші</b> ЕАЭО мүше мемлекетінде тіркелген болуы тиіс. Сериялық өндіріс үшін — дайындаушы немесе дайындаушы уәкілеттік берген тұлға; партия үшін сатушы немесе импорттаушы да өтініш бере алады.</li>
</ul>
<h2>Қазақстандағы сертификаттау тәртібі</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>Регламентті анықтау</b><small>Қолданылатын регламент, сертификат немесе декларация, тиісті схема</small></li>
<li><span class="n">2</span><b>Техникалық құжаттама</b><small>Сызбалар, нұсқаулықтар, тәуекелді бағалау, стандарттар тізбесі</small></li>
<li><span class="n">3</span><b>Алматыдағы сынақтар</b><small>Аккредиттелген зертханада үлгілерді сынау; схема талап етсе, өндірісті бағалау</small></li>
<li><span class="n">4</span><b>Беру және тіркеу</b><small>Сертификат беріледі және одақтың бірыңғай тізіліміне енгізіледі</small></li>
<li class="hl"><span class="n">5</span><b>EAC таңбасын қою</b><small>Өнімге, қаптамаға немесе ілеспе құжаттарға</small></li>
</ol>') WHERE page_id = @pid AND locale = 'kk';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'zh', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'zh');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">哈萨克斯坦是欧亚经济联盟（EAEU）成员国，因此属于TR CU法规范围的产品在哈萨克斯坦上市前须取得EAC合格证书或合格声明。在哈萨克斯坦颁发的证书在全部5个成员国有效：俄罗斯、白俄罗斯、哈萨克斯坦、亚美尼亚和吉尔吉斯斯坦。</p>
<h2>CERINS在哈萨克斯坦</h2>
<p>CERINS在阿拉木图设有经认可的认证机构和检测实验室：</p>
<table class="tbl-nb"><thead><tr><th>机构</th><th>认可编号</th><th>有效期</th></tr></thead><tbody>
<tr><td>认证机构</td><td>KZ.O.02.E1097</td><td>2022年6月15日 – 2027年6月15日</td></tr>
<tr><td>检测实验室</td><td>KZ.T.04.E1118</td><td>2022年6月22日 – 2027年6月22日</td></tr>
</tbody></table>
<h2>认证范围内的法规</h2>
<p>CERINS哈萨克斯坦认证机构的认可范围包括以下法规：</p>
<table class="tbl-nb"><thead><tr><th>法规</th><th>对象</th></tr></thead><tbody>
<tr><td>TR CU 004/2011</td><td>低压设备安全</td></tr>
<tr><td>TR CU 010/2011</td><td>机械设备安全</td></tr>
<tr><td>TR CU 016/2011</td><td>燃气用具安全</td></tr>
<tr><td>TR CU 020/2011</td><td>技术产品电磁兼容性</td></tr>
<tr><td>TR CU 032/2013</td><td>承压设备安全</td></tr>
<tr><td>TR EAEU 037/2016</td><td>限制电气电子产品中有害物质的使用</td></tr>
</tbody></table>
<p>不属于任何TR CU法规的产品可能需要按国家体系认证，请参见<a href="/zh/certification/kazakhstan/kazakhstan-gost-k" rel="noopener noreferrer" target="_blank">GOST K</a>页面。</p>
<h2>证书还是声明？</h2>
<p>每项TR CU法规规定哪些产品需要证书、哪些产品只需合格声明。欧亚经济委员会理事会2018年4月18日第44号决定规定了典型模式：9种认证模式和6种声明模式。</p>
<ul>
<li><b>批量生产：</b>证书或声明有效期最长5年，法规另有规定的除外。</li>
<li><b>单批或单件：</b>无固定期限，仅涵盖所申报批次。</li>
<li><b>申请人</b>须在欧亚经济联盟成员国注册。批量生产为制造商或制造商授权人；单批时销售商或进口商也可申请。</li>
</ul>
<h2>哈萨克斯坦认证流程</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>确定法规</b><small>适用法规、证书或声明、合适的模式</small></li>
<li><span class="n">2</span><b>技术文件</b><small>图纸、说明书、风险评估、标准清单</small></li>
<li><span class="n">3</span><b>阿拉木图检测</b><small>在认可实验室进行样品检测；模式要求时进行生产评估</small></li>
<li><span class="n">4</span><b>颁发与注册</b><small>颁发证书并录入联盟统一登记册</small></li>
<li class="hl"><span class="n">5</span><b>加贴EAC标志</b><small>加贴在产品、包装或随附文件上</small></li>
</ol>') WHERE page_id = @pid AND locale = 'zh';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'ja', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'ja');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">カザフスタンはユーラシア経済連合（EAEU）の加盟国であるため、TR CUの対象製品はカザフスタンで流通させる前にEAC適合証明書または適合宣言が必要です。カザフスタンで発行された証明書は、ロシア、ベラルーシ、カザフスタン、アルメニア、キルギスの5加盟国すべてで有効です。</p>
<h2>カザフスタンのCERINS</h2>
<p>CERINSはアルマトイに認定を受けた認証機関と試験所を有しています。</p>
<table class="tbl-nb"><thead><tr><th>機関</th><th>認定番号</th><th>有効期間</th></tr></thead><tbody>
<tr><td>認証機関</td><td>KZ.O.02.E1097</td><td>2022年6月15日 – 2027年6月15日</td></tr>
<tr><td>試験所</td><td>KZ.T.04.E1118</td><td>2022年6月22日 – 2027年6月22日</td></tr>
</tbody></table>
<h2>認証範囲に含まれる規則</h2>
<p>カザフスタンのCERINS認証機関の認定範囲には、次の規則が含まれます。</p>
<table class="tbl-nb"><thead><tr><th>規則</th><th>対象</th></tr></thead><tbody>
<tr><td>TR CU 004/2011</td><td>低電圧機器の安全性</td></tr>
<tr><td>TR CU 010/2011</td><td>機械・設備の安全性</td></tr>
<tr><td>TR CU 016/2011</td><td>ガス燃料機器の安全性</td></tr>
<tr><td>TR CU 020/2011</td><td>技術製品の電磁両立性</td></tr>
<tr><td>TR CU 032/2013</td><td>過剰圧力下で作動する設備の安全性</td></tr>
<tr><td>TR EAEU 037/2016</td><td>電気・電子製品における有害物質の使用制限</td></tr>
</tbody></table>
<p>いずれのTR CUにも該当しない製品は、国家制度による認証が必要な場合があります。<a href="/ja/certification/kazakhstan/kazakhstan-gost-k" rel="noopener noreferrer" target="_blank">GOST K</a>のページをご覧ください。</p>
<h2>証明書か、適合宣言か</h2>
<p>各TR CUは、証明書が必要な製品と適合宣言のみでよい製品を定めています。ユーラシア経済委員会評議会決定第44号（2018年4月18日）は、典型的なスキームとして認証スキーム9種類と適合宣言スキーム6種類を定めています。</p>
<ul>
<li><b>量産品：</b>証明書または宣言の有効期間は最長5年です（規則に別段の定めがある場合を除く）。</li>
<li><b>ロットまたは単品：</b>期間の定めなし。記載されたロットのみが対象です。</li>
<li><b>申請者</b>はEAEU加盟国で登録されている必要があります。量産品は製造者または製造者から委任を受けた者、ロットは販売者または輸入者も申請できます。</li>
</ul>
<h2>カザフスタンでの認証手順</h2>
<ol class="steps stair">
<li><span class="n">1</span><b>規則の特定</b><small>適用される規則、証明書か宣言か、適切なスキーム</small></li>
<li><span class="n">2</span><b>技術文書</b><small>図面、取扱説明書、リスクアセスメント、規格リスト</small></li>
<li><span class="n">3</span><b>アルマトイでの試験</b><small>認定試験所でのサンプル試験。スキームが求める場合は製造評価</small></li>
<li><span class="n">4</span><b>発行・登録</b><small>証明書の発行と連合統一登録簿への登録</small></li>
<li class="hl"><span class="n">5</span><b>EACマークの表示</b><small>製品、包装または添付書類に表示</small></li>
</ol>') WHERE page_id = @pid AND locale = 'ja';

-- kazakhstan-trcu-ex
SET @pid := (SELECT id FROM pages WHERE template = 'certification' AND slug = 'kazakhstan-trcu-ex' LIMIT 1);
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'vi', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'vi');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">Thiết bị dùng trong môi trường có nguy cơ cháy nổ (khí, hơi, sương hoặc bụi dễ cháy) muốn lưu thông tại Kazakhstan và các nước EAEU phải có chứng nhận theo quy chuẩn TR CU 012/2011 "An toàn thiết bị làm việc trong môi trường dễ nổ", thường gọi là TR CU Ex.</p>
<h2>Văn Bản Áp Dụng</h2>
<p>TR CU 012/2011 được ban hành theo Quyết định số 825 ngày 18/10/2011 của Ủy ban Liên minh Hải quan, có hiệu lực từ 15/02/2013.</p>
<h2>Thiết Bị Nào Thuộc Phạm Vi?</h2>
<p>Quy chuẩn áp dụng cho thiết bị điện, kể cả linh kiện Ex, và thiết bị không dùng điện làm việc trong môi trường dễ nổ (Điều 1). Thiết bị gồm máy, khí cụ, hệ thống, bộ phận điều khiển và bảo vệ, thiết bị bảo vệ và dụng cụ đo kiểm.</p>
<p>Không áp dụng cho: thiết bị y tế; thiết bị chỉ nguy hiểm do chất nổ hoặc hóa chất không bền; thiết bị gia dụng nơi khí cháy chỉ rò rỉ ngoài dự kiến; phương tiện bảo vệ cá nhân; tàu biển, tàu sông, giàn khoan di động và thiết bị trên đó; phương tiện giao thông công cộng; vũ khí hạt nhân và cơ sở nghiên cứu quốc phòng hạt nhân (trừ thiết bị trong khu vực dễ nổ của các cơ sở này).</p>
<h2>Phân Loại Theo Phụ Lục 1</h2>
<table class="tbl-nb"><thead><tr><th>Chỉ tiêu</th><th>Phân loại</th></tr></thead><tbody>
<tr><td>Vùng nguy hiểm</td><td>Khí: vùng 0, 1, 2 · Bụi: vùng 20, 21, 22</td></tr>
<tr><td>Nhóm thiết bị</td><td>I: mỏ hầm lò · II: môi trường khí (IIA, IIB, IIC) · III: môi trường bụi (IIIA, IIIB, IIIC)</td></tr>
<tr><td>Mức bảo vệ</td><td>Rất cao · Cao · Tăng cường</td></tr>
<tr><td>Cấp nhiệt độ (nhóm II)</td><td>T1 450 °C · T2 300 °C · T3 200 °C · T4 135 °C · T5 100 °C · T6 85 °C</td></tr>
</tbody></table>
<h2>Chỉ Có Hình Thức Chứng Nhận</h2>
<p>Khác với nhiều quy chuẩn TR CU khác, thiết bị phòng nổ <b>không được tự tuyên bố hợp chuẩn</b>: việc xác nhận sự phù hợp là bắt buộc và chỉ thực hiện bằng chứng nhận (Điều 6). Tổ chức chứng nhận và phòng thử nghiệm phải có trong sổ đăng ký thống nhất của liên minh.</p>
<table class="tbl-nb"><thead><tr><th>Trường hợp</th><th>Sơ đồ</th><th>Thời hạn chứng nhận</th></tr></thead><tbody>
<tr><td>Sản xuất hàng loạt</td><td>1с: thử mẫu điển hình, đánh giá sản xuất, giám sát định kỳ</td><td>Tối đa 5 năm</td></tr>
<tr><td>Lô hàng</td><td>3с: thử mẫu của lô</td><td>Không ấn định</td></tr>
<tr><td>Từng thiết bị</td><td>4с: thử từng thiết bị</td><td>Không ấn định</td></tr>
</tbody></table>
<p>Người nộp đơn phải là pháp nhân hoặc cá nhân kinh doanh đăng ký tại một nước thành viên. Với sơ đồ 1с là nhà sản xuất hoặc người thực hiện chức năng của nhà sản xuất nước ngoài theo hợp đồng; với sơ đồ 3с và 4с có thể là người bán.</p>
<h2>Ghi Nhãn Bắt Buộc</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>Nhà Sản Xuất</b><small>Tên hoặc nhãn hiệu đã đăng ký</small></li>
<li><span class="n">2</span><b>Loại Thiết Bị</b><small>Ký hiệu kiểu, loại</small></li>
<li><span class="n">3</span><b>Số Xuất Xưởng</b><small>Số sê-ri của thiết bị</small></li>
<li><span class="n">4</span><b>Số Chứng Nhận</b><small>Số giấy chứng nhận hợp chuẩn</small></li>
<li class="hl"><span class="n">5</span><b>Ký Hiệu Phòng Nổ</b><small>Kèm dấu đặc biệt an toàn cháy nổ (Phụ lục 2, cao tối thiểu 10 mm)</small></li>
</ol>
<p>Nhãn phải nằm trên thân thiết bị hoặc trên biển nhãn, nhìn thấy được mà không cần tháo lắp, và giữ được suốt thời gian sử dụng (Điều 4). Nhãn và tài liệu bằng tiếng Nga, và bằng ngôn ngữ nhà nước nếu luật nước thành viên yêu cầu. Dấu EAC được gắn trên từng thiết bị trước khi đưa ra thị trường (Điều 7).</p>') WHERE page_id = @pid AND locale = 'vi';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'en', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'en');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">Equipment used in potentially explosive atmospheres (flammable gas, vapour, mist or dust) must be certified under TR CU 012/2011 "On the safety of equipment for work in explosive atmospheres", commonly called TR CU Ex, before it can be placed on the market in Kazakhstan and the other EAEU states.</p>
<h2>Legal Basis</h2>
<p>TR CU 012/2011 was adopted by Customs Union Commission Decision No. 825 of 18/10/2011 and has applied since 15/02/2013.</p>
<h2>Which Equipment Is Covered?</h2>
<p>The regulation applies to electrical equipment, including Ex components, and non-electrical equipment for work in explosive atmospheres (Article 1). Equipment includes machines, apparatus, installations, their control and protection components, protective devices and measuring instruments.</p>
<p>It does not apply to: medical devices; equipment where the explosion hazard comes only from explosives or unstable chemical substances; household equipment where an explosive atmosphere can only arise from an unforeseen gas leak; personal protective equipment; sea and inland vessels, mobile offshore drilling units and the equipment on them; public transport vehicles; nuclear weapons and nuclear defence research facilities (except equipment located in their explosive zones).</p>
<h2>Classification Under Annex 1</h2>
<table class="tbl-nb"><thead><tr><th>Criterion</th><th>Classification</th></tr></thead><tbody>
<tr><td>Hazardous zones</td><td>Gas: zones 0, 1, 2 · Dust: zones 20, 21, 22</td></tr>
<tr><td>Equipment groups</td><td>I: underground mines · II: gas atmospheres (IIA, IIB, IIC) · III: dust atmospheres (IIIA, IIIB, IIIC)</td></tr>
<tr><td>Protection levels</td><td>Very high · High · Increased</td></tr>
<tr><td>Temperature classes (group II)</td><td>T1 450 °C · T2 300 °C · T3 200 °C · T4 135 °C · T5 100 °C · T6 85 °C</td></tr>
</tbody></table>
<h2>Certification Only</h2>
<p>Unlike many other TR CU regulations, explosion-protected equipment <b>cannot be covered by a declaration of conformity</b>: conformity assessment is mandatory and takes the form of certification only (Article 6). The certification body and testing laboratory must be included in the union''s single register.</p>
<table class="tbl-nb"><thead><tr><th>Case</th><th>Scheme</th><th>Certificate validity</th></tr></thead><tbody>
<tr><td>Serial production</td><td>1с: type sample testing, production assessment, surveillance</td><td>Up to 5 years</td></tr>
<tr><td>Batch</td><td>3с: testing samples from the batch</td><td>No fixed term</td></tr>
<tr><td>Single item</td><td>4с: testing the item</td><td>No fixed term</td></tr>
</tbody></table>
<p>The applicant must be a legal entity or individual entrepreneur registered in a member state. For scheme 1с it is the manufacturer or the person performing the functions of a foreign manufacturer under contract; for schemes 3с and 4с the seller may also apply.</p>
<h2>Mandatory Marking</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>Manufacturer</b><small>Name or registered trademark</small></li>
<li><span class="n">2</span><b>Equipment Type</b><small>Type designation</small></li>
<li><span class="n">3</span><b>Serial Number</b><small>Serial number of the unit</small></li>
<li><span class="n">4</span><b>Certificate Number</b><small>Number of the certificate of conformity</small></li>
<li class="hl"><span class="n">5</span><b>Ex Marking</b><small>With the special explosion safety sign (Annex 2, at least 10 mm high)</small></li>
</ol>
<p>The marking must be on the equipment surface or on a plate, visible without disassembly, and remain legible for the whole service life (Article 4). Marking and documents are in Russian, and in the state language where a member state''s law requires it. The EAC mark is applied to each unit before it is placed on the market (Article 7).</p>') WHERE page_id = @pid AND locale = 'en';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'ko', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'ko');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">폭발 위험 환경(가연성 가스, 증기, 미스트 또는 분진)에서 사용하는 설비를 카자흐스탄 및 다른 EAEU 회원국에서 유통하려면 TR CU 012/2011 「폭발 위험 환경용 설비의 안전」(일반적으로 TR CU Ex) 인증이 필요합니다.</p>
<h2>근거 법령</h2>
<p>TR CU 012/2011은 관세동맹위원회 2011년 10월 18일 결정 제825호로 채택되었으며 2013년 2월 15일부터 시행되고 있습니다.</p>
<h2>적용 대상 설비</h2>
<p>이 규정은 폭발 위험 환경에서 사용하는 전기 설비(Ex 부품 포함)와 비전기 설비에 적용됩니다(제1조). 설비에는 기계, 기기, 시스템, 그 제어·보호 구성품, 보호 장치 및 계측기가 포함됩니다.</p>
<p>적용 제외: 의료기기, 폭발성 물질이나 불안정한 화합물로만 폭발 위험이 생기는 설비, 예기치 않은 가연성 가스 누출로만 폭발 분위기가 생기는 가정용·비산업용 설비, 개인보호구, 해상·내수 선박, 이동식 해양 시추 플랫폼 및 그 위의 설비, 대중교통 수단, 핵무기 및 핵 방위 연구시설(그 안의 폭발 위험 구역에 있는 설비는 제외).</p>
<h2>부속서 1에 따른 분류</h2>
<table class="tbl-nb"><thead><tr><th>항목</th><th>분류</th></tr></thead><tbody>
<tr><td>위험 구역</td><td>가스: 0, 1, 2종 · 분진: 20, 21, 22종</td></tr>
<tr><td>설비 그룹</td><td>I: 갱내 광산 · II: 가스 분위기(IIA, IIB, IIC) · III: 분진 분위기(IIIA, IIIB, IIIC)</td></tr>
<tr><td>방폭 수준</td><td>매우 높음 · 높음 · 강화</td></tr>
<tr><td>온도 등급(그룹 II)</td><td>T1 450 °C · T2 300 °C · T3 200 °C · T4 135 °C · T5 100 °C · T6 85 °C</td></tr>
</tbody></table>
<h2>인증만 가능</h2>
<p>다른 많은 TR CU와 달리 방폭 설비는 <b>적합성 선언으로 대체할 수 없습니다</b>. 적합성 확인은 의무이며 인증 형식으로만 이루어집니다(제6조). 인증기관과 시험소는 연합 통합 등록부에 등재되어 있어야 합니다.</p>
<table class="tbl-nb"><thead><tr><th>구분</th><th>체계</th><th>인증서 유효 기간</th></tr></thead><tbody>
<tr><td>양산 제품</td><td>1с: 형식 시료 시험, 생산 평가, 사후 관리</td><td>최대 5년</td></tr>
<tr><td>로트</td><td>3с: 로트 시료 시험</td><td>기간 제한 없음</td></tr>
<tr><td>단일 설비</td><td>4с: 해당 설비 시험</td><td>기간 제한 없음</td></tr>
</tbody></table>
<p>신청인은 회원국에 등록된 법인 또는 개인사업자여야 합니다. 1с 체계는 제조사 또는 계약에 따라 해외 제조사의 기능을 수행하는 자, 3с·4с 체계는 판매자도 신청할 수 있습니다.</p>
<h2>필수 표시 사항</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>제조사</b><small>명칭 또는 등록 상표</small></li>
<li><span class="n">2</span><b>설비 형식</b><small>형식 표기</small></li>
<li><span class="n">3</span><b>제조 번호</b><small>설비의 일련번호</small></li>
<li><span class="n">4</span><b>인증서 번호</b><small>적합성 인증서 번호</small></li>
<li class="hl"><span class="n">5</span><b>방폭 표시</b><small>특수 방폭 안전 표지 포함(부속서 2, 높이 최소 10 mm)</small></li>
</ol>
<p>표시는 분해하지 않고 볼 수 있도록 설비 표면 또는 명판에 하고, 사용 기간 내내 유지되어야 합니다(제4조). 표시와 문서는 러시아어로, 회원국 법령이 요구하는 경우 해당 국가 공용어로도 작성합니다. EAC 마크는 시장 출시 전에 각 설비에 표시합니다(제7조).</p>') WHERE page_id = @pid AND locale = 'ko';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'ru', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'ru');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">Оборудование для работы во взрывоопасных средах (горючие газы, пары, туманы или пыль) до выпуска в обращение в Казахстане и других государствах ЕАЭС подлежит сертификации по ТР ТС 012/2011 «О безопасности оборудования для работы во взрывоопасных средах» (ТР ТС Ex).</p>
<h2>Нормативная база</h2>
<p>ТР ТС 012/2011 принят Решением Комиссии Таможенного союза № 825 от 18.10.2011 и вступил в силу 15.02.2013.</p>
<h2>На какое оборудование распространяется</h2>
<p>Регламент распространяется на электрическое оборудование, включая Ex-компоненты, и неэлектрическое оборудование для работы во взрывоопасных средах (статья 1). К оборудованию относятся машины, аппараты, установки, элементы их систем управления и защиты, защитные устройства и контрольно-измерительные приборы.</p>
<p>Регламент не распространяется на: изделия медицинского назначения; оборудование, опасность взрыва которого возникает только из-за взрывоопасных веществ и нестойких химических соединений; бытовое и непроизводственное оборудование, где взрывоопасная среда образуется вследствие непредвиденной утечки горючего газа; средства индивидуальной защиты; морские и речные суда, передвижные морские и буровые платформы и оборудование на них; транспортные средства общего пользования; ядерное оружие и исследовательские установки ядерно-оборонного комплекса (кроме оборудования, находящегося во взрывоопасных зонах).</p>
<h2>Классификация по приложению 1</h2>
<table class="tbl-nb"><thead><tr><th>Показатель</th><th>Классификация</th></tr></thead><tbody>
<tr><td>Взрывоопасные зоны</td><td>Газ: классы 0, 1, 2 · Пыль: классы 20, 21, 22</td></tr>
<tr><td>Группы оборудования</td><td>I: подземные выработки шахт · II: газовые среды (IIA, IIB, IIC) · III: пылевые среды (IIIA, IIIB, IIIC)</td></tr>
<tr><td>Уровни взрывозащиты</td><td>Очень высокий · Высокий · Повышенный</td></tr>
<tr><td>Температурные классы (группа II)</td><td>T1 450 °C · T2 300 °C · T3 200 °C · T4 135 °C · T5 100 °C · T6 85 °C</td></tr>
</tbody></table>
<h2>Только сертификация</h2>
<p>В отличие от многих других ТР ТС, для взрывозащищенного оборудования <b>декларирование не применяется</b>: подтверждение соответствия обязательно и осуществляется только в форме сертификации (статья 6). Орган по сертификации и испытательная лаборатория должны быть включены в Единый реестр.</p>
<table class="tbl-nb"><thead><tr><th>Случай</th><th>Схема</th><th>Срок действия сертификата</th></tr></thead><tbody>
<tr><td>Серийное производство</td><td>1с: испытания типового образца, анализ производства, инспекционный контроль</td><td>Не более 5 лет</td></tr>
<tr><td>Партия</td><td>3с: испытания образцов из партии</td><td>Не устанавливается</td></tr>
<tr><td>Единичное изделие</td><td>4с: испытания единичного изделия</td><td>Не устанавливается</td></tr>
</tbody></table>
<p>Заявитель — юридическое лицо или индивидуальный предприниматель, зарегистрированный в государстве-члене. По схеме 1с — изготовитель или лицо, выполняющее функции иностранного изготовителя по договору; по схемам 3с и 4с заявителем может быть также продавец.</p>
<h2>Обязательная маркировка</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>Изготовитель</b><small>Наименование или зарегистрированный товарный знак</small></li>
<li><span class="n">2</span><b>Тип оборудования</b><small>Обозначение типа</small></li>
<li><span class="n">3</span><b>Заводской номер</b><small>Серийный номер изделия</small></li>
<li><span class="n">4</span><b>Номер сертификата</b><small>Номер сертификата соответствия</small></li>
<li class="hl"><span class="n">5</span><b>Маркировка взрывозащиты</b><small>Со специальным знаком взрывобезопасности (приложение 2, высота не менее 10 мм)</small></li>
</ol>
<p>Маркировка наносится на поверхность оборудования или табличку, доступные для осмотра без разборки, и сохраняется в течение всего срока службы (статья 4). Маркировка и документация — на русском языке и на государственном языке государства-члена, если это предусмотрено его законодательством. Знак EAC наносится на каждую единицу оборудования до выпуска в обращение (статья 7).</p>') WHERE page_id = @pid AND locale = 'ru';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'kk', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'kk');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">Жарылыс қаупі бар ортада (жанғыш газ, бу, тұман немесе шаң) жұмыс істеуге арналған жабдық Қазақстанда және басқа ЕАЭО мемлекеттерінде айналымға шығарылғанға дейін КО ТР 012/2011 «Жарылыс қаупі бар ортада жұмыс істеуге арналған жабдықтың қауіпсіздігі туралы» (КО ТР Ex) бойынша сертификатталуы тиіс.</p>
<h2>Нормативтік негіз</h2>
<p>КО ТР 012/2011 Кеден одағы Комиссиясының 18.10.2011 № 825 шешімімен қабылданған және 15.02.2013 бастап қолданылады.</p>
<h2>Қандай жабдыққа қолданылады</h2>
<p>Регламент жарылыс қаупі бар ортада жұмыс істеуге арналған электр жабдығына, оның ішінде Ex-компоненттерге, және электрлік емес жабдыққа қолданылады (1-бап). Жабдыққа машиналар, аппараттар, қондырғылар, олардың басқару және қорғау жүйелерінің элементтері, қорғаныс құрылғылары және бақылау-өлшеу аспаптары жатады.</p>
<p>Регламент мыналарға қолданылмайды: медициналық бұйымдар; жарылыс қаупі тек жарылғыш заттар мен тұрақсыз химиялық қосылыстардан туындайтын жабдық; жанғыш газдың күтпеген ағуынан ғана жарылыс қаупі бар орта пайда болатын тұрмыстық және өндірістік емес жабдық; жеке қорғану құралдары; теңіз және өзен кемелері, жылжымалы теңіз және бұрғылау платформалары және ондағы жабдық; жалпы пайдаланымдағы көлік құралдары; ядролық қару және ядролық-қорғаныс кешенінің зерттеу қондырғылары (олардың жарылыс қаупі бар аймақтарындағы жабдықты қоспағанда).</p>
<h2>1-қосымша бойынша жіктеу</h2>
<table class="tbl-nb"><thead><tr><th>Көрсеткіш</th><th>Жіктеу</th></tr></thead><tbody>
<tr><td>Жарылыс қаупі бар аймақтар</td><td>Газ: 0, 1, 2 класс · Шаң: 20, 21, 22 класс</td></tr>
<tr><td>Жабдық топтары</td><td>I: шахталардың жерасты қазбалары · II: газ орталары (IIA, IIB, IIC) · III: шаң орталары (IIIA, IIIB, IIIC)</td></tr>
<tr><td>Жарылыстан қорғау деңгейлері</td><td>Өте жоғары · Жоғары · Арттырылған</td></tr>
<tr><td>Температуралық кластар (II топ)</td><td>T1 450 °C · T2 300 °C · T3 200 °C · T4 135 °C · T5 100 °C · T6 85 °C</td></tr>
</tbody></table>
<h2>Тек сертификаттау</h2>
<p>Басқа көптеген КО ТР-дан айырмашылығы, жарылыстан қорғалған жабдық үшін <b>декларациялау қолданылмайды</b>: сәйкестікті растау міндетті және тек сертификаттау нысанында жүзеге асырылады (6-бап). Сертификаттау органы мен сынақ зертханасы Бірыңғай тізілімге енгізілген болуы тиіс.</p>
<table class="tbl-nb"><thead><tr><th>Жағдай</th><th>Схема</th><th>Сертификаттың қолданылу мерзімі</th></tr></thead><tbody>
<tr><td>Сериялық өндіріс</td><td>1с: үлгілік үлгіні сынау, өндірісті талдау, инспекциялық бақылау</td><td>5 жылдан аспайды</td></tr>
<tr><td>Партия</td><td>3с: партиядан алынған үлгілерді сынау</td><td>Белгіленбейді</td></tr>
<tr><td>Бірлі-жарым бұйым</td><td>4с: бұйымның өзін сынау</td><td>Белгіленбейді</td></tr>
</tbody></table>
<p>Өтініш беруші — мүше мемлекетте тіркелген заңды тұлға немесе жеке кәсіпкер. 1с схемасы бойынша — дайындаушы немесе шарт бойынша шетелдік дайындаушының функцияларын орындайтын тұлға; 3с және 4с схемалары бойынша сатушы да өтініш бере алады.</p>
<h2>Міндетті таңбалау</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>Дайындаушы</b><small>Атауы немесе тіркелген тауар белгісі</small></li>
<li><span class="n">2</span><b>Жабдық түрі</b><small>Түрінің белгіленуі</small></li>
<li><span class="n">3</span><b>Зауыттық нөмір</b><small>Бұйымның сериялық нөмірі</small></li>
<li><span class="n">4</span><b>Сертификат нөмірі</b><small>Сәйкестік сертификатының нөмірі</small></li>
<li class="hl"><span class="n">5</span><b>Жарылыстан қорғау таңбасы</b><small>Арнайы жарылыс қауіпсіздігі белгісімен (2-қосымша, биіктігі кемінде 10 мм)</small></li>
</ol>
<p>Таңба жабдықтың бетіне немесе бөлшектемей көруге болатын тақтайшаға салынады және бүкіл қызмет мерзімі бойы сақталады (4-бап). Таңбалау мен құжаттама орыс тілінде, ал мүше мемлекеттің заңнамасы талап етсе, мемлекеттік тілде де жасалады. EAC таңбасы айналымға шығарылғанға дейін жабдықтың әрбір бірлігіне қойылады (7-бап).</p>') WHERE page_id = @pid AND locale = 'kk';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'zh', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'zh');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">在爆炸性环境（可燃气体、蒸气、薄雾或粉尘）中使用的设备，在哈萨克斯坦及其他欧亚经济联盟国家上市前，须按TR CU 012/2011《爆炸性环境用设备安全》（通称TR CU Ex）取得认证。</p>
<h2>法律依据</h2>
<p>TR CU 012/2011由关税同盟委员会2011年10月18日第825号决定通过，自2013年2月15日起施行。</p>
<h2>适用设备</h2>
<p>本法规适用于爆炸性环境用电气设备（包括Ex元件）和非电气设备（第1条）。设备包括机器、装置、系统、其控制和保护部件、保护装置以及测量仪表。</p>
<p>不适用于：医疗器械；仅因爆炸物或不稳定化学物质而产生爆炸危险的设备；仅因意外可燃气体泄漏才形成爆炸性环境的家用和非工业设备；个人防护装备；海船、内河船舶、移动式海上钻井平台及其上的设备；公共交通工具；核武器及核防务研究设施（位于其爆炸危险区内的设备除外）。</p>
<h2>附件1分类</h2>
<table class="tbl-nb"><thead><tr><th>指标</th><th>分类</th></tr></thead><tbody>
<tr><td>危险区域</td><td>气体：0区、1区、2区 · 粉尘：20区、21区、22区</td></tr>
<tr><td>设备类别</td><td>I：煤矿井下 · II：气体环境（IIA、IIB、IIC） · III：粉尘环境（IIIA、IIIB、IIIC）</td></tr>
<tr><td>防爆等级</td><td>很高 · 高 · 加强</td></tr>
<tr><td>温度组别（II类）</td><td>T1 450 °C · T2 300 °C · T3 200 °C · T4 135 °C · T5 100 °C · T6 85 °C</td></tr>
</tbody></table>
<h2>仅限认证</h2>
<p>与许多其他TR CU法规不同，防爆设备<b>不能以合格声明代替</b>：合格确认为强制性，且仅以认证形式进行（第6条）。认证机构和检测实验室须列入联盟统一登记册。</p>
<table class="tbl-nb"><thead><tr><th>情形</th><th>模式</th><th>证书有效期</th></tr></thead><tbody>
<tr><td>批量生产</td><td>1с：型式样品检测、生产评估、监督检查</td><td>最长5年</td></tr>
<tr><td>单批</td><td>3с：批次样品检测</td><td>无固定期限</td></tr>
<tr><td>单件设备</td><td>4с：单件检测</td><td>无固定期限</td></tr>
</tbody></table>
<p>申请人须为在成员国注册的法人或个体经营者。模式1с为制造商或依合同履行外国制造商职能的人；模式3с和4с销售商也可申请。</p>
<h2>强制标识</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>制造商</b><small>名称或注册商标</small></li>
<li><span class="n">2</span><b>设备型号</b><small>型号标识</small></li>
<li><span class="n">3</span><b>出厂编号</b><small>设备序列号</small></li>
<li><span class="n">4</span><b>证书编号</b><small>合格证书编号</small></li>
<li class="hl"><span class="n">5</span><b>防爆标志</b><small>附特殊防爆安全标志（附件2，高度不小于10 mm）</small></li>
</ol>
<p>标识须位于设备表面或铭牌上，无需拆卸即可看到，并在整个使用寿命内保持清晰（第4条）。标识和文件使用俄语，成员国法律有要求时还须使用该国国家语言。EAC标志须在上市前加贴在每台设备上（第7条）。</p>') WHERE page_id = @pid AND locale = 'zh';
SET @t := (SELECT MAX(id) + 1 FROM page_translations);
INSERT INTO page_translations (id, page_id, locale, title, subtitle, hero_image, side_image, content, meta_title, meta_description, meta_keywords)
  SELECT @t, e.page_id, 'ja', e.title, e.subtitle, e.hero_image, e.side_image, e.content, e.meta_title, e.meta_description, e.meta_keywords FROM page_translations e
  WHERE e.page_id = @pid AND e.locale = 'en' AND NOT EXISTS (SELECT 1 FROM page_translations x WHERE x.page_id = @pid AND x.locale = 'ja');
UPDATE page_translations SET content = JSON_QUOTE('<p class="lead">爆発性雰囲気（可燃性ガス、蒸気、ミスト、粉じん）で使用する機器をカザフスタンおよび他のEAEU加盟国で流通させるには、TR CU 012/2011「爆発性雰囲気で使用する機器の安全性について」（通称TR CU Ex）に基づく認証が必要です。</p>
<h2>法的根拠</h2>
<p>TR CU 012/2011は関税同盟委員会決定第825号（2011年10月18日）により採択され、2013年2月15日から適用されています。</p>
<h2>対象となる機器</h2>
<p>本規則は、爆発性雰囲気で使用する電気機器（Ex部品を含む）および非電気機器に適用されます（第1条）。機器には、機械、装置、設備、その制御・保護部品、保護装置および計測器が含まれます。</p>
<p>適用除外：医療機器、爆発物や不安定な化学物質のみにより爆発の危険が生じる機器、予期しない可燃性ガスの漏れによってのみ爆発性雰囲気が生じる家庭用・非工業用機器、個人用保護具、海洋・内水船舶、移動式海洋掘削プラットフォームおよびその上の機器、公共交通機関、核兵器および核防衛研究施設（その爆発危険区域内にある機器を除く）。</p>
<h2>附属書1による分類</h2>
<table class="tbl-nb"><thead><tr><th>項目</th><th>分類</th></tr></thead><tbody>
<tr><td>危険区域</td><td>ガス：0種、1種、2種 · 粉じん：20種、21種、22種</td></tr>
<tr><td>機器グループ</td><td>I：坑内鉱山 · II：ガス雰囲気（IIA、IIB、IIC） · III：粉じん雰囲気（IIIA、IIIB、IIIC）</td></tr>
<tr><td>防爆レベル</td><td>非常に高い · 高い · 強化</td></tr>
<tr><td>温度等級（グループII）</td><td>T1 450 °C · T2 300 °C · T3 200 °C · T4 135 °C · T5 100 °C · T6 85 °C</td></tr>
</tbody></table>
<h2>認証のみ</h2>
<p>他の多くのTR CUと異なり、防爆機器は<b>適合宣言で代替できません</b>。適合性確認は義務であり、認証の形式でのみ行われます（第6条）。認証機関と試験所は連合統一登録簿に登録されている必要があります。</p>
<table class="tbl-nb"><thead><tr><th>区分</th><th>スキーム</th><th>証明書の有効期間</th></tr></thead><tbody>
<tr><td>量産品</td><td>1с：型式サンプル試験、製造評価、監視</td><td>最長5年</td></tr>
<tr><td>ロット</td><td>3с：ロットからのサンプル試験</td><td>期間の定めなし</td></tr>
<tr><td>単品</td><td>4с：当該機器の試験</td><td>期間の定めなし</td></tr>
</tbody></table>
<p>申請者は加盟国で登録された法人または個人事業主でなければなりません。スキーム1сは製造者または契約に基づき外国製造者の機能を果たす者、スキーム3сおよび4сは販売者も申請できます。</p>
<h2>必須表示</h2>
<ol class="steps orbit">
<li><span class="n">1</span><b>製造者</b><small>名称または登録商標</small></li>
<li><span class="n">2</span><b>機器の型式</b><small>型式表示</small></li>
<li><span class="n">3</span><b>製造番号</b><small>機器のシリアル番号</small></li>
<li><span class="n">4</span><b>証明書番号</b><small>適合証明書の番号</small></li>
<li class="hl"><span class="n">5</span><b>防爆表示</b><small>特別防爆安全標識付き（附属書2、高さ10 mm以上）</small></li>
</ol>
<p>表示は分解せずに確認できる機器表面または銘板に行い、耐用期間中保持されなければなりません（第4条）。表示と文書はロシア語で、加盟国の法令が求める場合はその国の国語でも作成します。EACマークは市場出荷前に各機器に表示します（第7条）。</p>') WHERE page_id = @pid AND locale = 'ja';

SELECT p.slug, pt.locale, JSON_TYPE(pt.content) AS kieu, CHAR_LENGTH(pt.content) AS do_dai FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug IN ('kazakhstan-trcu','kazakhstan-trcu-ex') ORDER BY p.slug, pt.locale;
