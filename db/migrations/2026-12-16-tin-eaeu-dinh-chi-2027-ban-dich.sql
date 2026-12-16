-- 0158a: tin EAEU dinh chi 2027 - them en, ko, ru, kk, zh, ja; cap nhat noi dung vi (bo o chu a-i).
--   Sao luu noi dung vi cu vao bk_0158_posts. Chay lai nhieu lan khong sao.
--   Hoan tac: 2026-12-16-tin-eaeu-dinh-chi-2027-ban-dich-hoantac.sql
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0158_posts AS SELECT * FROM posts WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-2027' AND locale = 'vi';
UPDATE posts SET content = '<p class="lead">Ngày 10/12/2026, Hội đồng liên chính phủ Á-Âu ban hành quy trình chung cho 5 nước EAEU để đình chỉ, chấm dứt và khôi phục hiệu lực chứng nhận, công bố hợp quy EAC và biên bản thử nghiệm không hợp lệ, áp dụng từ 01/01/2027. Kèm theo là gói 12 biện pháp triển khai đến hết năm 2028.</p>
<div class="ea-doc">
<div><small>Quyết định số 6 · 10/12/2026</small><b>Quy trình đình chỉ, chấm dứt và khôi phục hiệu lực</b><em>Hiệu lực 01/01/2027</em></div>
<div><small>Chỉ thị số 19 · 10/12/2026</small><b>Gói 12 biện pháp chống hồ sơ không hợp lệ</b><em>Triển khai đến quý IV/2028</em></div>
</div>
<h2>9 trường hợp bị đình chỉ</h2>
<div class="ea-case">
<div><b>Ngoài phạm vi công nhận</b></div>
<div><b>Sai quy trình, sai sơ đồ</b></div>
<div><b>Sai phương pháp thử</b></div>
<div><b>Sai lấy mẫu</b></div>
<div><b>Thử nghiệm không thực hiện hoặc biên bản không có thật</b></div>
<div><b>Sản phẩm không phù hợp</b></div>
<div><b>Không xuất trình hồ sơ khi được yêu cầu</b></div>
<div><b>Nước cấp xác nhận không có biên bản thử nghiệm</b></div>
<div><b>Không có chứng từ nhập mẫu thử</b></div>
</div>
<h2>Nước khác cấp vẫn bị đình chỉ</h2>
<p>Nước phát hiện vi phạm được đình chỉ ngay trên lãnh thổ mình chứng nhận do nước khác cấp. Việc chấm dứt hiệu lực do nước đã cấp quyết định, thông qua Ủy ban Kinh tế Á-Âu (EEC):</p>
<ol class="ea-relay">
<li class="a"><b>Nước A phát hiện vi phạm, đình chỉ trên lãnh thổ nước A</b></li>
<li><span>≤ 5 ngày làm việc</span><b>Thông báo cho EEC kèm bằng chứng</b></li>
<li><span>≤ 5 ngày làm việc</span><b>EEC chuyển cho nước B (nước đã cấp)</b></li>
<li class="b"><span>≤ 15 ngày làm việc</span><b>Nước B xem xét và xử lý</b></li>
</ol>
<p>Doanh nghiệp có <b>5 ngày làm việc</b> từ ngày bị đình chỉ để nộp bằng chứng đã khắc phục. Khắc phục được thì khôi phục hiệu lực, không thì chấm dứt hiệu lực.</p>
<h2>Tổ chức chứng nhận bị loại khỏi danh bạ EAEU khi</h2>
<div class="ea-three">
<div><strong>≥ 3</strong><b>chứng nhận cấp sai trong một lần kiểm tra</b></div>
<div><strong>≥ 3 lần</strong><b>cấp sai trong 1 năm</b></div>
<div><strong>1 năm</strong><b>cấp sai dẫn đến hàng không đạt ra thị trường</b></div>
</div>
<h2>Mốc đáng chú ý</h2>
<ol class="ea-road">
<li class="hl"><b>01/01/2027</b><p>Áp dụng quy trình đình chỉ chung.</p></li>
<li><b>Quý II/2027</b><p>Siết tiêu chí vào danh bạ tổ chức chứng nhận; hải quan nhận dữ liệu chứng nhận.</p></li>
<li class="hl"><b>Quý IV/2027</b><p>Chứng nhận ghi số tờ khai hải quan của mẫu thử nhập khẩu.</p></li>
<li><b>Quý IV/2028</b><p>Sổ đăng ký chung người được ủy quyền và biên bản thử nghiệm.</p></li>
</ol>
<h2>Doanh nghiệp nên làm gì</h2>
<ul class="ea-todo">
<li><b>Tra tình trạng chứng nhận trên sổ đăng ký chung EAEU</b></li>
<li><b>Kiểm tra tổ chức chứng nhận còn trong danh bạ, đúng phạm vi</b></li>
<li><b>Giữ đủ biên bản thử nghiệm và hồ sơ gốc</b></li>
<li><b>Lưu chứng từ gửi và nhập khẩu mẫu thử</b></li>
</ul>
<p class="ea-note">Nguồn: <a href="https://docs.eaeunion.org/documents/457/11083/" rel="noopener noreferrer" target="_blank">Quyết định số 6</a> và <a href="https://docs.eaeunion.org/documents/458/11086/" rel="noopener noreferrer" target="_blank">Chỉ thị số 19</a> ngày 10/12/2026 của Hội đồng liên chính phủ Á-Âu.</p>
' WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-2027' AND locale = 'vi';
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'en', 'eaeu-dinh-chi-chung-nhan-2027', 'From 1 January 2027, the EAEU applies a common procedure for suspending invalid EAC certificates and declarations of conformity', 'Decision No. 6 of the Eurasian Intergovernmental Council sets one procedure for all five member states to suspend, terminate and restore EAC certificates; Order No. 19 adds 12 measures to be implemented by 2028.', '<p class="lead">On 10 December 2026, the Eurasian Intergovernmental Council adopted a common procedure for the five EAEU member states to suspend, terminate and restore invalid EAC certificates, declarations of conformity and test reports, applicable from 1 January 2027. It comes with a package of 12 measures to be implemented by the end of 2028.</p>
<div class="ea-doc">
<div><small>Decision No. 6 · 10/12/2026</small><b>Procedure for suspension, termination and restoration</b><em>In force 01/01/2027</em></div>
<div><small>Order No. 19 · 10/12/2026</small><b>Package of 12 measures against invalid documents</b><em>Implementation until Q4 2028</em></div>
</div>
<h2>9 grounds for suspension</h2>
<div class="ea-case">
<div><b>Outside the scope of accreditation</b></div>
<div><b>Wrong procedure or scheme</b></div>
<div><b>Wrong test method</b></div>
<div><b>Wrong sampling</b></div>
<div><b>Tests not performed or test report not genuine</b></div>
<div><b>Non-compliant product</b></div>
<div><b>Documents not provided on request</b></div>
<div><b>Issuing state confirms the test report was never issued</b></div>
<div><b>No import documents for test samples</b></div>
</div>
<h2>Certificates issued in another state can still be suspended</h2>
<p>The state that detects a violation may immediately suspend, on its own territory, a certificate issued in another member state. Termination is decided by the issuing state, via the Eurasian Economic Commission (EEC):</p>
<ol class="ea-relay">
<li class="a"><b>State A detects the violation and suspends on its territory</b></li>
<li><span>≤ 5 working days</span><b>Notification to the EEC with evidence</b></li>
<li><span>≤ 5 working days</span><b>EEC forwards it to State B (issuing state)</b></li>
<li class="b"><span>≤ 15 working days</span><b>State B reviews and takes action</b></li>
</ol>
<p>The holder has <b>5 working days</b> from the suspension decision to submit evidence that the violation has been remedied. If remedied, the document is restored; if not, it is terminated.</p>
<h2>A certification body is removed from the EAEU register when</h2>
<div class="ea-three">
<div><strong>≥ 3</strong><b>certificates issued without grounds in one assessment</b></div>
<div><strong>≥ 3 times</strong><b>unjustified issuance within 1 year</b></div>
<div><strong>1 year</strong><b>unjustified issuance leading to non-compliant products on the market</b></div>
</div>
<h2>Key milestones</h2>
<ol class="ea-road">
<li class="hl"><b>01/01/2027</b><p>Common suspension procedure applies.</p></li>
<li><b>Q2 2027</b><p>Stricter criteria for the register of certification bodies; customs receive certificate data.</p></li>
<li class="hl"><b>Q4 2027</b><p>Certificates show the customs declaration number of imported test samples.</p></li>
<li><b>Q4 2028</b><p>Unified registers of authorised representatives and of test reports.</p></li>
</ol>
<h2>What exporters should do</h2>
<ul class="ea-todo">
<li><b>Check the certificate status in the EAEU unified register</b></li>
<li><b>Check that the certification body is still listed, with the right scope</b></li>
<li><b>Keep all test reports and original documents</b></li>
<li><b>Keep shipping and import documents for test samples</b></li>
</ul>
<p class="ea-note">Source: <a href="https://docs.eaeunion.org/documents/457/11083/" rel="noopener noreferrer" target="_blank">Decision No. 6</a> and <a href="https://docs.eaeunion.org/documents/458/11086/" rel="noopener noreferrer" target="_blank">Order No. 19</a> of 10 December 2026 of the Eurasian Intergovernmental Council.</p>
', '/images/news/eaeu-dinh-chi-2027.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'en' AND slug = 'eaeu-dinh-chi-chung-nhan-2027');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'ko', 'eaeu-dinh-chi-chung-nhan-2027', '2027년 1월 1일부터 EAEU, 부적합 EAC 인증서·적합성 선언 효력 정지 공통 절차 시행', '유라시아 정부간위원회 결정 제6호로 5개 회원국이 EAC 인증서의 효력 정지·종료·회복에 같은 절차를 적용하며, 지시 제19호는 2028년까지 시행할 12개 조치를 정했습니다.', '<p class="lead">2026년 12월 10일 유라시아 정부간위원회는 EAEU 5개 회원국이 부적합 EAC 인증서, 적합성 선언 및 시험성적서의 효력을 정지·종료·회복하는 공통 절차를 채택했습니다. 2027년 1월 1일부터 적용되며, 2028년 말까지 시행하는 12개 조치 패키지도 함께 채택되었습니다.</p>
<div class="ea-doc">
<div><small>결정 제6호 · 2026.12.10</small><b>효력 정지·종료·회복 절차</b><em>2027.01.01 시행</em></div>
<div><small>지시 제19호 · 2026.12.10</small><b>부적합 서류 대응 12개 조치 패키지</b><em>2028년 4분기까지 시행</em></div>
</div>
<h2>효력 정지 사유 9가지</h2>
<div class="ea-case">
<div><b>인정 범위 밖 발급</b></div>
<div><b>절차·인증 스킴 위반</b></div>
<div><b>시험 방법 위반</b></div>
<div><b>시료 채취 위반</b></div>
<div><b>시험 미실시 또는 허위 시험성적서</b></div>
<div><b>제품 부적합</b></div>
<div><b>요청 시 서류 미제출</b></div>
<div><b>발급국이 시험성적서 미발급 확인</b></div>
<div><b>시험 시료 수입 서류 없음</b></div>
</div>
<h2>다른 회원국이 발급한 인증서도 정지 가능</h2>
<p>위반을 적발한 회원국은 다른 회원국이 발급한 인증서라도 자국 영토에서 즉시 효력을 정지할 수 있습니다. 효력 종료는 유라시아경제위원회(EEC)를 거쳐 발급국이 결정합니다.</p>
<ol class="ea-relay">
<li class="a"><b>A국이 위반 적발, A국 영토에서 효력 정지</b></li>
<li><span>5영업일 이내</span><b>증빙과 함께 EEC에 통보</b></li>
<li><span>5영업일 이내</span><b>EEC가 B국(발급국)에 전달</b></li>
<li class="b"><span>15영업일 이내</span><b>B국 검토 및 조치</b></li>
</ol>
<p>효력 정지 결정일로부터 <b>5영업일</b> 이내에 위반 시정 증빙을 제출해야 합니다. 시정되면 효력이 회복되고, 그렇지 않으면 효력이 종료됩니다.</p>
<h2>인증기관이 EAEU 통합 명부에서 제외되는 경우</h2>
<div class="ea-three">
<div><strong>3건 이상</strong><b>한 번의 평가에서 근거 없이 발급한 인증서</b></div>
<div><strong>3회 이상</strong><b>1년 내 근거 없는 발급 반복</b></div>
<div><strong>1년</strong><b>근거 없는 발급으로 부적합 제품이 시장에 유통</b></div>
</div>
<h2>주요 일정</h2>
<ol class="ea-road">
<li class="hl"><b>2027.01.01</b><p>공통 효력 정지 절차 적용</p></li>
<li><b>2027년 2분기</b><p>인증기관 명부 등록 기준 강화, 세관이 인증서 정보 수신</p></li>
<li class="hl"><b>2027년 4분기</b><p>인증서에 수입 시험 시료의 세관 신고 번호 기재</p></li>
<li><b>2028년 4분기</b><p>권한 대리인 및 시험성적서 통합 명부 운영</p></li>
</ol>
<h2>수출 기업이 해야 할 일</h2>
<ul class="ea-todo">
<li><b>EAEU 통합 등록부에서 인증서 효력 상태 확인</b></li>
<li><b>인증기관이 명부에 있고 인정 범위가 맞는지 확인</b></li>
<li><b>시험성적서와 원본 서류 보관</b></li>
<li><b>시험 시료 발송·수입 서류 보관</b></li>
</ul>
<p class="ea-note">출처: 유라시아 정부간위원회 2026년 12월 10일 <a href="https://docs.eaeunion.org/documents/457/11083/" rel="noopener noreferrer" target="_blank">결정 제6호</a> 및 <a href="https://docs.eaeunion.org/documents/458/11086/" rel="noopener noreferrer" target="_blank">지시 제19호</a>.</p>
', '/images/news/eaeu-dinh-chi-2027.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'ko' AND slug = 'eaeu-dinh-chi-chung-nhan-2027');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'ru', 'eaeu-dinh-chi-chung-nhan-2027', 'С 1 января 2027 года в ЕАЭС действует единый порядок приостановления необоснованно выданных сертификатов и деклараций ЕАС', 'Решение Евразийского межправительственного совета № 6 устанавливает для пяти государств единый порядок приостановления, прекращения и возобновления действия документов ЕАС; распоряжение № 19 утверждает 12 мер с реализацией до 2028 года.', '<p class="lead">10 декабря 2026 года Евразийский межправительственный совет утвердил единый для пяти государств – членов ЕАЭС порядок приостановления, прекращения и возобновления действия сертификатов, деклараций о соответствии и протоколов испытаний, выданных с нарушениями. Порядок применяется с 1 января 2027 года. Одновременно утвержден комплекс из 12 мер со сроком реализации до конца 2028 года.</p>
<div class="ea-doc">
<div><small>Решение № 6 · 10.12.2026</small><b>Порядок приостановления, прекращения и возобновления действия</b><em>Вступает в силу 01.01.2027</em></div>
<div><small>Распоряжение № 19 · 10.12.2026</small><b>Комплекс из 12 мер против недобросовестных участников</b><em>Реализация до IV квартала 2028 г.</em></div>
</div>
<h2>9 оснований для приостановления</h2>
<div class="ea-case">
<div><b>Вне области аккредитации</b></div>
<div><b>Нарушение процедуры или схемы</b></div>
<div><b>Нарушение методик испытаний</b></div>
<div><b>Нарушение отбора образцов</b></div>
<div><b>Испытания не проводились или протокол недостоверен</b></div>
<div><b>Несоответствие продукции</b></div>
<div><b>Непредставление документов по запросу</b></div>
<div><b>Государство выдачи подтверждает невыдачу протокола</b></div>
<div><b>Нет документов о ввозе образцов</b></div>
</div>
<h2>Документы другого государства тоже приостанавливаются</h2>
<p>Государство, выявившее нарушение, может приостановить на своей территории действие документа, выданного в другом государстве-члене. Решение о прекращении действия принимает государство выдачи, информация передается через Евразийскую экономическую комиссию (ЕЭК):</p>
<ol class="ea-relay">
<li class="a"><b>Государство А выявляет нарушение и приостанавливает действие на своей территории</b></li>
<li><span>≤ 5 рабочих дней</span><b>Уведомление в ЕЭК с доказательствами</b></li>
<li><span>≤ 5 рабочих дней</span><b>ЕЭК направляет его в государство Б (выдачи)</b></li>
<li class="b"><span>≤ 15 рабочих дней</span><b>Государство Б рассматривает и принимает меры</b></li>
</ol>
<p>На представление документов об устранении нарушений отводится <b>5 рабочих дней</b> с даты решения о приостановлении. При устранении действие возобновляется, иначе – прекращается.</p>
<h2>Орган по сертификации исключается из единого реестра ЕАЭС, если</h2>
<div class="ea-three">
<div><strong>≥ 3</strong><b>необоснованно выданных документа в ходе одной оценки</b></div>
<div><strong>≥ 3 раз</strong><b>необоснованная выдача в течение 1 года</b></div>
<div><strong>1 год</strong><b>необоснованная выдача повлекла выпуск в обращение несоответствующей продукции</b></div>
</div>
<h2>Ключевые сроки</h2>
<ol class="ea-road">
<li class="hl"><b>01.01.2027</b><p>Применяется единый порядок приостановления.</p></li>
<li><b>II квартал 2027</b><p>Ужесточение критериев включения в реестр органов; таможня получает сведения о сертификатах.</p></li>
<li class="hl"><b>IV квартал 2027</b><p>В документах указывается номер таможенной декларации на ввезенные образцы.</p></li>
<li><b>IV квартал 2028</b><p>Единые реестры уполномоченных лиц и протоколов испытаний.</p></li>
</ol>
<h2>Что делать экспортерам</h2>
<ul class="ea-todo">
<li><b>Проверить статус документа в едином реестре ЕАЭС</b></li>
<li><b>Проверить, что орган по сертификации в реестре и область аккредитации подходит</b></li>
<li><b>Хранить протоколы испытаний и оригиналы документов</b></li>
<li><b>Хранить документы об отправке и ввозе образцов</b></li>
</ul>
<p class="ea-note">Источник: <a href="https://docs.eaeunion.org/documents/457/11083/" rel="noopener noreferrer" target="_blank">Решение № 6</a> и <a href="https://docs.eaeunion.org/documents/458/11086/" rel="noopener noreferrer" target="_blank">распоряжение № 19</a> Евразийского межправительственного совета от 10 декабря 2026 года.</p>
', '/images/news/eaeu-dinh-chi-2027.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'ru' AND slug = 'eaeu-dinh-chi-chung-nhan-2027');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'kk', 'eaeu-dinh-chi-chung-nhan-2027', '2027 жылғы 1 қаңтардан бастап ЕАЭО-да негізсіз берілген EAC сертификаттары мен декларацияларының қолданылуын тоқтата тұрудың бірыңғай тәртібі енгізіледі', 'Еуразиялық үкіметаралық кеңестің № 6 шешімі бес мемлекет үшін EAC құжаттарының қолданылуын тоқтата тұрудың, тоқтатудың және қайта бастаудың бірыңғай тәртібін белгілейді; № 19 өкім 2028 жылға дейін іске асырылатын 12 шараны бекітеді.', '<p class="lead">2026 жылғы 10 желтоқсанда Еуразиялық үкіметаралық кеңес ЕАЭО-ға мүше бес мемлекет үшін бұзушылықпен берілген сертификаттардың, сәйкестік туралы декларациялардың және сынақ хаттамаларының қолданылуын тоқтата тұрудың, тоқтатудың және қайта бастаудың бірыңғай тәртібін бекітті. Тәртіп 2027 жылғы 1 қаңтардан бастап қолданылады. Сонымен бірге 2028 жылдың соңына дейін іске асырылатын 12 шара кешені бекітілді.</p>
<div class="ea-doc">
<div><small>№ 6 шешім · 10.12.2026</small><b>Тоқтата тұру, тоқтату және қайта бастау тәртібі</b><em>01.01.2027 бастап күшіне енеді</em></div>
<div><small>№ 19 өкім · 10.12.2026</small><b>Жосықсыз қатысушыларға қарсы 12 шара кешені</b><em>2028 жылғы IV тоқсанға дейін</em></div>
</div>
<h2>Тоқтата тұрудың 9 негізі</h2>
<div class="ea-case">
<div><b>Аккредиттеу саласынан тыс</b></div>
<div><b>Рәсімді немесе схеманы бұзу</b></div>
<div><b>Сынақ әдістемесін бұзу</b></div>
<div><b>Үлгі іріктеуді бұзу</b></div>
<div><b>Сынақ жүргізілмеген немесе хаттама жалған</b></div>
<div><b>Өнімнің сәйкессіздігі</b></div>
<div><b>Сұрау бойынша құжаттарды ұсынбау</b></div>
<div><b>Берген мемлекет хаттаманың берілмегенін растайды</b></div>
<div><b>Үлгілерді әкелу құжаттары жоқ</b></div>
</div>
<h2>Басқа мемлекет берген құжаттар да тоқтатыла тұрады</h2>
<p>Бұзушылықты анықтаған мемлекет басқа мүше мемлекетте берілген құжаттың қолданылуын өз аумағында тоқтата тұра алады. Қолданылуын тоқтату туралы шешімді құжатты берген мемлекет қабылдайды, ақпарат Еуразиялық экономикалық комиссия (ЕЭК) арқылы беріледі:</p>
<ol class="ea-relay">
<li class="a"><b>А мемлекеті бұзушылықты анықтап, өз аумағында тоқтата тұрады</b></li>
<li><span>≤ 5 жұмыс күні</span><b>Дәлелдермен бірге ЕЭК-ке хабарлама</b></li>
<li><span>≤ 5 жұмыс күні</span><b>ЕЭК оны Б мемлекетіне (берген) жібереді</b></li>
<li class="b"><span>≤ 15 жұмыс күні</span><b>Б мемлекеті қарап, шара қолданады</b></li>
</ol>
<p>Бұзушылықтың жойылғанын растайтын құжаттарды ұсынуға тоқтата тұру туралы шешім қабылданған күннен бастап <b>5 жұмыс күні</b> беріледі. Жойылса – қолданылуы қайта басталады, әйтпесе – тоқтатылады.</p>
<h2>Сертификаттау органы ЕАЭО бірыңғай тізілімінен шығарылады, егер</h2>
<div class="ea-three">
<div><strong>≥ 3</strong><b>бір бағалау барысында негізсіз берілген құжат</b></div>
<div><strong>≥ 3 рет</strong><b>1 жыл ішінде негізсіз беру</b></div>
<div><strong>1 жыл</strong><b>негізсіз беру сәйкес емес өнімнің айналымға шығуына әкелді</b></div>
</div>
<h2>Негізгі мерзімдер</h2>
<ol class="ea-road">
<li class="hl"><b>01.01.2027</b><p>Бірыңғай тоқтата тұру тәртібі қолданылады.</p></li>
<li><b>2027 жылғы II тоқсан</b><p>Органдар тізіліміне енгізу өлшемшарттары күшейтіледі; кеден сертификаттар туралы мәлімет алады.</p></li>
<li class="hl"><b>2027 жылғы IV тоқсан</b><p>Құжаттарда әкелінген үлгілердің кедендік декларация нөмірі көрсетіледі.</p></li>
<li><b>2028 жылғы IV тоқсан</b><p>Уәкілетті тұлғалар мен сынақ хаттамаларының бірыңғай тізілімдері.</p></li>
</ol>
<h2>Экспорттаушыларға не істеу керек</h2>
<ul class="ea-todo">
<li><b>ЕАЭО бірыңғай тізілімінде құжат мәртебесін тексеру</b></li>
<li><b>Сертификаттау органының тізілімде бар екенін және аккредиттеу саласын тексеру</b></li>
<li><b>Сынақ хаттамалары мен түпнұсқа құжаттарды сақтау</b></li>
<li><b>Үлгілерді жөнелту және әкелу құжаттарын сақтау</b></li>
</ul>
<p class="ea-note">Дереккөз: Еуразиялық үкіметаралық кеңестің 2026 жылғы 10 желтоқсандағы <a href="https://docs.eaeunion.org/documents/457/11083/" rel="noopener noreferrer" target="_blank">№ 6 шешімі</a> және <a href="https://docs.eaeunion.org/documents/458/11086/" rel="noopener noreferrer" target="_blank">№ 19 өкімі</a>.</p>
', '/images/news/eaeu-dinh-chi-2027.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'kk' AND slug = 'eaeu-dinh-chi-chung-nhan-2027');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'zh', 'eaeu-dinh-chi-chung-nhan-2027', '2027年1月1日起，欧亚经济联盟实施暂停不当签发的EAC证书和符合性声明的统一程序', '欧亚政府间委员会第6号决定为五个成员国规定了暂停、终止和恢复EAC证书效力的统一程序；第19号指令批准了到2028年实施的12项措施。', '<p class="lead">2026年12月10日，欧亚政府间委员会通过了欧亚经济联盟五个成员国统一适用的程序，用于暂停、终止和恢复违规签发的证书、符合性声明和试验报告的效力，自2027年1月1日起适用。同时通过了一揽子12项措施，实施期至2028年底。</p>
<div class="ea-doc">
<div><small>第6号决定 · 2026.12.10</small><b>暂停、终止和恢复效力程序</b><em>2027.01.01起生效</em></div>
<div><small>第19号指令 · 2026.12.10</small><b>打击不合规文件的12项措施</b><em>实施至2028年第四季度</em></div>
</div>
<h2>暂停效力的9种情形</h2>
<div class="ea-case">
<div><b>超出认可范围</b></div>
<div><b>违反程序或认证模式</b></div>
<div><b>违反试验方法</b></div>
<div><b>违反抽样要求</b></div>
<div><b>未实际试验或试验报告不真实</b></div>
<div><b>产品不符合要求</b></div>
<div><b>未按要求提交文件</b></div>
<div><b>签发国确认未出具试验报告</b></div>
<div><b>无样品进口单证</b></div>
</div>
<h2>其他成员国签发的证书同样可被暂停</h2>
<p>发现违规的成员国可在本国境内立即暂停其他成员国签发证书的效力。终止效力由签发国决定，信息经欧亚经济委员会（EEC）传递：</p>
<ol class="ea-relay">
<li class="a"><b>A国发现违规，在A国境内暂停效力</b></li>
<li><span>≤ 5个工作日</span><b>向EEC通报并附证据</b></li>
<li><span>≤ 5个工作日</span><b>EEC转交B国（签发国）</b></li>
<li class="b"><span>≤ 15个工作日</span><b>B国审查并采取措施</b></li>
</ol>
<p>自暂停决定之日起，持证人须在<b>5个工作日</b>内提交违规已纠正的证据。纠正后恢复效力，否则终止效力。</p>
<h2>认证机构在以下情况下被移出欧亚经济联盟统一名录</h2>
<div class="ea-three">
<div><strong>≥ 3份</strong><b>一次评审中发现无依据签发的证书</b></div>
<div><strong>≥ 3次</strong><b>1年内重复无依据签发</b></div>
<div><strong>1年</strong><b>无依据签发导致不合格产品进入市场</b></div>
</div>
<h2>关键时间节点</h2>
<ol class="ea-road">
<li class="hl"><b>2027.01.01</b><p>统一暂停程序开始适用。</p></li>
<li><b>2027年第二季度</b><p>收紧认证机构列入名录的标准；海关获取证书数据。</p></li>
<li class="hl"><b>2027年第四季度</b><p>证书须注明进口试验样品的报关单号。</p></li>
<li><b>2028年第四季度</b><p>授权代表和试验报告统一登记册投入运行。</p></li>
</ol>
<h2>出口企业应做什么</h2>
<ul class="ea-todo">
<li><b>在欧亚经济联盟统一登记册中查询证书状态</b></li>
<li><b>确认认证机构仍在名录中且认可范围正确</b></li>
<li><b>保存试验报告和原始文件</b></li>
<li><b>保存样品寄送和进口单证</b></li>
</ul>
<p class="ea-note">来源：欧亚政府间委员会2026年12月10日<a href="https://docs.eaeunion.org/documents/457/11083/" rel="noopener noreferrer" target="_blank">第6号决定</a>和<a href="https://docs.eaeunion.org/documents/458/11086/" rel="noopener noreferrer" target="_blank">第19号指令</a>。</p>
', '/images/news/eaeu-dinh-chi-2027.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'zh' AND slug = 'eaeu-dinh-chi-chung-nhan-2027');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'ja', 'eaeu-dinh-chi-chung-nhan-2027', '2027年1月1日から、EAEUで不適正に発行されたEAC認証書・適合宣言の効力停止に関する共通手続きを適用', 'ユーラシア政府間評議会決定第6号により、5加盟国がEAC文書の効力停止・終了・回復に共通の手続きを適用します。指令第19号は2028年までに実施する12の措置を定めています。', '<p class="lead">2026年12月10日、ユーラシア政府間評議会は、違反して発行された認証書、適合宣言および試験報告書の効力を停止・終了・回復するための、EAEU加盟5か国共通の手続きを採択しました。2027年1月1日から適用されます。あわせて、2028年末までに実施する12の措置パッケージも採択されました。</p>
<div class="ea-doc">
<div><small>決定第6号 · 2026.12.10</small><b>効力の停止・終了・回復の手続き</b><em>2027.01.01施行</em></div>
<div><small>指令第19号 · 2026.12.10</small><b>不適正文書に対する12の措置</b><em>2028年第4四半期まで実施</em></div>
</div>
<h2>効力停止の9つの事由</h2>
<div class="ea-case">
<div><b>認定範囲外</b></div>
<div><b>手続き・スキームの違反</b></div>
<div><b>試験方法の違反</b></div>
<div><b>サンプリングの違反</b></div>
<div><b>試験未実施または虚偽の試験報告書</b></div>
<div><b>製品の不適合</b></div>
<div><b>要求時の書類不提出</b></div>
<div><b>発行国が試験報告書の未発行を確認</b></div>
<div><b>試験サンプルの輸入書類なし</b></div>
</div>
<h2>他国が発行した認証書も停止の対象</h2>
<p>違反を発見した加盟国は、他の加盟国が発行した認証書であっても自国の領域内で直ちに効力を停止できます。効力の終了は、ユーラシア経済委員会（EEC）を通じて発行国が決定します。</p>
<ol class="ea-relay">
<li class="a"><b>A国が違反を発見し、A国内で効力を停止</b></li>
<li><span>5営業日以内</span><b>証拠を添えてEECに通知</b></li>
<li><span>5営業日以内</span><b>EECがB国（発行国）に転送</b></li>
<li class="b"><span>15営業日以内</span><b>B国が審査し措置を実施</b></li>
</ol>
<p>効力停止の決定日から<b>5営業日</b>以内に、違反を是正した証拠を提出する必要があります。是正されれば効力は回復し、されなければ終了します。</p>
<h2>認証機関がEAEU統一登録簿から除外される場合</h2>
<div class="ea-three">
<div><strong>3件以上</strong><b>1回の評価で根拠なく発行された文書</b></div>
<div><strong>3回以上</strong><b>1年以内に根拠のない発行を繰り返す</b></div>
<div><strong>1年</strong><b>根拠のない発行により不適合製品が市場に流通</b></div>
</div>
<h2>主な時期</h2>
<ol class="ea-road">
<li class="hl"><b>2027.01.01</b><p>共通の効力停止手続きを適用。</p></li>
<li><b>2027年第2四半期</b><p>認証機関の登録簿掲載基準を強化。税関が認証データを受領。</p></li>
<li class="hl"><b>2027年第4四半期</b><p>認証書に輸入試験サンプルの税関申告番号を記載。</p></li>
<li><b>2028年第4四半期</b><p>授権代理人および試験報告書の統一登録簿を運用。</p></li>
</ol>
<h2>輸出企業がすべきこと</h2>
<ul class="ea-todo">
<li><b>EAEU統一登録簿で認証書の効力状況を確認</b></li>
<li><b>認証機関が登録簿に掲載され、認定範囲が適切か確認</b></li>
<li><b>試験報告書と原本書類を保管</b></li>
<li><b>試験サンプルの発送・輸入書類を保管</b></li>
</ul>
<p class="ea-note">出典：ユーラシア政府間評議会 2026年12月10日 <a href="https://docs.eaeunion.org/documents/457/11083/" rel="noopener noreferrer" target="_blank">決定第6号</a> および <a href="https://docs.eaeunion.org/documents/458/11086/" rel="noopener noreferrer" target="_blank">指令第19号</a>。</p>
', '/images/news/eaeu-dinh-chi-2027.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'ja' AND slug = 'eaeu-dinh-chi-chung-nhan-2027');
SELECT locale, id, LEFT(title, 50) AS title, (content LIKE '%<i>a</i>%') AS con_abc FROM posts WHERE board_code = 'news' AND slug = 'eaeu-dinh-chi-chung-nhan-2027' ORDER BY id;
