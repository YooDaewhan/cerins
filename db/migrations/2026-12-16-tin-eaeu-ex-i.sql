-- 0160: tin EAEU GOST 31610.11-2025 thiet bi phong no Ex i (vi, en, ko, ru, kk, zh, ja). regulation, market ru, khong CTA.
--   Nguon: Quyet dinh Hoi dong EEC so 160 ngay 08/12/2026. Chay lai nhieu lan khong sao. Hoan tac: 2026-12-16-tin-eaeu-ex-i-hoantac.sql
SET NAMES utf8mb4;
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'vi', 'eaeu-gost-31610-11-2025-ex-i', 'EAEU áp dụng tiêu chuẩn mới cho thiết bị phòng nổ an toàn tia lửa “i”: chuyển đổi trước 01/07/2028', 'Quyết định số 160 ngày 08/12/2026 của Hội đồng EEC đưa GOST 31610.11-2025 (IEC 60079-11:2023) vào danh mục tiêu chuẩn của TR CU 012/2011; GOST 31610.11-2014 chỉ được áp dụng đến 01/07/2028.', '<p class="lead">Ngày 08/12/2026, Hội đồng Ủy ban Kinh tế Á-Âu (EEC) ban hành Quyết định số 160, đưa tiêu chuẩn mới GOST 31610.11-2025 về thiết bị phòng nổ kiểu an toàn tia lửa “i” vào danh mục tiêu chuẩn của quy chuẩn kỹ thuật TR CU 012/2011. Tiêu chuẩn cũ GOST 31610.11-2014 chỉ còn được áp dụng đến 01/07/2028.</p>
<h2>Thay đổi gì</h2>
<div class="ex-swap">
<div class="o"><small>Tiêu chuẩn cũ</small><b>GOST 31610.11-2014</b><p>Vị trí 20 (yêu cầu) và 16 (phương pháp thử)</p><em>Áp dụng đến 01/07/2028</em></div>
<div class="n"><small>Tiêu chuẩn mới</small><b>GOST 31610.11-2025</b><p>(IEC 60079-11:2023) · vị trí 20¹ và 16¹</p><em>Thêm vào cả hai danh mục</em></div>
</div>
<p>Hai danh mục được sửa là danh mục tiêu chuẩn mà việc áp dụng tự nguyện bảo đảm đáp ứng yêu cầu của TR CU 012/2011, và danh mục tiêu chuẩn về quy tắc, phương pháp thử, đo và lấy mẫu. Quyết định cũng đổi tên hai danh mục này để bao gồm cả tiêu chuẩn quốc gia của các nước thành viên và phương pháp thử, đo.</p>
<h2>An toàn tia lửa “i” là gì</h2>
<div class="ex-zone">
<div class="hz"><small>Khu vực nguy hiểm nổ</small><b>Thiết bị an toàn tia lửa</b><p>Cảm biến, bộ chuyển đổi, thiết bị đo, thiết bị cầm tay</p><em>Ex ia · Ex ib · Ex ic</em></div>
<div class="ln"><span>Mạch giới hạn năng lượng</span></div>
<div class="sf"><small>Khu vực an toàn</small><b>Thiết bị liên kết</b><p>Rào chắn, bộ cách ly nối vào mạch an toàn tia lửa</p><em>[Ex ia]</em></div>
</div>
<p>Nguyên lý: giới hạn năng lượng điện và nhiệt trong mạch để tia lửa hoặc bề mặt nóng không đủ gây cháy nổ, kể cả khi có sự cố. Có ba mức bảo vệ: ia (cao nhất, dùng được cho vùng 0), ib và ic.</p>
<h2>Mốc thời gian</h2>
<ol class="ex-time">
<li><b>08/12/2026</b><p>EEC ban hành Quyết định số 160</p></li>
<li><b>11/12/2026</b><p>Công bố chính thức trên cổng pháp lý EAEU</p></li>
<li class="hl"><b>09/06/2027</b><p>Quyết định có hiệu lực (180 ngày sau công bố)</p></li>
<li class="end"><b>01/07/2028</b><p>Hết hạn áp dụng GOST 31610.11-2014</p></li>
</ol>
<h2>Doanh nghiệp có bị ảnh hưởng không</h2>
<ol class="ex-ask">
<li><b>Sản phẩm dùng kiểu bảo vệ “i” (Ex ia, ib, ic hoặc [Ex ia])?</b><span>Không: thay đổi này không ảnh hưởng</span></li>
<li><b>Bán vào EAEU theo TR CU 012/2011?</b><span>Không: chỉ cần theo dõi</span></li>
<li><b>Chứng nhận đang dựa trên GOST 31610.11-2014?</b><span>Không: kiểm tra lại cho chắc</span></li>
<li class="go"><b>Có cả ba: lập kế hoạch chuyển đổi trước 01/07/2028</b></li>
</ol>
<h2>Kế hoạch chuyển đổi gợi ý</h2>
<ol class="ex-plan">
<li><small>Bước 1</small><b>Đánh giá khác biệt</b>Cùng phòng thử nghiệm đối chiếu thiết kế với IEC 60079-11:2023.</li>
<li><small>Bước 2</small><b>Thử nghiệm bổ sung</b>Thử các hạng mục bị ảnh hưởng theo GOST 31610.11-2025.</li>
<li><small>Bước 3</small><b>Cập nhật hồ sơ</b>Tài liệu kỹ thuật, ghi nhãn, hướng dẫn sử dụng.</li>
<li><small>Bước 4</small><b>Lên lịch chứng nhận</b>Tránh dồn sát hạn 01/07/2028.</li>
</ol>
<p>Quyết định chỉ quy định thời hạn áp dụng tiêu chuẩn cũ. Chứng nhận đã cấp theo bản 2014 được xử lý thế nào sau 01/07/2028, doanh nghiệp nên xác nhận với tổ chức chứng nhận của mình.</p>
<p class="ex-note">Nguồn: <a href="https://docs.eaeunion.org/documents/463/11090/" rel="noopener noreferrer" target="_blank">Quyết định số 160 ngày 08/12/2026</a> của Hội đồng Ủy ban Kinh tế Á-Âu, sửa đổi Quyết định số 158 ngày 01/12/2020 về danh mục tiêu chuẩn của TR CU 012/2011.</p>
', '/images/news/eaeu-ex-i-2026.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'vi' AND slug = 'eaeu-gost-31610-11-2025-ex-i');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'en', 'eaeu-gost-31610-11-2025-ex-i', 'EAEU adopts new standard for intrinsically safe “i” explosion-protected equipment: transition by 1 July 2028', 'EEC Board Decision No. 160 of 8 December 2026 adds GOST 31610.11-2025 (IEC 60079-11:2023) to the lists of standards for TR CU 012/2011; GOST 31610.11-2014 may be applied only until 1 July 2028.', '<p class="lead">On 8 December 2026, the Board of the Eurasian Economic Commission (EEC) adopted Decision No. 160, adding the new standard GOST 31610.11-2025 on explosion-protected equipment with intrinsic safety “i” to the lists of standards for technical regulation TR CU 012/2011. The old standard GOST 31610.11-2014 may be applied only until 1 July 2028.</p>
<h2>What changes</h2>
<div class="ex-swap">
<div class="o"><small>Old standard</small><b>GOST 31610.11-2014</b><p>Item 20 (requirements) and 16 (test methods)</p><em>Applies until 01.07.2028</em></div>
<div class="n"><small>New standard</small><b>GOST 31610.11-2025</b><p>(IEC 60079-11:2023) · items 20¹ and 16¹</p><em>Added to both lists</em></div>
</div>
<p>The two lists amended are the list of standards whose voluntary application ensures compliance with TR CU 012/2011, and the list of standards containing rules and methods of testing, measurement and sampling. The decision also renames both lists to cover national standards of the member states and test and measurement methods.</p>
<h2>What is intrinsic safety “i”</h2>
<div class="ex-zone">
<div class="hz"><small>Hazardous area</small><b>Intrinsically safe equipment</b><p>Sensors, transmitters, measuring instruments, portable devices</p><em>Ex ia · Ex ib · Ex ic</em></div>
<div class="ln"><span>Energy-limited circuit</span></div>
<div class="sf"><small>Safe area</small><b>Associated apparatus</b><p>Barriers and isolators connected to the intrinsically safe circuit</p><em>[Ex ia]</em></div>
</div>
<p>Principle: electrical and thermal energy in the circuit is limited so that sparks or hot surfaces cannot ignite an explosive atmosphere, even under fault conditions. There are three levels of protection: ia (highest, suitable for zone 0), ib and ic.</p>
<h2>Timeline</h2>
<ol class="ex-time">
<li><b>08.12.2026</b><p>EEC adopts Decision No. 160</p></li>
<li><b>11.12.2026</b><p>Official publication on the EAEU legal portal</p></li>
<li class="hl"><b>09.06.2027</b><p>Decision enters into force (180 days after publication)</p></li>
<li class="end"><b>01.07.2028</b><p>GOST 31610.11-2014 may no longer be applied</p></li>
</ol>
<h2>Is your company affected</h2>
<ol class="ex-ask">
<li><b>Does your product use protection type “i” (Ex ia, ib, ic or [Ex ia])?</b><span>No: not affected</span></li>
<li><b>Do you sell into the EAEU under TR CU 012/2011?</b><span>No: just keep watching</span></li>
<li><b>Is your certificate based on GOST 31610.11-2014?</b><span>No: double-check</span></li>
<li class="go"><b>Yes to all three: plan the transition before 1 July 2028</b></li>
</ol>
<h2>Suggested transition plan</h2>
<ol class="ex-plan">
<li><small>Step 1</small><b>Gap assessment</b>Compare the design with IEC 60079-11:2023 together with the test laboratory.</li>
<li><small>Step 2</small><b>Additional testing</b>Test the affected items to GOST 31610.11-2025.</li>
<li><small>Step 3</small><b>Update documentation</b>Technical documentation, marking, instructions for use.</li>
<li><small>Step 4</small><b>Schedule certification</b>Avoid the rush close to 1 July 2028.</li>
</ol>
<p>The decision only sets the deadline for applying the old standard. How certificates issued under the 2014 edition will be treated after 1 July 2028 should be confirmed with your certification body.</p>
<p class="ex-note">Source: <a href="https://docs.eaeunion.org/documents/463/11090/" rel="noopener noreferrer" target="_blank">Decision No. 160 of 8 December 2026</a> of the Board of the Eurasian Economic Commission, amending Decision No. 158 of 1 December 2020 on the lists of standards for TR CU 012/2011.</p>
', '/images/news/eaeu-ex-i-2026.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'en' AND slug = 'eaeu-gost-31610-11-2025-ex-i');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'ko', 'eaeu-gost-31610-11-2025-ex-i', 'EAEU, 본질안전형 “i” 방폭기기 신규 표준 도입: 2028년 7월 1일까지 전환', '2026년 12월 8일 EEC 위원회 결정 제160호로 GOST 31610.11-2025(IEC 60079-11:2023)가 TR CU 012/2011 표준 목록에 추가되었으며, GOST 31610.11-2014는 2028년 7월 1일까지만 적용됩니다.', '<p class="lead">2026년 12월 8일 유라시아경제위원회(EEC) 위원회는 결정 제160호를 채택하여, 본질안전형 “i” 방폭기기에 관한 새 표준 GOST 31610.11-2025를 기술규정 TR CU 012/2011의 표준 목록에 추가했습니다. 기존 표준 GOST 31610.11-2014는 2028년 7월 1일까지만 적용할 수 있습니다.</p>
<h2>무엇이 바뀌나</h2>
<div class="ex-swap">
<div class="o"><small>기존 표준</small><b>GOST 31610.11-2014</b><p>20번(요구사항), 16번(시험방법)</p><em>2028.07.01까지 적용</em></div>
<div class="n"><small>새 표준</small><b>GOST 31610.11-2025</b><p>(IEC 60079-11:2023) · 20¹번, 16¹번</p><em>두 목록 모두에 추가</em></div>
</div>
<p>개정된 두 목록은 자발적으로 적용하면 TR CU 012/2011 요구사항 충족이 보장되는 표준 목록과, 시험·측정·시료채취 규칙과 방법을 담은 표준 목록입니다. 결정은 두 목록의 명칭도 바꿔 회원국 국가표준과 시험·측정 방법까지 포함하도록 했습니다.</p>
<h2>본질안전 “i”란</h2>
<div class="ex-zone">
<div class="hz"><small>폭발위험장소</small><b>본질안전 기기</b><p>센서, 변환기, 계측기, 휴대용 기기</p><em>Ex ia · Ex ib · Ex ic</em></div>
<div class="ln"><span>에너지 제한 회로</span></div>
<div class="sf"><small>비위험장소</small><b>관련 기기</b><p>본질안전 회로에 연결되는 배리어, 절연기</p><em>[Ex ia]</em></div>
</div>
<p>원리: 회로의 전기·열 에너지를 제한하여 고장 시에도 불꽃이나 고온 표면이 폭발성 분위기를 점화하지 못하게 합니다. 보호 수준은 ia(최고, 0종 장소 사용 가능), ib, ic 세 가지입니다.</p>
<h2>일정</h2>
<ol class="ex-time">
<li><b>2026.12.08</b><p>EEC 결정 제160호 채택</p></li>
<li><b>2026.12.11</b><p>EAEU 법률 포털에 공식 게재</p></li>
<li class="hl"><b>2027.06.09</b><p>결정 발효(게재 후 180일)</p></li>
<li class="end"><b>2028.07.01</b><p>GOST 31610.11-2014 적용 종료</p></li>
</ol>
<h2>우리 회사도 해당되나</h2>
<ol class="ex-ask">
<li><b>제품이 방폭 구조 “i”(Ex ia, ib, ic 또는 [Ex ia])를 사용하나요?</b><span>아니요: 영향 없음</span></li>
<li><b>TR CU 012/2011에 따라 EAEU에 판매하나요?</b><span>아니요: 동향만 확인</span></li>
<li><b>인증서가 GOST 31610.11-2014에 근거하나요?</b><span>아니요: 다시 확인</span></li>
<li class="go"><b>모두 예: 2028년 7월 1일 전에 전환 계획 수립</b></li>
</ol>
<h2>전환 계획 제안</h2>
<ol class="ex-plan">
<li><small>단계 1</small><b>차이 분석</b>시험기관과 함께 설계를 IEC 60079-11:2023과 비교합니다.</li>
<li><small>단계 2</small><b>추가 시험</b>영향받는 항목을 GOST 31610.11-2025에 따라 시험합니다.</li>
<li><small>단계 3</small><b>문서 갱신</b>기술문서, 표시, 사용설명서.</li>
<li><small>단계 4</small><b>인증 일정 수립</b>2028년 7월 1일 직전 몰림을 피합니다.</li>
</ol>
<p>결정은 기존 표준의 적용 기한만 정하고 있습니다. 2014년판으로 발급된 인증서가 2028년 7월 1일 이후 어떻게 처리되는지는 인증기관에 확인하시기 바랍니다.</p>
<p class="ex-note">출처: <a href="https://docs.eaeunion.org/documents/463/11090/" rel="noopener noreferrer" target="_blank">유라시아경제위원회 위원회 2026년 12월 8일 결정 제160호</a> – TR CU 012/2011 표준 목록에 관한 2020년 12월 1일 결정 제158호 개정.</p>
', '/images/news/eaeu-ex-i-2026.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'ko' AND slug = 'eaeu-gost-31610-11-2025-ex-i');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'ru', 'eaeu-gost-31610-11-2025-ex-i', 'ЕАЭС вводит новый стандарт для взрывозащищенного оборудования с видом защиты «искробезопасная электрическая цепь «i»: переход до 01.07.2028', 'Решением Коллегии ЕЭК от 8 декабря 2026 г. № 160 ГОСТ 31610.11-2025 (IEC 60079-11:2023) включен в перечни стандартов к ТР ТС 012/2011; ГОСТ 31610.11-2014 применяется до 01.07.2028.', '<p class="lead">8 декабря 2026 года Коллегия Евразийской экономической комиссии (ЕЭК) приняла Решение № 160, которым новый стандарт ГОСТ 31610.11-2025 на оборудование с видом взрывозащиты «искробезопасная электрическая цепь «i» включен в перечни стандартов к техническому регламенту ТР ТС 012/2011. Прежний ГОСТ 31610.11-2014 применяется до 01.07.2028.</p>
<h2>Что меняется</h2>
<div class="ex-swap">
<div class="o"><small>Прежний стандарт</small><b>GOST 31610.11-2014</b><p>Позиция 20 (требования) и 16 (методы испытаний)</p><em>Применяется до 01.07.2028</em></div>
<div class="n"><small>Новый стандарт</small><b>GOST 31610.11-2025</b><p>(IEC 60079-11:2023) · позиции 20¹ и 16¹</p><em>Включен в оба перечня</em></div>
</div>
<p>Изменены два перечня: перечень стандартов, в результате применения которых на добровольной основе обеспечивается соблюдение требований ТР ТС 012/2011, и перечень стандартов, содержащих правила и методы исследований (испытаний) и измерений, в том числе правила отбора образцов. Решение также уточняет наименования перечней: в них включаются стандарты государств – членов ЕАЭС, а также методики исследований (испытаний) и измерений.</p>
<h2>Что такое искробезопасная цепь «i»</h2>
<div class="ex-zone">
<div class="hz"><small>Взрывоопасная зона</small><b>Искробезопасное оборудование</b><p>Датчики, преобразователи, средства измерений, переносные приборы</p><em>Ex ia · Ex ib · Ex ic</em></div>
<div class="ln"><span>Цепь с ограничением энергии</span></div>
<div class="sf"><small>Взрывобезопасная зона</small><b>Связанное оборудование</b><p>Барьеры, изоляторы, подключаемые к искробезопасной цепи</p><em>[Ex ia]</em></div>
</div>
<p>Принцип: электрическая и тепловая энергия в цепи ограничивается так, чтобы искра или нагретая поверхность не могли воспламенить взрывоопасную среду, в том числе при повреждениях. Три уровня защиты: ia (наивысший, допускается для зоны 0), ib и ic.</p>
<h2>Сроки</h2>
<ol class="ex-time">
<li><b>08.12.2026</b><p>ЕЭК принимает Решение № 160</p></li>
<li><b>11.12.2026</b><p>Официальное опубликование на правовом портале ЕАЭС</p></li>
<li class="hl"><b>09.06.2027</b><p>Решение вступает в силу (через 180 дней после опубликования)</p></li>
<li class="end"><b>01.07.2028</b><p>Окончание применения ГОСТ 31610.11-2014</p></li>
</ol>
<h2>Касается ли это вашей компании</h2>
<ol class="ex-ask">
<li><b>Продукция имеет вид взрывозащиты «i» (Ex ia, ib, ic или [Ex ia])?</b><span>Нет: изменение не затрагивает</span></li>
<li><b>Поставляется в ЕАЭС по ТР ТС 012/2011?</b><span>Нет: достаточно следить</span></li>
<li><b>Сертификат основан на ГОСТ 31610.11-2014?</b><span>Нет: проверьте еще раз</span></li>
<li class="go"><b>Да на все три вопроса: спланируйте переход до 01.07.2028</b></li>
</ol>
<h2>Примерный план перехода</h2>
<ol class="ex-plan">
<li><small>Шаг 1</small><b>Анализ различий</b>Совместно с лабораторией сравнить конструкцию с IEC 60079-11:2023.</li>
<li><small>Шаг 2</small><b>Дополнительные испытания</b>Испытать затронутые пункты по ГОСТ 31610.11-2025.</li>
<li><small>Шаг 3</small><b>Обновление документации</b>Техническая документация, маркировка, руководство по эксплуатации.</li>
<li><small>Шаг 4</small><b>График сертификации</b>Не откладывать до последних месяцев перед 01.07.2028.</li>
</ol>
<p>Решение устанавливает только срок применения прежнего стандарта. Как будут рассматриваться сертификаты, выданные по редакции 2014 года, после 01.07.2028, следует уточнить в органе по сертификации.</p>
<p class="ex-note">Источник: <a href="https://docs.eaeunion.org/documents/463/11090/" rel="noopener noreferrer" target="_blank">Решение Коллегии ЕЭК от 8 декабря 2026 г. № 160</a> «О внесении изменений в Решение Коллегии Евразийской экономической комиссии от 1 декабря 2020 г. № 158» (перечни стандартов к ТР ТС 012/2011).</p>
', '/images/news/eaeu-ex-i-2026.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'ru' AND slug = 'eaeu-gost-31610-11-2025-ex-i');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'kk', 'eaeu-gost-31610-11-2025-ex-i', 'ЕАЭО «i» ұшқынға қауіпсіз электр тізбегі түріндегі жарылыстан қорғалған жабдыққа жаңа стандарт енгізеді: 01.07.2028 дейін көшу', 'ЕЭК Алқасының 2026 жылғы 8 желтоқсандағы № 160 шешімімен ГОСТ 31610.11-2025 (IEC 60079-11:2023) КО ТР 012/2011 стандарттар тізбелеріне енгізілді; ГОСТ 31610.11-2014 01.07.2028 дейін қолданылады.', '<p class="lead">2026 жылғы 8 желтоқсанда Еуразиялық экономикалық комиссия (ЕЭК) Алқасы № 160 шешім қабылдап, «i» ұшқынға қауіпсіз электр тізбегі түріндегі жарылыстан қорғалған жабдыққа арналған жаңа ГОСТ 31610.11-2025 стандартын КО ТР 012/2011 техникалық регламентінің стандарттар тізбелеріне енгізді. Бұрынғы ГОСТ 31610.11-2014 01.07.2028 дейін ғана қолданылады.</p>
<h2>Не өзгереді</h2>
<div class="ex-swap">
<div class="o"><small>Бұрынғы стандарт</small><b>GOST 31610.11-2014</b><p>20-позиция (талаптар) және 16-позиция (сынақ әдістері)</p><em>01.07.2028 дейін қолданылады</em></div>
<div class="n"><small>Жаңа стандарт</small><b>GOST 31610.11-2025</b><p>(IEC 60079-11:2023) · 20¹ және 16¹ позициялар</p><em>Екі тізбеге де енгізілді</em></div>
</div>
<p>Екі тізбе өзгертілді: ерікті түрде қолданылуы КО ТР 012/2011 талаптарының сақталуын қамтамасыз ететін стандарттар тізбесі және зерттеу (сынақ), өлшеу әдістері мен ережелерін, оның ішінде үлгі іріктеу ережелерін қамтитын стандарттар тізбесі. Шешім тізбелердің атауларын да нақтылайды: оларға ЕАЭО-ға мүше мемлекеттердің стандарттары, сондай-ақ зерттеу (сынақ) және өлшеу әдістемелері енгізіледі.</p>
<h2>«i» ұшқынға қауіпсіз тізбек дегеніміз не</h2>
<div class="ex-zone">
<div class="hz"><small>Жарылыс қаупі бар аймақ</small><b>Ұшқынға қауіпсіз жабдық</b><p>Датчиктер, түрлендіргіштер, өлшеу құралдары, тасымалы аспаптар</p><em>Ex ia · Ex ib · Ex ic</em></div>
<div class="ln"><span>Энергиясы шектелген тізбек</span></div>
<div class="sf"><small>Қауіпсіз аймақ</small><b>Байланысты жабдық</b><p>Ұшқынға қауіпсіз тізбекке қосылатын бөгеттер, оқшаулағыштар</p><em>[Ex ia]</em></div>
</div>
<p>Қағидаты: тізбектегі электр және жылу энергиясы ақаулық кезінде де ұшқын немесе қызған бет жарылыс қаупі бар ортаны тұтандыра алмайтындай шектеледі. Қорғаудың үш деңгейі бар: ia (ең жоғары, 0 аймаққа рұқсат етіледі), ib және ic.</p>
<h2>Мерзімдер</h2>
<ol class="ex-time">
<li><b>08.12.2026</b><p>ЕЭК № 160 шешім қабылдайды</p></li>
<li><b>11.12.2026</b><p>ЕАЭО құқықтық порталында ресми жариялау</p></li>
<li class="hl"><b>09.06.2027</b><p>Шешім күшіне енеді (жарияланғаннан кейін 180 күн)</p></li>
<li class="end"><b>01.07.2028</b><p>ГОСТ 31610.11-2014 қолданылуы аяқталады</p></li>
</ol>
<h2>Бұл сіздің компанияңызға қатысты ма</h2>
<ol class="ex-ask">
<li><b>Өнімде «i» жарылыстан қорғау түрі (Ex ia, ib, ic немесе [Ex ia]) бар ма?</b><span>Жоқ: өзгеріс әсер етпейді</span></li>
<li><b>ЕАЭО-ға КО ТР 012/2011 бойынша жеткізіле ме?</b><span>Жоқ: бақылап отыру жеткілікті</span></li>
<li><b>Сертификат ГОСТ 31610.11-2014 негізінде ме?</b><span>Жоқ: қайта тексеріңіз</span></li>
<li class="go"><b>Үшеуіне де «иә»: 01.07.2028 дейін көшуді жоспарлаңыз</b></li>
</ol>
<h2>Көшудің үлгі жоспары</h2>
<ol class="ex-plan">
<li><small>Қадам 1</small><b>Айырмашылықтарды талдау</b>Зертханамен бірге құрылымды IEC 60079-11:2023 стандартымен салыстыру.</li>
<li><small>Қадам 2</small><b>Қосымша сынақтар</b>Әсер етілген тармақтарды ГОСТ 31610.11-2025 бойынша сынау.</li>
<li><small>Қадам 3</small><b>Құжаттаманы жаңарту</b>Техникалық құжаттама, таңбалау, пайдалану жөніндегі нұсқаулық.</li>
<li><small>Қадам 4</small><b>Сертификаттау кестесі</b>01.07.2028 алдындағы соңғы айларға қалдырмау.</li>
</ol>
<p>Шешім тек бұрынғы стандартты қолдану мерзімін белгілейді. 2014 жылғы редакция бойынша берілген сертификаттар 01.07.2028 кейін қалай қаралатынын сертификаттау органынан нақтылау қажет.</p>
<p class="ex-note">Дереккөз: <a href="https://docs.eaeunion.org/documents/463/11090/" rel="noopener noreferrer" target="_blank">ЕЭК Алқасының 2026 жылғы 8 желтоқсандағы № 160 шешімі</a> – КО ТР 012/2011 стандарттар тізбелері туралы 2020 жылғы 1 желтоқсандағы № 158 шешімге өзгерістер енгізу туралы.</p>
', '/images/news/eaeu-ex-i-2026.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'kk' AND slug = 'eaeu-gost-31610-11-2025-ex-i');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'zh', 'eaeu-gost-31610-11-2025-ex-i', '欧亚经济联盟对本质安全型“i”防爆设备采用新标准：2028年7月1日前完成过渡', '欧亚经济委员会（EEC）委员会2026年12月8日第160号决定将GOST 31610.11-2025（IEC 60079-11:2023）列入TR CU 012/2011标准清单；GOST 31610.11-2014仅可使用至2028年7月1日。', '<p class="lead">2026年12月8日，欧亚经济委员会（EEC）委员会通过第160号决定，将本质安全型“i”防爆设备新标准GOST 31610.11-2025列入技术法规TR CU 012/2011的标准清单。原标准GOST 31610.11-2014仅可使用至2028年7月1日。</p>
<h2>有哪些变化</h2>
<div class="ex-swap">
<div class="o"><small>原标准</small><b>GOST 31610.11-2014</b><p>第20项（要求）和第16项（试验方法）</p><em>使用至2028年7月1日</em></div>
<div class="n"><small>新标准</small><b>GOST 31610.11-2025</b><p>(IEC 60079-11:2023) · 第20¹项和第16¹项</p><em>同时列入两份清单</em></div>
</div>
<p>修改的两份清单分别是：自愿采用即可确保符合TR CU 012/2011要求的标准清单，以及包含试验、测量和抽样规则与方法的标准清单。该决定还修改了两份清单的名称，使其涵盖成员国国家标准以及试验和测量方法。</p>
<h2>什么是本质安全型“i”</h2>
<div class="ex-zone">
<div class="hz"><small>爆炸危险区域</small><b>本质安全设备</b><p>传感器、变送器、测量仪器、便携式设备</p><em>Ex ia · Ex ib · Ex ic</em></div>
<div class="ln"><span>能量受限电路</span></div>
<div class="sf"><small>安全区域</small><b>关联设备</b><p>连接本质安全电路的安全栅、隔离器</p><em>[Ex ia]</em></div>
</div>
<p>原理：限制电路中的电能和热能，使火花或高温表面即使在故障状态下也不能点燃爆炸性环境。保护等级分为三级：ia（最高，可用于0区）、ib和ic。</p>
<h2>时间节点</h2>
<ol class="ex-time">
<li><b>2026.12.08</b><p>EEC通过第160号决定</p></li>
<li><b>2026.12.11</b><p>在欧亚经济联盟法律门户正式公布</p></li>
<li class="hl"><b>2027.06.09</b><p>决定生效（公布后180天）</p></li>
<li class="end"><b>2028.07.01</b><p>GOST 31610.11-2014停止使用</p></li>
</ol>
<h2>贵公司是否受影响</h2>
<ol class="ex-ask">
<li><b>产品是否采用“i”防爆型式（Ex ia、ib、ic或[Ex ia]）？</b><span>否：不受影响</span></li>
<li><b>是否按TR CU 012/2011向欧亚经济联盟销售？</b><span>否：持续关注即可</span></li>
<li><b>证书是否基于GOST 31610.11-2014？</b><span>否：再次确认</span></li>
<li class="go"><b>三项均为“是”：在2028年7月1日前制定过渡计划</b></li>
</ol>
<h2>建议的过渡计划</h2>
<ol class="ex-plan">
<li><small>步骤 1</small><b>差异评估</b>与试验室一起对照IEC 60079-11:2023检查设计。</li>
<li><small>步骤 2</small><b>补充试验</b>按GOST 31610.11-2025试验受影响的项目。</li>
<li><small>步骤 3</small><b>更新文件</b>技术文件、标志、使用说明书。</li>
<li><small>步骤 4</small><b>安排认证</b>避免临近2028年7月1日集中办理。</li>
</ol>
<p>该决定仅规定了原标准的使用期限。按2014版签发的证书在2028年7月1日之后如何处理，企业应向其认证机构确认。</p>
<p class="ex-note">来源：<a href="https://docs.eaeunion.org/documents/463/11090/" rel="noopener noreferrer" target="_blank">欧亚经济委员会委员会2026年12月8日第160号决定</a>，修改2020年12月1日关于TR CU 012/2011标准清单的第158号决定。</p>
', '/images/news/eaeu-ex-i-2026.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'zh' AND slug = 'eaeu-gost-31610-11-2025-ex-i');
INSERT INTO posts (id, board_code, locale, slug, title, summary, content, thumbnail, author, is_published, is_popup, popup_type, published_at, category, market, cta) SELECT m.mx+1, 'news', 'ja', 'eaeu-gost-31610-11-2025-ex-i', 'EAEU、本質安全防爆構造「i」の機器に新規格を導入：2028年7月1日までに移行', 'ユーラシア経済委員会（EEC）理事会の2026年12月8日付決定第160号により、GOST 31610.11-2025（IEC 60079-11:2023）がTR CU 012/2011の規格リストに追加されました。GOST 31610.11-2014は2028年7月1日まで適用できます。', '<p class="lead">2026年12月8日、ユーラシア経済委員会（EEC）理事会は決定第160号を採択し、本質安全防爆構造「i」の機器に関する新規格GOST 31610.11-2025を技術規則TR CU 012/2011の規格リストに追加しました。旧規格GOST 31610.11-2014は2028年7月1日までしか適用できません。</p>
<h2>変更点</h2>
<div class="ex-swap">
<div class="o"><small>旧規格</small><b>GOST 31610.11-2014</b><p>第20項（要求事項）と第16項（試験方法）</p><em>2028年7月1日まで適用</em></div>
<div class="n"><small>新規格</small><b>GOST 31610.11-2025</b><p>(IEC 60079-11:2023) · 第20¹項と第16¹項</p><em>両方のリストに追加</em></div>
</div>
<p>改正された2つのリストは、自主的に適用することでTR CU 012/2011の要求事項への適合が確保される規格のリストと、試験・測定・サンプリングの規則と方法を定めた規格のリストです。決定は両リストの名称も改め、加盟国の国家規格や試験・測定方法も対象に含めました。</p>
<h2>本質安全「i」とは</h2>
<div class="ex-zone">
<div class="hz"><small>危険場所</small><b>本質安全機器</b><p>センサ、変換器、計測器、携帯機器</p><em>Ex ia · Ex ib · Ex ic</em></div>
<div class="ln"><span>エネルギー制限回路</span></div>
<div class="sf"><small>非危険場所</small><b>関連機器</b><p>本質安全回路に接続するバリア、アイソレータ</p><em>[Ex ia]</em></div>
</div>
<p>原理：回路の電気エネルギーと熱エネルギーを制限し、故障時でも火花や高温表面が爆発性雰囲気に着火しないようにします。保護レベルはia（最高、ゾーン0で使用可）、ib、icの3つです。</p>
<h2>スケジュール</h2>
<ol class="ex-time">
<li><b>2026.12.08</b><p>EECが決定第160号を採択</p></li>
<li><b>2026.12.11</b><p>EAEU法令ポータルで正式公表</p></li>
<li class="hl"><b>2027.06.09</b><p>決定発効（公表から180日後）</p></li>
<li class="end"><b>2028.07.01</b><p>GOST 31610.11-2014の適用終了</p></li>
</ol>
<h2>自社は影響を受けるか</h2>
<ol class="ex-ask">
<li><b>製品は防爆構造「i」（Ex ia、ib、icまたは[Ex ia]）か？</b><span>いいえ：影響なし</span></li>
<li><b>TR CU 012/2011に基づきEAEUへ販売しているか？</b><span>いいえ：動向の確認のみ</span></li>
<li><b>認証書はGOST 31610.11-2014に基づくか？</b><span>いいえ：念のため再確認</span></li>
<li class="go"><b>すべて「はい」：2028年7月1日までに移行計画を立てる</b></li>
</ol>
<h2>移行計画の例</h2>
<ol class="ex-plan">
<li><small>ステップ 1</small><b>差異の評価</b>試験所とともに設計をIEC 60079-11:2023と照合します。</li>
<li><small>ステップ 2</small><b>追加試験</b>影響を受ける項目をGOST 31610.11-2025に基づき試験します。</li>
<li><small>ステップ 3</small><b>文書の更新</b>技術文書、表示、取扱説明書。</li>
<li><small>ステップ 4</small><b>認証の日程調整</b>2028年7月1日直前の集中を避けます。</li>
</ol>
<p>決定が定めているのは旧規格の適用期限のみです。2014年版に基づく認証書が2028年7月1日以降どう扱われるかは、認証機関に確認してください。</p>
<p class="ex-note">出典：<a href="https://docs.eaeunion.org/documents/463/11090/" rel="noopener noreferrer" target="_blank">ユーラシア経済委員会理事会 2026年12月8日付 決定第160号</a>（TR CU 012/2011の規格リストに関する2020年12月1日付決定第158号の改正）</p>
', '/images/news/eaeu-ex-i-2026.jpg', NULL, 1, 0, 1, '2026-12-16', 'regulation', 'ru', '' FROM (SELECT COALESCE(MAX(id),0) AS mx FROM posts) m WHERE NOT EXISTS (SELECT 1 FROM posts WHERE board_code = 'news' AND locale = 'ja' AND slug = 'eaeu-gost-31610-11-2025-ex-i');
SELECT locale, id, LEFT(title, 50) AS title FROM posts WHERE board_code = 'news' AND slug = 'eaeu-gost-31610-11-2025-ex-i' ORDER BY id;
