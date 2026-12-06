-- 0078: Chung Nhan > Nga, Kazakhstan, Trung Quoc, An Do - bo cuc landing cho 6 ngon ngu (en ko zh ru kk ja), dich tu ban tieng Viet (0076, 0077).
--   Nguon HTML: db/content/<trang>-<ngon ngu>.html
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0078_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug IN ('russia','kazakhstan','china','indiacerti') AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale <> 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Why CERINS</div><h2>Certification in Russia.<b>CERINS'' own certification body.</b></h2></div>
<ul><li>Accredited certification body in Moscow: CERINS'' Certification and Inspection LLC is authorised to issue TR CU certificates within its accredited scope.</li><li>Testing coordinated at accredited laboratories, with many medical device registrations completed with Roszdravnadzor.</li><li>One point of contact for both EAEU regulations and Russian national requirements: TR CU/EAC, GOST R, industrial safety, fire safety, metrology, sanitary-epidemiological and medical devices.</li><li>Certification experience in Russia since 1994.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS Services</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>Certification and registration of declarations of conformity under EAEU technical regulations for circulation in Russia and all EAEU member states.</p><a class="cl-more" href="/en/certification/russia/russia-trcu" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>Certification of equipment for use in explosive atmospheres under TR CU 012/2011.</p><a class="cl-more" href="/en/certification/russia/russia-trcu-ex" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST R</b><p>Certification under the Russian national standards system, including voluntary certification for products outside the scope of TR CU.</p><a class="cl-more" href="/en/certification/russia/russia-gost-r" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Industrial Safety Expertise</b><p>Assessment and safety expertise for equipment, machinery and facilities subject to industrial safety regulation.</p><a class="cl-more" href="/en/certification/russia/russia-ise" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>Fire Safety Certification</b><p>Assessment and certification of conformity with fire safety requirements for products and equipment.</p><a class="cl-more" href="/en/certification/russia/russia-fire-safety" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>Measuring Instrument Type Approval</b><p>Support for type approval and registration of measuring instruments under Russian metrology regulations.</p><a class="cl-more" href="/en/certification/russia/russia-metrology" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>Sanitary-Epidemiological Registration</b><p>State registration (SGR) for products subject to sanitary-epidemiological control.</p><a class="cl-more" href="/en/certification/russia/russia-hygiene" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-med"></span><b>Medical Device Registration</b><p>Support for medical device registration with Roszdravnadzor.</p><a class="cl-more" href="/en/certification/russia/russia-medical" target="_self">View Details ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Certification <b>Process</b></h2>
<ol class="cl-hex">
<li><span class="cl-ico cl-ico-list"></span><b>Requirements Review</b><div class="bx"><span class="n">01</span>Identify the applicable regulations, standards and procedures</div></li>
<li><span class="cl-ico cl-ico-folder"></span><b>Documentation</b><div class="bx"><span class="n">02</span>Complete the technical file and application documents</div></li>
<li><span class="cl-ico cl-ico-test"></span><b>Testing And Assessment</b><div class="bx"><span class="n">03</span>Testing coordinated at accredited laboratories</div></li>
<li><span class="cl-ico cl-ico-eac"></span><b>Certification</b><div class="bx"><span class="n">04</span>Certificate issued within the accredited scope</div></li>
<li><span class="cl-ico cl-ico-shield"></span><b>After-Certification Support</b><div class="bx"><span class="n">05</span>Using the certificate and placing products on the market</div></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Regulations</div>
<p class="cl-lead">Russia is a member of the Eurasian Economic Union (EAEU). Products covered by EAEU technical regulations must hold an EAC certificate or registered declaration of conformity before being placed on the market, and may then circulate in all member states.</p>
<h3>TR CU Or GOST R?</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>The unified EAEU certification system</em><ul><li>Applies to products on the Customs Union''s Unified List of products subject to conformity assessment.</li><li>One certificate valid across the member states: Russia, Kazakhstan, Belarus, Kyrgyzstan, Armenia.</li><li>The certificate bears the EAC mark; TR CU, CUTR and EAC refer to the same certificate.</li><li>Two types, CoC and DoC, depending on the product line, intended use, environment, technical parameters and risk.</li></ul></div><div><b>GOST R</b><em>The Russian national certification system</em><ul><li>Applies to products not (or not yet harmonised) on the Unified List of products subject to conformity assessment.</li><li>GOST R CoC – mandatory certification, issued by an accredited certification body.</li><li>GOST R DoC – declaration of conformity based on documents provided by the customer, signed by the customer and verified by the certification body.</li><li>Voluntary GOST R – under GOSSTANDART Resolution No. 64, improving competitiveness when entering the Russian market.</li></ul></div></div>
<p>In addition, depending on the product type and regulated sector, companies may also need to meet Russian national requirements such as industrial safety, fire safety, metrology or medical device registration. CERINS identifies these requirements from the start, avoiding missing documents and shortening time to market.</p>
<h3>Further Reference</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Key legal documents</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-folder"></span>Validity period</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-list"></span>Important notes</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-users"></span>EAEU member states</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Area</th><th>Document</th></tr></thead><tbody>
<tr><td>TR CU Ex</td><td>TR CU 012/2011 on the safety of equipment for use in explosive atmospheres; Customs Union Commission Decision No. 825 of 18/10/2011<br>Regulator: Eurasian Economic Commission</td></tr>
<tr><td>Fire safety</td><td>Federal Law No. 123 of 22/06/2008 «Technical Regulation on Fire Safety Requirements» (in force from 01/05/2009); Federal Law No. 241 of 17/03/2009</td></tr>
<tr><td>Industrial safety</td><td>Federal Law No. 116-ФЗ of 21/07/1997; Rostekhnadzor Order No. 538 of 14/11/2013<br>Regulator: Rostekhnadzor</td></tr>
<tr><td>Metrology</td><td>Federal Law No. 102-FZ of 13/07/2015 «On Ensuring the Uniformity of Measurements»<br>Regulator: Rosstandart</td></tr>
<tr><td>Sanitary-epidemiological</td><td>Customs Union Commission Decision No. 299 of 28/05/2010</td></tr>
<tr><td>Medical devices</td><td>Federal Law No. 323-ФЗ of 21/09/2011<br>Regulator: Roszdravnadzor</td></tr>
</tbody></table>
</div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Certification</th><th>Validity</th></tr></thead><tbody>
<tr><td>TR CU / EAC</td><td>Issued for a single batch or for serial production</td></tr>
<tr><td>GOST R</td><td>Batch: one-time only; serial production: 1 to 5 years</td></tr>
<tr><td>Fire safety</td><td>For a batch or serial production, from 1 year up to a maximum of 3 years</td></tr>
<tr><td>Measuring instrument type approval</td><td>Up to 5 years</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>Since 2015, products on the Unified List of products subject to conformity assessment can no longer use old GOST certificates and must have a TR CU certificate.</li><li>Fire safety certification must be completed before GOST R or TR CU conformity assessment is carried out.</li><li>Since 2014, the permit for use issued by Rostekhnadzor has been replaced by an Industrial Safety Expertise (ISE) report prepared by registered experts.</li><li>Sanitary-epidemiological certification is now the State Registration Certificate (SGR), used uniformly across the member states since 2012.</li><li>Measuring instrument type approval usually takes about 2–3 months from submission of the complete technical file and test samples (if required).</li></ul>
</div>
<div class="post-content">
<ul class="cl-chips"><li>Russia</li><li>Kazakhstan</li><li>Belarus</li><li>Kyrgyzstan</li><li>Armenia</li></ul><p>TR CU certificates are issued under the Union''s unified certification procedure and are valid in all member states, so companies do not need separate certificates under each country''s standards.</p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'russia' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS의 강점</div><h2>러시아 인증.<b>CERINS 자체 인증기관.</b></h2></div>
<ul><li>모스크바 소재 인정 인증기관: CERINS의 Certification and Inspection LLC는 인정 범위 내에서 TR CU 인증서를 발급할 권한을 보유하고 있습니다.</li><li>인정 시험소에서의 시험을 조율하며, 로스즈드라브나드조르(Roszdravnadzor) 의료기기 등록을 다수 완료했습니다.</li><li>EAEU 기술규정과 러시아 국가 요구사항을 하나의 창구에서: TR CU/EAC, GOST R, 산업안전, 소방안전, 계량, 위생역학, 의료기기.</li><li>1994년부터 이어온 러시아 인증 경험.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS 서비스</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>EAEU 기술규정에 따른 인증 및 적합성 선언 등록으로 러시아와 EAEU 회원국 내 유통 지원.</p><a class="cl-more" href="/certification/russia/russia-trcu" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>TR CU 012/2011에 따른 폭발 위험 환경용 설비 인증.</p><a class="cl-more" href="/certification/russia/russia-trcu-ex" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST R</b><p>TR CU 적용 범위 밖의 제품에 대한 자율 인증을 포함한 러시아 국가 표준 체계 인증.</p><a class="cl-more" href="/certification/russia/russia-gost-r" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>산업안전 심사</b><p>산업안전 관리 대상 설비, 기계, 시설에 대한 안전 평가 및 심사.</p><a class="cl-more" href="/certification/russia/russia-ise" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>소방안전 인증</b><p>제품 및 설비의 소방안전 요건 적합성 평가 및 인증.</p><a class="cl-more" href="/certification/russia/russia-fire-safety" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>계량기 형식승인</b><p>러시아 계량 규정에 따른 계량기 형식승인 및 등록 지원.</p><a class="cl-more" href="/certification/russia/russia-metrology" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>위생역학 등록</b><p>위생역학 관리 대상 제품의 국가 등록(SGR).</p><a class="cl-more" href="/certification/russia/russia-hygiene" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-med"></span><b>의료기기 등록</b><p>로스즈드라브나드조르 의료기기 등록 지원.</p><a class="cl-more" href="/certification/russia/russia-medical" target="_self">자세히 보기 ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>인증 <b>절차</b></h2>
<ol class="cl-hex">
<li><span class="cl-ico cl-ico-list"></span><b>요구사항 검토</b><div class="bx"><span class="n">01</span>적용 기술규정, 표준, 절차 확인</div></li>
<li><span class="cl-ico cl-ico-folder"></span><b>서류 준비</b><div class="bx"><span class="n">02</span>기술문서 및 신청서류 완비</div></li>
<li><span class="cl-ico cl-ico-test"></span><b>시험 및 평가</b><div class="bx"><span class="n">03</span>인정 시험소에서의 시험 조율</div></li>
<li><span class="cl-ico cl-ico-eac"></span><b>인증</b><div class="bx"><span class="n">04</span>인정 범위 내 인증서 발급</div></li>
<li><span class="cl-ico cl-ico-shield"></span><b>인증 후 지원</b><div class="bx"><span class="n">05</span>인증서 사용 및 제품 유통 지원</div></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">규정</div>
<p class="cl-lead">러시아는 유라시아경제연합(EAEU) 회원국입니다. EAEU 기술규정 적용 대상 제품은 유통 전에 EAC 인증서 또는 적합성 선언 등록이 필요하며, 이후 모든 회원국에서 유통할 수 있습니다.</p>
<h3>TR CU인가, GOST R인가?</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>EAEU 통합 인증 체계</em><ul><li>관세동맹 통합 적합성 평가 대상 목록에 포함된 제품에 적용됩니다.</li><li>회원국(러시아, 카자흐스탄, 벨라루스, 키르기스스탄, 아르메니아)에서 공통으로 사용하는 하나의 인증서입니다.</li><li>인증서에는 EAC 마크가 표시되며, TR CU, CUTR, EAC는 같은 인증서를 가리킵니다.</li><li>제품군, 용도, 사용 환경, 기술 사양 및 위험도에 따라 CoC와 DoC 2가지 유형으로 나뉩니다.</li></ul></div><div><b>GOST R</b><em>러시아 국가 인증 체계</em><ul><li>통합 적합성 평가 대상 목록에 아직 포함되지 않은(또는 아직 통합되지 않은) 제품에 적용됩니다.</li><li>GOST R CoC – 인정 인증기관이 발급하는 의무 인증입니다.</li><li>GOST R DoC – 고객이 제공한 서류를 바탕으로 고객이 서명하고 인증기관이 확인하는 적합성 선언입니다.</li><li>GOST R 자율 인증 – GOSSTANDART 결의 제64호에 따른 인증으로, 러시아 시장 진출 시 경쟁력을 높여 줍니다.</li></ul></div></div>
<p>또한 제품 종류와 관리 분야에 따라 산업안전, 소방안전, 계량, 의료기기 등록 등 러시아 국가 요구사항을 추가로 충족해야 할 수 있습니다. CERINS는 처음부터 이러한 요구사항을 정확히 파악하여 서류 누락을 막고 시장 출시 기간을 단축합니다.</p>
<h3>추가 참고 자료</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>주요 법령</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-folder"></span>유효기간</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-list"></span>유의사항</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-users"></span>EAEU 회원국</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>분야</th><th>법령</th></tr></thead><tbody>
<tr><td>TR CU Ex</td><td>폭발 위험 환경용 설비의 안전에 관한 TR CU 012/2011; 관세동맹위원회 2011년 10월 18일 결정 제825호<br>관리기관: 유라시아경제위원회</td></tr>
<tr><td>소방안전</td><td>2008년 6월 22일 연방법 제123호 «소방안전 기술규정»(2009년 5월 1일 시행); 2009년 3월 17일 연방법 제241호</td></tr>
<tr><td>산업안전</td><td>1997년 7월 21일 연방법 제116-ФЗ호; 2013년 11월 14일 Rostekhnadzor 명령 제538호<br>관리기관: Rostekhnadzor</td></tr>
<tr><td>계량</td><td>2015년 7월 13일 연방법 제102-FZ호 «측정의 통일성 보장에 관하여»<br>관리기관: Rosstandart</td></tr>
<tr><td>위생역학</td><td>2010년 5월 28일 관세동맹위원회 결정 제299호</td></tr>
<tr><td>의료기기</td><td>2011년 9월 21일 연방법 제323-ФЗ호<br>관리기관: Roszdravnadzor</td></tr>
</tbody></table>
</div>
<div class="post-content">
<table class="tbl"><thead><tr><th>인증</th><th>유효기간</th></tr></thead><tbody>
<tr><td>TR CU / EAC</td><td>단일 로트 또는 양산 제품 대상으로 발급</td></tr>
<tr><td>GOST R</td><td>로트: 1회 한정, 양산: 1년~5년</td></tr>
<tr><td>소방안전</td><td>로트 또는 양산 제품 기준, 1년부터 최대 3년</td></tr>
<tr><td>계량기 형식승인</td><td>최대 5년</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>2015년부터 통합 적합성 평가 대상 목록에 포함된 제품은 기존 GOST 인증서를 사용할 수 없으며 TR CU 인증서를 받아야 합니다.</li><li>소방안전 인증은 GOST R 또는 TR CU 적합성 평가를 진행하기 전에 완료해야 합니다.</li><li>2014년부터 Rostekhnadzor가 발급하던 사용허가는 등록된 전문가가 수행하는 산업안전 심사 보고서(ISE)로 대체되었습니다.</li><li>위생역학 인증은 현재 국가등록증명서(SGR)로, 2012년부터 회원국에서 통일적으로 사용되고 있습니다.</li><li>계량기 형식승인은 기술문서와 시료(요청 시)를 모두 제출한 시점부터 통상 약 2~3개월이 소요됩니다.</li></ul>
</div>
<div class="post-content">
<ul class="cl-chips"><li>러시아</li><li>카자흐스탄</li><li>벨라루스</li><li>Kyrgyzstan</li><li>Armenia</li></ul><p>TR CU 인증서는 연합의 통합 인증 절차에 따라 발급되어 모든 회원국에서 유효하므로, 기업은 각국 표준에 따라 별도의 인증서를 받을 필요가 없습니다.</p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'russia' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS的优势</div><h2>在俄罗斯认证。<b>由CERINS自有认证机构完成。</b></h2></div>
<ul><li>位于莫斯科的认可认证机构：CERINS旗下的Certification and Inspection LLC有权在认可范围内颁发TR CU证书。</li><li>在认可实验室协调测试，并已在Roszdravnadzor完成多项医疗器械注册。</li><li>EAEU技术法规与俄罗斯国家要求一站式办理：TR CU/EAC、GOST R、工业安全、消防安全、计量、卫生防疫、医疗器械。</li><li>自1994年起积累俄罗斯认证经验。</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS服务</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>依据EAEU技术法规进行认证和符合性声明注册，使产品可在俄罗斯及EAEU各成员国流通。</p><a class="cl-more" href="/zh/certification/russia/russia-trcu" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>依据 TR CU 012/2011 对爆炸性环境用设备进行认证。</p><a class="cl-more" href="/zh/certification/russia/russia-trcu-ex" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST R</b><p>俄罗斯国家标准体系认证，包括 TR CU 范围以外产品的自愿认证。</p><a class="cl-more" href="/zh/certification/russia/russia-gost-r" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>工业安全评审</b><p>对受工业安全监管的设备、机械和设施进行评估与安全评审。</p><a class="cl-more" href="/zh/certification/russia/russia-ise" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>消防安全认证</b><p>对产品和设备进行消防安全要求符合性评估与认证。</p><a class="cl-more" href="/zh/certification/russia/russia-fire-safety" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>计量器具型式批准</b><p>协助依据俄罗斯计量法规办理计量器具型式批准和注册。</p><a class="cl-more" href="/zh/certification/russia/russia-metrology" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>卫生防疫注册</b><p>对受卫生防疫监管的产品进行国家注册（SGR）。</p><a class="cl-more" href="/zh/certification/russia/russia-hygiene" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-med"></span><b>医疗器械注册</b><p>协助在俄罗斯联邦卫生监督局（Roszdravnadzor）办理医疗器械注册。</p><a class="cl-more" href="/zh/certification/russia/russia-medical" target="_self">查看详情 ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>认证<b>流程</b></h2>
<ol class="cl-hex">
<li><span class="cl-ico cl-ico-list"></span><b>需求评估</b><div class="bx"><span class="n">01</span>确定适用的技术法规、标准和程序</div></li>
<li><span class="cl-ico cl-ico-folder"></span><b>准备文件</b><div class="bx"><span class="n">02</span>完善技术文件和申请资料</div></li>
<li><span class="cl-ico cl-ico-test"></span><b>测试与评估</b><div class="bx"><span class="n">03</span>在认可实验室协调测试</div></li>
<li><span class="cl-ico cl-ico-eac"></span><b>认证</b><div class="bx"><span class="n">04</span>在认可范围内颁发证书</div></li>
<li><span class="cl-ico cl-ico-shield"></span><b>认证后支持</b><div class="bx"><span class="n">05</span>证书使用与产品流通</div></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">法规</div>
<p class="cl-lead">俄罗斯是欧亚经济联盟（EAEU）成员国。属于EAEU技术法规范围的产品在投放市场前须取得EAC证书或完成符合性声明注册，之后可在所有成员国流通。</p>
<h3>TR CU还是GOST R？</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>EAEU统一认证体系</em><ul><li>适用于列入关税同盟统一合格评定产品清单的产品。</li><li>一张证书在各成员国通用：俄罗斯、哈萨克斯坦、白俄罗斯、吉尔吉斯斯坦、亚美尼亚。</li><li>证书带有EAC标志；TR CU、CUTR和EAC指的是同一种证书。</li><li>分为CoC和DoC两类，视产品类别、用途、使用环境、技术参数和风险而定。</li></ul></div><div><b>GOST R</b><em>俄罗斯国家认证体系</em><ul><li>适用于尚未列入（或尚未统一纳入）统一合格评定产品清单的产品。</li><li>GOST R CoC——强制性认证，由认可认证机构颁发。</li><li>GOST R DoC——基于客户提供文件的符合性声明，由客户签署、认证机构确认。</li><li>GOST R自愿认证——依据GOSSTANDART第64号决议，有助于提升进入俄罗斯市场的竞争力。</li></ul></div></div>
<p>此外，根据产品类别和监管领域，企业还可能需要满足俄罗斯的国家要求，如工业安全、消防安全、计量或医疗器械注册。CERINS从一开始就准确识别这些要求，避免文件缺失，缩短产品上市时间。</p>
<h3>更多参考</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>主要法律文件</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-folder"></span>有效期</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-list"></span>重要提示</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-users"></span>EAEU成员国</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>领域</th><th>文件</th></tr></thead><tbody>
<tr><td>TR CU Ex</td><td>TR CU 012/2011《爆炸性环境用设备安全》；关税同盟委员会2011年10月18日第825号决定<br>主管机关：欧亚经济委员会</td></tr>
<tr><td>消防安全</td><td>2008年6月22日第123号联邦法《消防安全要求技术法规》（2009年5月1日生效）；2009年3月17日第241号联邦法</td></tr>
<tr><td>工业安全</td><td>1997年7月21日第116-ФЗ号联邦法；Rostekhnadzor 2013年11月14日第538号令<br>主管机关：Rostekhnadzor</td></tr>
<tr><td>计量</td><td>2015年7月13日第102-FZ号联邦法《关于保证测量统一》<br>主管机关：Rosstandart</td></tr>
<tr><td>卫生防疫</td><td>关税同盟委员会2010年5月28日第299号决定</td></tr>
<tr><td>医疗器械</td><td>2011年9月21日第323-ФЗ号联邦法<br>主管机关：Roszdravnadzor</td></tr>
</tbody></table>
</div>
<div class="post-content">
<table class="tbl"><thead><tr><th>认证</th><th>有效期</th></tr></thead><tbody>
<tr><td>TR CU / EAC</td><td>按单批货物或批量生产颁发</td></tr>
<tr><td>GOST R</td><td>单批货物：一次性有效；批量生产：1至5年</td></tr>
<tr><td>消防安全</td><td>按单批货物或批量生产，1年至最长3年</td></tr>
<tr><td>计量器具型式批准</td><td>最长5年</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>自2015年起，列入统一合格评定产品清单的产品不能再使用旧的GOST证书，必须取得TR CU证书。</li><li>消防安全认证须在进行GOST R或TR CU合格评定之前完成。</li><li>自2014年起，由Rostekhnadzor颁发的使用许可改为由注册专家出具的工业安全评审报告（ISE）。</li><li>卫生防疫证书现为国家注册证书（SGR），自2012年起在各成员国统一使用。</li><li>计量器具型式批准通常需时约2–3个月，自提交完整技术文件和样品（如有要求）之日起计算。</li></ul>
</div>
<div class="post-content">
<ul class="cl-chips"><li>俄罗斯</li><li>哈萨克斯坦</li><li>白俄罗斯</li><li>Kyrgyzstan</li><li>Armenia</li></ul><p>TR CU证书按照联盟统一的认证程序颁发，在所有成员国均有效，企业无需按各国标准分别申请证书。</p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'russia' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Почему CERINS</div><h2>Сертификация в России.<b>Собственный орган по сертификации CERINS.</b></h2></div>
<ul><li>Аккредитованный орган по сертификации в Москве: ООО «Сертификация и Инспекция» (Certification and Inspection LLC) группы CERINS уполномочено выдавать сертификаты ТР ТС в пределах области аккредитации.</li><li>Организация испытаний в аккредитованных лабораториях и большой опыт регистрации медицинских изделий в Росздравнадзоре.</li><li>Единый контакт по техническим регламентам ЕАЭС и национальным требованиям России: ТР ТС/EAC, ГОСТ Р, промышленная безопасность, пожарная безопасность, метрология, санитарно-эпидемиологические требования, медицинские изделия.</li><li>Опыт сертификации в России с 1994 года.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Услуги CERINS</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-eac"></span><b>ТР ТС / EAC</b><p>Сертификация и регистрация деклараций о соответствии по техническим регламентам ЕАЭС для обращения в России и странах ЕАЭС.</p><a class="cl-more" href="/ru/certification/russia/russia-trcu" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>ТР ТС Ex</b><p>Сертификация оборудования для взрывоопасных сред по ТР ТС 012/2011.</p><a class="cl-more" href="/ru/certification/russia/russia-trcu-ex" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>ГОСТ Р</b><p>Сертификация в национальной системе стандартизации России, включая добровольную сертификацию продукции вне области ТР ТС.</p><a class="cl-more" href="/ru/certification/russia/russia-gost-r" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Экспертиза промышленной безопасности</b><p>Оценка безопасности оборудования, машин и объектов, подлежащих надзору в области промышленной безопасности.</p><a class="cl-more" href="/ru/certification/russia/russia-ise" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>Сертификация пожарной безопасности</b><p>Оценка и сертификация продукции и оборудования на соответствие требованиям пожарной безопасности.</p><a class="cl-more" href="/ru/certification/russia/russia-fire-safety" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>Утверждение типа средств измерений</b><p>Утверждение типа и внесение средств измерений в реестр по правилам метрологии России.</p><a class="cl-more" href="/ru/certification/russia/russia-metrology" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>Санитарно-эпидемиологическая регистрация</b><p>Государственная регистрация (СГР) продукции, подлежащей санитарно-эпидемиологическому контролю.</p><a class="cl-more" href="/ru/certification/russia/russia-hygiene" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-med"></span><b>Регистрация медицинских изделий</b><p>Сопровождение регистрации медицинских изделий в Росздравнадзоре.</p><a class="cl-more" href="/ru/certification/russia/russia-medical" target="_self">Подробнее ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Процесс <b>сертификации</b></h2>
<ol class="cl-hex">
<li><span class="cl-ico cl-ico-list"></span><b>Анализ требований</b><div class="bx"><span class="n">01</span>Определение применимых регламентов, стандартов и процедур</div></li>
<li><span class="cl-ico cl-ico-folder"></span><b>Подготовка документов</b><div class="bx"><span class="n">02</span>Техническая документация и заявочные документы</div></li>
<li><span class="cl-ico cl-ico-test"></span><b>Испытания и оценка</b><div class="bx"><span class="n">03</span>Организация испытаний в аккредитованных лабораториях</div></li>
<li><span class="cl-ico cl-ico-eac"></span><b>Сертификация</b><div class="bx"><span class="n">04</span>Выдача сертификата в пределах области аккредитации</div></li>
<li><span class="cl-ico cl-ico-shield"></span><b>Поддержка после сертификации</b><div class="bx"><span class="n">05</span>Использование сертификата и обращение продукции</div></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Регулирование</div>
<p class="cl-lead">Россия является членом Евразийского экономического союза (ЕАЭС). Продукция, подпадающая под технические регламенты ЕАЭС, должна иметь сертификат или зарегистрированную декларацию о соответствии EAC до выпуска в обращение и далее может обращаться во всех государствах-членах.</p>
<h3>ТР ТС или ГОСТ Р?</h3>
<div class="cl-duo"><div><b>ТР ТС / EAC</b><em>Единая система сертификации ЕАЭС</em><ul><li>Применяется к продукции, включенной в Единый перечень продукции, подлежащей обязательной оценке соответствия в рамках Таможенного союза.</li><li>Один документ действует во всех государствах-членах: Россия, Казахстан, Беларусь, Кыргызстан, Армения.</li><li>Документ маркируется знаком EAC; ТР ТС, CUTR и EAC — это один и тот же документ.</li><li>Два вида — сертификат соответствия (CoC) и декларация о соответствии (DoC), в зависимости от вида продукции, назначения, условий эксплуатации, технических характеристик и рисков.</li></ul></div><div><b>ГОСТ Р</b><em>Национальная система сертификации России</em><ul><li>Применяется к продукции, не включенной (или еще не согласованной) в Единый перечень продукции, подлежащей обязательной оценке соответствия.</li><li>Сертификат соответствия ГОСТ Р (CoC) — обязательная сертификация, сертификат выдается аккредитованным органом по сертификации.</li><li>Декларация о соответствии ГОСТ Р (DoC) — принимается на основании документов, предоставленных заявителем, подписывается заявителем и регистрируется органом по сертификации.</li><li>Добровольная сертификация ГОСТ Р — по Постановлению Госстандарта № 64, повышает конкурентоспособность при выходе на российский рынок.</li></ul></div></div>
<p>Кроме того, в зависимости от вида продукции и сферы регулирования, могут действовать дополнительные национальные требования России: промышленная безопасность, пожарная безопасность, метрология или регистрация медицинских изделий. CERINS определяет эти требования с самого начала, исключая нехватку документов и сокращая срок вывода продукции на рынок.</p>
<h3>Дополнительная информация</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Основные нормативные документы</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-folder"></span>Срок действия</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-list"></span>Важно знать</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-users"></span>Государства — члены ЕАЭС</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Область</th><th>Документ</th></tr></thead><tbody>
<tr><td>ТР ТС Ex</td><td>ТР ТС 012/2011 «О безопасности оборудования для работы во взрывоопасных средах»; Решение Комиссии Таможенного союза № 825 от 18.10.2011<br>Регулирующий орган: Евразийская экономическая комиссия</td></tr>
<tr><td>Пожарная безопасность</td><td>Федеральный закон № 123-ФЗ от 22.06.2008 «Технический регламент о требованиях пожарной безопасности» (вступил в силу 01.05.2009); Федеральный закон № 241-ФЗ от 17.03.2009</td></tr>
<tr><td>Промышленная безопасность</td><td>Федеральный закон № 116-ФЗ от 21.07.1997; Приказ Ростехнадзора № 538 от 14.11.2013<br>Регулирующий орган: Ростехнадзор</td></tr>
<tr><td>Метрология</td><td>Федеральный закон № 102-ФЗ от 13.07.2015 «Об обеспечении единства измерений»<br>Регулирующий орган: Росстандарт</td></tr>
<tr><td>Санитарно-эпидемиологические требования</td><td>Решение Комиссии Таможенного союза № 299 от 28.05.2010</td></tr>
<tr><td>Медицинские изделия</td><td>Федеральный закон № 323-ФЗ от 21.09.2011<br>Регулирующий орган: Росздравнадзор</td></tr>
</tbody></table>
</div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Сертификация</th><th>Срок действия</th></tr></thead><tbody>
<tr><td>ТР ТС / EAC</td><td>Выдается на партию продукции или на серийное производство</td></tr>
<tr><td>ГОСТ Р</td><td>Партия: однократно; серийное производство: от 1 до 5 лет</td></tr>
<tr><td>Пожарная безопасность</td><td>На партию или серийное производство, от 1 года до 3 лет</td></tr>
<tr><td>Утверждение типа средств измерений</td><td>До 5 лет</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>С 2015 года для продукции из Единого перечня продукции, подлежащей обязательной оценке соответствия, прежние сертификаты ГОСТ не действуют — требуется сертификат ТР ТС.</li><li>Сертификация пожарной безопасности должна быть завершена до проведения оценки соответствия ГОСТ Р или ТР ТС.</li><li>С 2014 года разрешение на применение, выдававшееся Ростехнадзором, заменено заключением экспертизы промышленной безопасности (ЭПБ, ISE), которое составляет зарегистрированный эксперт.</li><li>Санитарно-эпидемиологическое заключение заменено свидетельством о государственной регистрации (СГР), которое с 2012 года действует единообразно во всех государствах-членах.</li><li>Утверждение типа средств измерений обычно занимает около 2–3 месяцев с момента подачи полного комплекта технической документации и образцов (если требуются).</li></ul>
</div>
<div class="post-content">
<ul class="cl-chips"><li>Россия</li><li>Казахстан</li><li>Беларусь</li><li>Kyrgyzstan</li><li>Armenia</li></ul><p>Сертификат ТР ТС выдается по единой процедуре сертификации Союза и действует во всех государствах-членах, поэтому не нужно получать отдельные документы по стандартам каждой страны.</p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'russia' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Неліктен CERINS</div><h2>Ресейдегі сертификаттау.<b>CERINS-тің өз сертификаттау органы.</b></h2></div>
<ul><li>Мәскеудегі аккредиттелген сертификаттау органы: CERINS-тің Certification and Inspection LLC компаниясы аккредиттеу аясы бойынша КО ТР сертификаттарын беруге уәкілетті.</li><li>Аккредиттелген зертханаларда сынақтарды ұйымдастырады және Росздравнадзорда медициналық бұйымдарды тіркеу бойынша көптеген құжаттарды аяқтаған.</li><li>ЕАЭО регламенттері мен Ресейдің ұлттық талаптары үшін бір байланыс орталығы: КО ТР/EAC, ГОСТ Р, өнеркәсіптік қауіпсіздік, өрт қауіпсіздігі, метрология, санитариялық-эпидемиологиялық талаптар, медициналық бұйымдар.</li><li>1994 жылдан бері Ресейдегі сертификаттау тәжірибесі.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS қызметтері</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-eac"></span><b>КО ТР / EAC</b><p>Ресей мен ЕАЭО елдерінде айналым үшін ЕАЭО техникалық регламенттері бойынша сертификаттау және сәйкестік декларацияларын тіркеу.</p><a class="cl-more" href="/kk/certification/russia/russia-trcu" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>КО ТР Ex</b><p>TR CU 012/2011 бойынша жарылыс қаупі бар ортада қолданылатын жабдықты сертификаттау.</p><a class="cl-more" href="/kk/certification/russia/russia-trcu-ex" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>ГОСТ Р</b><p>Ресейдің ұлттық стандарттар жүйесі бойынша сертификаттау, оның ішінде КО ТР аясынан тыс өнімдерге ерікті сертификаттау.</p><a class="cl-more" href="/kk/certification/russia/russia-gost-r" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Өнеркәсіптік қауіпсіздік сараптамасы</b><p>Өнеркәсіптік қауіпсіздік бақылауындағы жабдықтарды, машиналарды және нысандарды бағалау мен сараптау.</p><a class="cl-more" href="/kk/certification/russia/russia-ise" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>Өрт қауіпсіздігі сертификаттауы</b><p>Өнімдер мен жабдықтардың өрт қауіпсіздігі талаптарына сәйкестігін бағалау және сертификаттау.</p><a class="cl-more" href="/kk/certification/russia/russia-fire-safety" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>Өлшем құралдарының түрін бекіту</b><p>Ресейдің метрологиялық ережелері бойынша өлшем құралдарының түрін бекіту және тіркеу бойынша қолдау.</p><a class="cl-more" href="/kk/certification/russia/russia-metrology" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>Санитариялық-эпидемиологиялық тіркеу</b><p>Санитариялық-эпидемиологиялық бақылаудағы өнімдерді мемлекеттік тіркеу (SGR).</p><a class="cl-more" href="/kk/certification/russia/russia-hygiene" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-med"></span><b>Медициналық бұйымдарды тіркеу</b><p>Росздравнадзорда медициналық бұйымдарды тіркеуге көмек.</p><a class="cl-more" href="/kk/certification/russia/russia-medical" target="_self">Толығырақ ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Сертификаттау <b>процесі</b></h2>
<ol class="cl-hex">
<li><span class="cl-ico cl-ico-list"></span><b>Талаптарды талдау</b><div class="bx"><span class="n">01</span>Қолданылатын регламенттер, стандарттар мен рәсімдерді анықтау</div></li>
<li><span class="cl-ico cl-ico-folder"></span><b>Құжаттарды дайындау</b><div class="bx"><span class="n">02</span>Техникалық құжаттама мен өтінім құжаттары</div></li>
<li><span class="cl-ico cl-ico-test"></span><b>Сынақ және бағалау</b><div class="bx"><span class="n">03</span>Аккредиттелген зертханаларда сынақтарды ұйымдастыру</div></li>
<li><span class="cl-ico cl-ico-eac"></span><b>Сертификаттау</b><div class="bx"><span class="n">04</span>Аккредиттеу аясында сертификат беру</div></li>
<li><span class="cl-ico cl-ico-shield"></span><b>Сертификаттаудан кейінгі қолдау</b><div class="bx"><span class="n">05</span>Сертификатты пайдалану және өнім айналымы</div></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Реттеу</div>
<p class="cl-lead">Ресей Еуразиялық экономикалық одақтың (ЕАЭО) мүшесі. ЕАЭО техникалық регламенттеріне жататын өнім айналымға шығарылғанға дейін EAC сертификатын немесе тіркелген сәйкестік декларациясын алуы тиіс және кейін барлық мүше мемлекеттерде айналымда бола алады.</p>
<h3>КО ТР ме, әлде ГОСТ Р ме?</h3>
<div class="cl-duo"><div><b>КО ТР / EAC</b><em>ЕАЭО-ның бірыңғай сертификаттау жүйесі</em><ul><li>Кеден одағының сәйкестікті бағалаудың бірыңғай тізбесіне енгізілген өнімдерге қолданылады.</li><li>Мүше мемлекеттерде ортақ қолданылатын бір сертификат: Ресей, Қазақстан, Беларусь, Қырғызстан, Армения.</li><li>Сертификат EAC таңбасымен белгіленеді; КО ТР, CUTR және EAC – бір сертификат.</li><li>Өнім түріне, қолдану мақсатына, ортаға, техникалық сипаттамаларға және тәуекелге қарай CoC және DoC деген 2 түрі бар.</li></ul></div><div><b>ГОСТ Р</b><em>Ресейдің ұлттық сертификаттау жүйесі</em><ul><li>Сәйкестікті бағалаудың бірыңғай тізбесіне енгізілмеген (немесе әлі келісілмеген) өнімдерге қолданылады.</li><li>ГОСТ Р CoC – аккредиттелген сертификаттау органы беретін міндетті сертификаттау.</li><li>ГОСТ Р DoC – тапсырыс беруші ұсынған құжаттар негізінде жасалатын, тапсырыс беруші қол қойып, сертификаттау органы растайтын сәйкестік декларациясы.</li><li>Ерікті ГОСТ Р – ГОССТАНДАРТ-тың № 64 қаулысы бойынша, Ресей нарығына шығу кезінде бәсекеге қабілеттілікті арттырады.</li></ul></div></div>
<p>Сонымен қатар өнім түріне және реттеу саласына қарай кәсіпорын Ресейдің өнеркәсіптік қауіпсіздік, өрт қауіпсіздігі, метрология немесе медициналық бұйымдарды тіркеу сияқты қосымша ұлттық талаптарын орындауы мүмкін. CERINS бұл талаптарды басынан бастап дұрыс анықтап, құжаттардың жетіспеуіне жол бермейді және нарыққа шығу мерзімін қысқартады.</p>
<h3>Қосымша ақпарат</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Негізгі нормативтік құжаттар</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-folder"></span>Қолданылу мерзімі</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-list"></span>Маңызды ескертпелер</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-users"></span>ЕАЭО-ға мүше мемлекеттер</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Сала</th><th>Құжат</th></tr></thead><tbody>
<tr><td>КО ТР Ex</td><td>Жарылыс қаупі бар ортада жұмыс істеуге арналған жабдықтың қауіпсіздігі туралы TR CU 012/2011; Кеден одағы Комиссиясының 2011 жылғы 18 қазандағы № 825 шешімі<br>Реттеуші орган: Еуразиялық экономикалық комиссия</td></tr>
<tr><td>Өрт қауіпсіздігі</td><td>2008 жылғы 22 маусымдағы № 123 Федералдық заң «Өрт қауіпсіздігі талаптары туралы техникалық регламент» (2009 жылғы 1 мамырдан бастап күшіне енген); 2009 жылғы 17 наурыздағы № 241 Федералдық заң</td></tr>
<tr><td>Өнеркәсіптік қауіпсіздік</td><td>1997 жылғы 21 шілдедегі № 116-ФЗ Федералдық заң; Ростехнадзордың 2013 жылғы 14 қарашадағы № 538 бұйрығы<br>Реттеуші орган: Rostekhnadzor</td></tr>
<tr><td>Метрология</td><td>2015 жылғы 13 шілдедегі № 102-FZ Федералдық заң «Өлшем бірлігін қамтамасыз ету туралы»<br>Реттеуші орган: Rosstandart</td></tr>
<tr><td>Санитариялық-эпидемиологиялық талаптар</td><td>Кеден одағы Комиссиясының 2010 жылғы 28 мамырдағы № 299 шешімі</td></tr>
<tr><td>Медициналық бұйымдар</td><td>2011 жылғы 21 қыркүйектегі № 323-ФЗ Федералдық заң<br>Реттеуші орган: Roszdravnadzor</td></tr>
</tbody></table>
</div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Сертификаттау</th><th>Қолданылу мерзімі</th></tr></thead><tbody>
<tr><td>КО ТР / EAC</td><td>Бір партияға немесе сериялық өндіріске беріледі</td></tr>
<tr><td>ГОСТ Р</td><td>Партия: бір реттік; сериялық өндіріс: 1 жылдан 5 жылға дейін</td></tr>
<tr><td>Өрт қауіпсіздігі</td><td>Партия немесе сериялық өндіріс бойынша, 1 жылдан ең көбі 3 жылға дейін</td></tr>
<tr><td>Өлшем құралдарының типін бекіту</td><td>Ең көбі 5 жыл</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>2015 жылдан бастап сәйкестікті бағалаудың бірыңғай тізбесіне енгізілген өнімдер үшін бұрынғы ГОСТ сертификаттарын пайдалануға болмайды, КО ТР сертификаты қажет.</li><li>Өрт қауіпсіздігі сертификаттауы ГОСТ Р немесе КО ТР бойынша сәйкестікті бағалау жүргізілгенге дейін аяқталуы тиіс.</li><li>2014 жылдан бастап Rostekhnadzor беретін қолдануға рұқсат тіркелген сарапшы жүргізетін өнеркәсіптік қауіпсіздік сараптамасының қорытындысымен (ISE) ауыстырылды.</li><li>Санитариялық-эпидемиологиялық сертификат қазір Мемлекеттік тіркеу туралы куәлік (SGR) болып табылады және 2012 жылдан бастап мүше мемлекеттерде бірыңғай қолданылады.</li><li>Өлшем құралдарының типін бекіту толық техникалық құжаттама мен үлгілер (талап етілсе) тапсырылған күннен бастап әдетте шамамен 2–3 айға созылады.</li></ul>
</div>
<div class="post-content">
<ul class="cl-chips"><li>Ресей</li><li>Қазақстан</li><li>Беларусь</li><li>Kyrgyzstan</li><li>Armenia</li></ul><p>КО ТР сертификаты Одақтың бірыңғай сертификаттау рәсімі бойынша беріледі және барлық мүше мемлекеттерде жарамды, сондықтан кәсіпорынға әр елдің стандарттары бойынша жеке сертификат алудың қажеті жоқ.</p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'russia' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINSが選ばれる理由</div><h2>ロシアでの認証。<b>CERINS自社の認証機関。</b></h2></div>
<ul><li>モスクワの認定認証機関：CERINSのCertification and Inspection LLCは、認定範囲内でTR CU証明書を発行する権限を有しています。</li><li>認定試験所での試験を手配し、Roszdravnadzorでの医療機器登録を数多く完了しています。</li><li>EAEU技術規則とロシア国内要件の両方に一つの窓口で対応：TR CU/EAC、GOST R、産業安全、消防安全、計量、衛生疫学、医療機器。</li><li>1994年からのロシアでの認証実績。</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINSのサービス</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>EAEU技術規則に基づく認証と適合宣言の登録により、ロシアおよびEAEU加盟国での流通を可能にします。</p><a class="cl-more" href="/ja/certification/russia/russia-trcu" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>TR CU 012/2011に基づく爆発性雰囲気で使用する機器の認証。</p><a class="cl-more" href="/ja/certification/russia/russia-trcu-ex" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST R</b><p>TR CUの対象外製品の任意認証を含む、ロシア国家規格体系の認証。</p><a class="cl-more" href="/ja/certification/russia/russia-gost-r" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>産業安全審査</b><p>産業安全規制の対象となる設備、機械、施設の安全評価と審査。</p><a class="cl-more" href="/ja/certification/russia/russia-ise" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>消防安全認証</b><p>製品・設備の消防安全要件への適合性評価と認証。</p><a class="cl-more" href="/ja/certification/russia/russia-fire-safety" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>計量器の型式承認</b><p>ロシアの計量規則に基づく計量器の型式承認と登録を支援します。</p><a class="cl-more" href="/ja/certification/russia/russia-metrology" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>衛生疫学登録</b><p>衛生疫学管理の対象となる製品の国家登録（SGR）。</p><a class="cl-more" href="/ja/certification/russia/russia-hygiene" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-med"></span><b>医療機器登録</b><p>ロスズドラヴナドゾルでの医療機器登録を支援します。</p><a class="cl-more" href="/ja/certification/russia/russia-medical" target="_self">詳しく見る ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>認証<b>プロセス</b></h2>
<ol class="cl-hex">
<li><span class="cl-ico cl-ico-list"></span><b>要求事項の確認</b><div class="bx"><span class="n">01</span>適用される技術規則・規格・手続きの特定</div></li>
<li><span class="cl-ico cl-ico-folder"></span><b>書類準備</b><div class="bx"><span class="n">02</span>技術文書・申請書類の整備</div></li>
<li><span class="cl-ico cl-ico-test"></span><b>試験・評価</b><div class="bx"><span class="n">03</span>認定試験所での試験の手配</div></li>
<li><span class="cl-ico cl-ico-eac"></span><b>認証</b><div class="bx"><span class="n">04</span>認定範囲内での証明書発行</div></li>
<li><span class="cl-ico cl-ico-shield"></span><b>認証後のサポート</b><div class="bx"><span class="n">05</span>証明書の活用と製品流通</div></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">規制</div>
<p class="cl-lead">ロシアはユーラシア経済連合（EAEU）の加盟国です。EAEU技術規則の対象製品は、市場投入前にEAC証明書の取得または適合宣言の登録が必要で、その後すべての加盟国で流通できます。</p>
<h3>TR CUかGOST Rか？</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>EAEUの統一認証制度</em><ul><li>関税同盟の統一適合性評価対象製品リストに含まれる製品に適用されます。</li><li>一つの証明書を加盟国（ロシア、カザフスタン、ベラルーシ、キルギス、アルメニア）で共通に使用できます。</li><li>証明書にはEACマークが付されます。TR CU、CUTR、EACは同一の証明書です。</li><li>製品群、用途、使用環境、技術仕様、リスクに応じて、CoCとDoCの2種類があります。</li></ul></div><div><b>GOST R</b><em>ロシアの国家認証制度</em><ul><li>統一適合性評価対象製品リストに含まれていない（または統一されていない）製品に適用されます。</li><li>GOST R CoC – 認定認証機関が発行する強制認証。</li><li>GOST R DoC – 顧客が提供する書類に基づき、顧客が署名し認証機関が確認する適合宣言。</li><li>任意GOST R – GOSSTANDART決議第64号に基づき、ロシア市場参入時の競争力を高めます。</li></ul></div></div>
<p>さらに、製品の種類や規制分野によっては、産業安全、消防安全、計量、医療機器登録など、ロシア独自の要求事項を追加で満たす必要があります。CERINSは最初の段階でこれらを正確に特定し、書類の不備を防ぎ、市場投入までの期間を短縮します。</p>
<h3>参考情報</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>主な法令</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-folder"></span>有効期間</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-list"></span>重要事項</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-users"></span>EAEU加盟国</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>分野</th><th>文書</th></tr></thead><tbody>
<tr><td>TR CU Ex</td><td>爆発性雰囲気で使用する機器の安全性に関するTR CU 012/2011；関税同盟委員会決定第825号（2011年10月18日）<br>所管機関：ユーラシア経済委員会</td></tr>
<tr><td>消防安全</td><td>連邦法第123号（2008年6月22日）«消防安全に関する技術規則»（2009年5月1日施行）；連邦法第241号（2009年3月17日）</td></tr>
<tr><td>産業安全</td><td>連邦法第116-ФЗ号（1997年7月21日）；Rostekhnadzor命令第538号（2013年11月14日）<br>所管機関：Rostekhnadzor</td></tr>
<tr><td>計量</td><td>連邦法第102-FZ号（2015年7月13日）«測定の統一性の確保について»<br>所管機関：Rosstandart</td></tr>
<tr><td>衛生疫学</td><td>関税同盟委員会決定第299号（2010年5月28日）</td></tr>
<tr><td>医療機器</td><td>連邦法第323-ФЗ号（2011年9月21日）<br>所管機関：Roszdravnadzor</td></tr>
</tbody></table>
</div>
<div class="post-content">
<table class="tbl"><thead><tr><th>認証</th><th>有効期間</th></tr></thead><tbody>
<tr><td>TR CU / EAC</td><td>1ロットまたは量産品に対して発行</td></tr>
<tr><td>GOST R</td><td>ロット：1回限り；量産品：1～5年</td></tr>
<tr><td>消防安全</td><td>ロットまたは量産品に応じて、1年から最長3年</td></tr>
<tr><td>計量器の型式承認</td><td>最長5年</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>2015年以降、統一適合性評価対象製品リストに含まれる製品は旧GOST証明書を使用できず、TR CU証明書が必要です。</li><li>消防安全認証は、GOST RまたはTR CUの適合性評価を行う前に完了しておく必要があります。</li><li>2014年以降、Rostekhnadzorが発行していた使用許可は、登録された専門家が実施する産業安全審査報告書（ISE）に置き換えられました。</li><li>衛生疫学証明書は現在、国家登録証明書（SGR）となり、2012年から加盟国で統一的に使用されています。</li><li>計量器の型式承認は、技術書類一式とサンプル（要求された場合）の提出から通常約2～3か月かかります。</li></ul>
</div>
<div class="post-content">
<ul class="cl-chips"><li>ロシア</li><li>カザフスタン</li><li>ベラルーシ</li><li>Kyrgyzstan</li><li>Armenia</li></ul><p>TR CU証明書は連合の統一認証手続きに基づいて発行され、すべての加盟国で有効です。そのため、各国の規格ごとに個別の証明書を取得する必要がありません。</p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'russia' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ja';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Why CERINS</div><h2>Certification in Kazakhstan.<b>CERINS'' own certification body and laboratory.</b></h2></div>
<ul><li>Accredited certification body in Almaty: Certification &amp; Inspection "CERINS" LLP is authorised to issue TR CU certificates within its accredited scope.</li><li>CERINS'' laboratory is accredited to ISO/IEC 17025: testing and assessment carried out directly in Kazakhstan.</li><li>Presence in Almaty and Astana; experts familiar with EAEU technical regulations and Kazakhstan''s national regulatory requirements.</li><li>One point of contact for TR CU/EAC, GOST K, industrial safety, metrology and other sector-specific procedures.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS Services</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>Certification and registration of declarations of conformity under EAEU technical regulations for circulation in Kazakhstan and all EAEU member states.</p><a class="cl-more" href="/en/certification/kazakhstan/kazakhstan-trcu" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>Certification of equipment for use in explosive atmospheres under TR CU 012/2011.</p><a class="cl-more" href="/en/certification/kazakhstan/kazakhstan-trcu-ex" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST K</b><p>Certification under the Kazakhstan national standards system for applicable products.</p><a class="cl-more" href="/en/certification/kazakhstan/kazakhstan-gost-k" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Industrial Safety Expertise</b><p>Assessment and safety expertise for equipment, machinery and facilities subject to industrial safety regulation.</p><a class="cl-more" href="/en/certification/kazakhstan/kazakhstan-ise-k" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>Fire Safety Certification</b><p>Assessment and certification of conformity with fire safety requirements for products and equipment.</p><a class="cl-more" href="/en/certification/kazakhstan/kazakhstan-fire-safety-k" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>Measuring Instrument Type Approval</b><p>Support for type approval and registration of measuring instruments under Kazakhstan metrology regulations.</p><a class="cl-more" href="/en/certification/kazakhstan/kazakhstan-metrology-k" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>Sanitary-Epidemiological Procedures</b><p>Sanitary and epidemiological procedures (state registration, expert opinions).</p></div>
<div><span class="cl-ico cl-ico-leaf"></span><b>Veterinary Control Procedures</b><p>Veterinary control procedures for regulated products.</p></div>
<div><span class="cl-ico cl-ico-list"></span><b>Legal Requirements Consulting</b><p>Advice on legal requirements and document lists for each product.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Certification <b>Process</b></h2>
<ol class="cl-arrow">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Requirements Review</b><p>Identify the applicable regulations, standards and procedures.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Documentation</b><p>Complete the technical file and application documents.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Testing And Assessment</b><p>Testing at CERINS'' ISO/IEC 17025-accredited laboratory, inspection and conformity assessment.</p></li>
<li><span class="cl-ico cl-ico-eac"></span><span class="n">04</span><b>Certification</b><p>CERINS'' certification body issues the certificate within its accredited scope.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">05</span><b>After-Certification Support</b><p>Using the certificate and placing products on the market.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Regulations</div>
<p class="cl-lead">Kazakhstan is a member of the Eurasian Economic Union (EAEU). Products covered by EAEU technical regulations may circulate in all member states once they hold a valid certificate or registered declaration of conformity.</p>
<h3>TR CU Or GOST K?</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>The unified EAEU certification system</em><ul><li>Applies to products on the Customs Union''s Unified List of products subject to conformity assessment.</li><li>One certificate valid across the member states: Russia, Kazakhstan, Belarus, Kyrgyzstan, Armenia.</li><li>The certificate bears the EAC mark; TR CU, CUTR and EAC refer to the same certificate.</li><li>Two types, CoC and DoC, depending on the product line, intended use, environment, technical parameters and risk.</li></ul></div><div><b>GOST K</b><em>Kazakhstan national standard certification</em><ul><li>Mandatory for import customs clearance of products not yet covered by TR CU.</li><li>Applies to products under Decree No. 367 «On Mandatory Confirmation of Conformity of Products in the Republic of Kazakhstan».</li><li>Includes GOST K CoC – mandatory certificate of conformity, and voluntary GOST K CoC.</li><li>Issued by certification bodies approved by the Committee for Standardization, Metrology and Certification of Kazakhstan.</li></ul></div></div>
<p>However, depending on the product type, intended use and regulated sector, companies may also need to meet national requirements of Kazakhstan, such as certificates, permits or sector-specific documents. CERINS identifies these requirements from the start, avoiding missing documents and shortening time to market.</p>
<h3>Further Reference</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Key legal documents</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Products requiring GOST K certification</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-fire"></span>Fire safety testing</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>Permit for use (GGTN)</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Area</th><th>Document</th></tr></thead><tbody>
<tr><td>GOST K</td><td>Decree No. 367 «On Mandatory Confirmation of Conformity of Products in the Republic of Kazakhstan»</td></tr>
<tr><td>TR CU Ex</td><td>TR CU 012/2011 on the safety of equipment for use in explosive atmospheres</td></tr>
<tr><td>Permit for use (GGTN)</td><td>Law No. 188-V of 11/04/2014 «On Civil Protection», Article 74; amended by Law No. 26-VII of 01/04/2021</td></tr>
<tr><td>Fire safety testing</td><td>ПР РК 64.1.01-97 «Procedure for harmonising regulatory documents on standardization with the State Fire Service»</td></tr>
<tr><td>Metrology</td><td>Law No. 53-II of 07/06/2000 «On Ensuring the Uniformity of Measurements»</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>Products under Decree No. 367 «On Mandatory Confirmation of Conformity of Products in the Republic of Kazakhstan».</li><li>Products not on the Customs Union''s Unified List of products subject to mandatory conformity assessment (confirmation).</li><li>Products not included in the list of conformity assessment objects harmonised by the Customs Union member states.</li></ul><p>Whether it is mandatory or voluntary depends on the product group and the relevant detailed regulations.</p>
</div>
<div class="post-content">
<p>Kazakhstan has no separate fire safety certificate. For products that require fire and explosion safety testing to obtain GOST K certification, a fire safety test report is mandatory and can only be issued by a designated laboratory in Kazakhstan. Main product groups:</p><ul><li>Liquids and gases</li><li>Upholstered furniture and furnishing products</li><li>Building materials, interior finishing materials, insulation materials</li><li>Fire protection and firefighting equipment and products</li><li>Electrical cable products</li><li>Household and similar electrical appliances</li></ul>
</div>
<div class="post-content">
<p>The permit for use (GGTN) remains in force under Article 74 of Law No. 188-V, permitting the use of technologies at hazardous production facilities and of hazardous technical devices. Since Law No. 26-VII of 01/04/2021, no permit is required for:</p><ul><li>Assemblies, parts, tools, components and spare parts within hazardous technical devices;</li><li>Hazardous technical devices that have completed conformity certification.</li></ul><p><a class="cl-more" href="/en/news/kazakhstan-ggtn-giay-phep-su-dung" target="_self">View Details ›</a></p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'kazakhstan' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS의 강점</div><h2>카자흐스탄 인증.<b>CERINS 인증기관과 시험소.</b></h2></div>
<ul><li>알마티 소재 인정 인증기관: Certification &amp; Inspection "CERINS" LLP는 인정 범위 내에서 TR CU 인증서를 발급할 권한을 보유하고 있습니다.</li><li>ISO/IEC 17025 인정을 받은 CERINS 시험소: 카자흐스탄 현지에서 직접 시험과 평가를 수행합니다.</li><li>알마티와 아스타나 네트워크, EAEU 기술규정과 카자흐스탄 국가 관리 요구사항에 정통한 전문가 팀.</li><li>TR CU/EAC, GOST K, 산업안전, 계량 및 기타 분야별 절차를 하나의 창구에서.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS 서비스</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>EAEU 기술규정에 따른 인증 및 적합성 선언 등록으로 카자흐스탄과 EAEU 회원국 내 유통 지원.</p><a class="cl-more" href="/certification/kazakhstan/kazakhstan-trcu" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>TR CU 012/2011에 따른 폭발 위험 환경용 설비 인증.</p><a class="cl-more" href="/certification/kazakhstan/kazakhstan-trcu-ex" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST K</b><p>해당 제품에 대한 카자흐스탄 국가 표준 체계 인증.</p><a class="cl-more" href="/certification/kazakhstan/kazakhstan-gost-k" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>산업안전 심사</b><p>산업안전 관리 대상 설비, 기계, 시설에 대한 안전 평가 및 심사.</p><a class="cl-more" href="/certification/kazakhstan/kazakhstan-ise-k" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>소방안전 인증</b><p>제품 및 설비의 소방안전 요건 적합성 평가 및 인증.</p><a class="cl-more" href="/certification/kazakhstan/kazakhstan-fire-safety-k" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>계량기 형식승인</b><p>카자흐스탄 계량 규정에 따른 계량기 형식승인 및 등록 지원.</p><a class="cl-more" href="/certification/kazakhstan/kazakhstan-metrology-k" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>위생역학 절차</b><p>위생역학 절차 지원(국가등록, 전문가 결론).</p></div>
<div><span class="cl-ico cl-ico-leaf"></span><b>수의 검역 절차</b><p>관리 대상 제품의 수의 검역 절차 지원.</p></div>
<div><span class="cl-ico cl-ico-list"></span><b>법적 요구사항 자문</b><p>제품별 법적 요구사항 및 필요 서류 자문.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>인증 <b>절차</b></h2>
<ol class="cl-arrow">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>요구사항 검토</b><p>적용 기술규정, 표준, 절차 확인.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>서류 준비</b><p>기술문서 및 신청서류 완비.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>시험 및 평가</b><p>ISO/IEC 17025 인정 CERINS 시험소에서의 시험, 검사 및 적합성 평가.</p></li>
<li><span class="cl-ico cl-ico-eac"></span><span class="n">04</span><b>인증</b><p>CERINS 인증기관이 인정 범위 내에서 인증서 발급.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">05</span><b>인증 후 지원</b><p>인증서 사용 및 제품 유통 지원.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">규정</div>
<p class="cl-lead">카자흐스탄은 유라시아경제연합(EAEU) 회원국입니다. EAEU 기술규정 적용 대상 제품은 인증서 또는 적합성 선언 등록을 받으면 모든 회원국에서 유통할 수 있습니다.</p>
<h3>TR CU인가, GOST K인가?</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>EAEU 통합 인증 체계</em><ul><li>관세동맹 통합 적합성 평가 대상 목록에 포함된 제품에 적용됩니다.</li><li>회원국(러시아, 카자흐스탄, 벨라루스, 키르기스스탄, 아르메니아)에서 공통으로 사용하는 하나의 인증서입니다.</li><li>인증서에는 EAC 마크가 표시되며, TR CU, CUTR, EAC는 같은 인증서를 가리킵니다.</li><li>제품군, 용도, 사용 환경, 기술 사양 및 위험도에 따라 CoC와 DoC 2가지 유형으로 나뉩니다.</li></ul></div><div><b>GOST K</b><em>카자흐스탄 국가 기술표준 인증</em><ul><li>TR CU 적용 범위에 아직 포함되지 않은 제품의 수입 통관 시 의무적으로 필요합니다.</li><li>결의 제367호 «카자흐스탄 공화국 내 제품의 의무 적합성 확인에 관하여» 대상 제품에 적용됩니다.</li><li>GOST K CoC – 의무 적합성 인증과 GOST K CoC 자율 인증으로 구성됩니다.</li><li>카자흐스탄 표준화·계량·인증위원회가 승인한 인증기관이 발급합니다.</li></ul></div></div>
<p>다만 제품 종류, 용도, 관리 분야에 따라 인증, 허가, 분야별 서류 등 카자흐스탄 국가 요구사항을 추가로 충족해야 할 수 있습니다. CERINS는 처음부터 이러한 요구사항을 정확히 파악하여 서류 누락을 막고 시장 출시 기간을 단축합니다.</p>
<h3>추가 참고 자료</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>주요 법령</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>GOST K 인증 대상 제품</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-fire"></span>소방안전 시험</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>사용허가(GGTN)</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>분야</th><th>법령</th></tr></thead><tbody>
<tr><td>GOST K</td><td>결의 제367호 «카자흐스탄 공화국 내 제품의 의무 적합성 확인에 관하여»</td></tr>
<tr><td>TR CU Ex</td><td>폭발 위험 환경용 설비의 안전에 관한 TR CU 012/2011</td></tr>
<tr><td>사용허가(GGTN)</td><td>2014년 4월 11일 법률 제188-V호 «민방위에 관하여» 제74조; 2021년 4월 1일 법률 제26-VII호로 개정</td></tr>
<tr><td>소방안전 시험</td><td>ПР РК 64.1.01-97 «국가소방청과의 표준화 규범 문서 조화 절차»</td></tr>
<tr><td>계량</td><td>2000년 6월 7일 법률 제53-II호 «측정의 통일성에 관하여»</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>결의 제367호 «카자흐스탄 공화국 내 제품의 의무 적합성 확인에 관하여» 대상 제품.</li><li>관세동맹 내 적합성 평가(확인) 대상 통합 제품 목록에 포함되지 않은 제품.</li><li>관세동맹 회원국이 합의한 적합성 평가 대상 목록에 포함되지 않은 제품.</li></ul><p>의무 또는 자율 적용 여부는 제품군과 관련 세부 규정에 따라 달라집니다.</p>
</div>
<div class="post-content">
<p>카자흐스탄에는 별도의 소방안전 인증이 없습니다. GOST K 인증을 위해 화재·폭발 안전 시험이 필요한 제품의 경우, 소방안전 시험 보고서는 필수 요건이며 카자흐스탄 내 지정 시험소에서만 발행할 수 있습니다. 주요 제품군:</p><ul><li>액체 및 가스</li><li>소프트 가구 및 기타 가구 제품</li><li>건축 자재, 실내 마감재, 단열재</li><li>소방 설비 및 소방 제품</li><li>전선·케이블 제품</li><li>가정용 및 이와 유사한 전기기기</li></ul>
</div>
<div class="post-content">
<p>사용허가(GGTN)는 법률 제188-V호 제74조에 따라 여전히 유효하며, 위험 생산시설 및 위험 기술설비에서의 기술 사용을 허가합니다. 2021년 4월 1일 법률 제26-VII호부터 다음의 경우에는 허가가 필요하지 않습니다:</p><ul><li>위험 기술설비에 포함된 조립품, 부품, 공구, 구성품, 예비부품;</li><li>적합성 인증 절차를 거친 위험 기술설비.</li></ul><p><a class="cl-more" href="/news/kazakhstan-ggtn-giay-phep-su-dung" target="_self">자세히 보기 ›</a></p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'kazakhstan' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS的优势</div><h2>在哈萨克斯坦认证。<b>由CERINS自有认证机构和实验室完成。</b></h2></div>
<ul><li>位于阿拉木图的认可认证机构：Certification &amp; Inspection "CERINS" LLP有权在认可范围内颁发TR CU证书。</li><li>CERINS实验室通过ISO/IEC 17025认可：可直接在哈萨克斯坦境内自主开展测试和评估。</li><li>在阿拉木图和阿斯塔纳设有网点；专家团队熟悉EAEU技术法规及哈萨克斯坦国家监管要求。</li><li>TR CU/EAC、GOST K、工业安全、计量及其他行业手续一站式办理。</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS服务</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>依据EAEU技术法规进行认证和符合性声明注册，使产品可在哈萨克斯坦及EAEU各成员国流通。</p><a class="cl-more" href="/zh/certification/kazakhstan/kazakhstan-trcu" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>依据 TR CU 012/2011 对爆炸性环境用设备进行认证。</p><a class="cl-more" href="/zh/certification/kazakhstan/kazakhstan-trcu-ex" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST K</b><p>对适用产品依据哈萨克斯坦国家标准体系进行认证。</p><a class="cl-more" href="/zh/certification/kazakhstan/kazakhstan-gost-k" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>工业安全评审</b><p>对受工业安全监管的设备、机械和设施进行评估与安全评审。</p><a class="cl-more" href="/zh/certification/kazakhstan/kazakhstan-ise-k" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>消防安全认证</b><p>对产品和设备进行消防安全要求符合性评估与认证。</p><a class="cl-more" href="/zh/certification/kazakhstan/kazakhstan-fire-safety-k" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>计量器具型式批准</b><p>协助依据哈萨克斯坦计量法规办理计量器具型式批准和注册。</p><a class="cl-more" href="/zh/certification/kazakhstan/kazakhstan-metrology-k" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>卫生防疫手续</b><p>卫生防疫手续（国家注册、专家结论）。</p></div>
<div><span class="cl-ico cl-ico-leaf"></span><b>兽医检疫手续</b><p>受监管产品的兽医检疫手续。</p></div>
<div><span class="cl-ico cl-ico-list"></span><b>法规要求咨询</b><p>针对每类产品的法规要求和文件清单咨询。</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>认证<b>流程</b></h2>
<ol class="cl-arrow">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>需求评估</b><p>确定适用的技术法规、标准和程序。</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>准备文件</b><p>完善技术文件和申请资料。</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>测试与评估</b><p>在通过ISO/IEC 17025认可的CERINS实验室进行测试、检验及合格评定。</p></li>
<li><span class="cl-ico cl-ico-eac"></span><span class="n">04</span><b>认证</b><p>由CERINS认证机构在认可范围内颁发证书。</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">05</span><b>认证后支持</b><p>证书使用与产品流通。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">法规</div>
<p class="cl-lead">哈萨克斯坦是欧亚经济联盟（EAEU）成员国。属于EAEU技术法规范围的产品，在取得证书或完成符合性声明注册后，可在所有成员国流通。</p>
<h3>TR CU还是GOST K？</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>EAEU统一认证体系</em><ul><li>适用于列入关税同盟统一合格评定产品清单的产品。</li><li>一张证书在各成员国通用：俄罗斯、哈萨克斯坦、白俄罗斯、吉尔吉斯斯坦、亚美尼亚。</li><li>证书带有EAC标志；TR CU、CUTR和EAC指的是同一种证书。</li><li>分为CoC和DoC两类，视产品类别、用途、使用环境、技术参数和风险而定。</li></ul></div><div><b>GOST K</b><em>哈萨克斯坦国家技术标准认证</em><ul><li>对于尚不属于TR CU调整范围的产品，进口清关时必须提供。</li><li>适用于第367号政府令《关于哈萨克斯坦共和国产品强制性合格确认》范围内的产品。</li><li>包括GOST K CoC强制性合格认证和GOST K CoC自愿认证。</li><li>由哈萨克斯坦标准化、计量和认证委员会批准的认证机构颁发。</li></ul></div></div>
<p>但根据产品类别、用途和监管领域，企业还可能需要满足哈萨克斯坦的国家要求，如证书、许可或行业文件。CERINS从一开始就准确识别这些要求，避免文件缺失，缩短产品上市时间。</p>
<h3>更多参考</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>主要法律文件</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>须取得GOST K认证的产品</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-fire"></span>消防安全测试</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>使用许可（GGTN）</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>领域</th><th>文件</th></tr></thead><tbody>
<tr><td>GOST K</td><td>第367号政府令《关于哈萨克斯坦共和国产品强制性合格确认》</td></tr>
<tr><td>TR CU Ex</td><td>TR CU 012/2011《爆炸性环境用设备安全》</td></tr>
<tr><td>使用许可（GGTN）</td><td>2014年4月11日第188-V号法律《民防法》第74条；经2021年4月1日第26-VII号法律修订</td></tr>
<tr><td>消防安全测试</td><td>ПР РК 64.1.01-97《标准化规范性文件与国家消防部门协调程序》</td></tr>
<tr><td>计量</td><td>2000年6月7日第53-II号法律《关于保证测量统一》</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>属于第367号政府令《关于哈萨克斯坦共和国产品强制性合格确认》范围内的产品。</li><li>不属于关税同盟须进行合格评定（确认）的产品统一清单的产品。</li><li>不在关税同盟各成员国统一的合格评定对象清单内的产品。</li></ul><p>强制或自愿适用取决于产品类别及相关具体规定。</p>
</div>
<div class="post-content">
<p>哈萨克斯坦没有单独的消防安全认证。对于须进行火灾爆炸安全测试方可取得GOST K证书的产品，消防安全测试报告为强制要求，且只能由哈萨克斯坦指定实验室出具。主要产品类别：</p><ul><li>液体和气体</li><li>软体家具及其他家具产品</li><li>建筑材料、室内装饰材料、隔热材料</li><li>消防设备及产品</li><li>电缆产品</li><li>家用电器及类似电气设备</li></ul>
</div>
<div class="post-content">
<p>根据第188-V号法律第74条，使用许可（GGTN）仍然有效，用于许可在危险生产设施和危险技术设备上使用相关技术。自2021年4月1日第26-VII号法律起，以下情况无需许可：</p><ul><li>危险技术设备中的组件、零件、器具、元器件和备件；</li><li>已通过合格认证程序的危险技术设备。</li></ul><p><a class="cl-more" href="/zh/news/kazakhstan-ggtn-giay-phep-su-dung" target="_self">查看详情 ›</a></p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'kazakhstan' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Почему CERINS</div><h2>Сертификация в Казахстане.<b>Орган по сертификации и испытательная лаборатория CERINS.</b></h2></div>
<ul><li>Аккредитованный орган по сертификации в Алматы: ТОО «Certification &amp; Inspection "CERINS"» уполномочено выдавать сертификаты ТР ТС в пределах области аккредитации.</li><li>Испытательная лаборатория CERINS аккредитована по ISO/IEC 17025: испытания и оценка проводятся непосредственно в Казахстане.</li><li>Офисы в Алматы и Астане; специалисты, хорошо знающие технические регламенты ЕАЭС и национальные требования Казахстана.</li><li>Единый контакт по ТР ТС/EAC, ГОСТ К, промышленной безопасности, метрологии и другим отраслевым процедурам.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Услуги CERINS</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-eac"></span><b>ТР ТС / EAC</b><p>Сертификация и регистрация деклараций о соответствии по техническим регламентам ЕАЭС для обращения в Казахстане и странах ЕАЭС.</p><a class="cl-more" href="/ru/certification/kazakhstan/kazakhstan-trcu" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>ТР ТС Ex</b><p>Сертификация оборудования для взрывоопасных сред по ТР ТС 012/2011.</p><a class="cl-more" href="/ru/certification/kazakhstan/kazakhstan-trcu-ex" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>ГОСТ К</b><p>Сертификация в национальной системе стандартизации Казахстана для соответствующей продукции.</p><a class="cl-more" href="/ru/certification/kazakhstan/kazakhstan-gost-k" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Экспертиза промышленной безопасности</b><p>Оценка безопасности оборудования, машин и объектов, подлежащих надзору в области промышленной безопасности.</p><a class="cl-more" href="/ru/certification/kazakhstan/kazakhstan-ise-k" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>Сертификация пожарной безопасности</b><p>Оценка и сертификация продукции и оборудования на соответствие требованиям пожарной безопасности.</p><a class="cl-more" href="/ru/certification/kazakhstan/kazakhstan-fire-safety-k" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>Утверждение типа средств измерений</b><p>Утверждение типа и внесение средств измерений в реестр по правилам метрологии Казахстана.</p><a class="cl-more" href="/ru/certification/kazakhstan/kazakhstan-metrology-k" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>Санитарно-эпидемиологические процедуры</b><p>Санитарно-эпидемиологические процедуры (государственная регистрация, экспертные заключения).</p></div>
<div><span class="cl-ico cl-ico-leaf"></span><b>Процедуры ветеринарного контроля</b><p>Процедуры ветеринарного контроля для подконтрольной продукции.</p></div>
<div><span class="cl-ico cl-ico-list"></span><b>Консультации по нормативным требованиям</b><p>Консультации по требованиям и перечню документов для каждой продукции.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Процесс <b>сертификации</b></h2>
<ol class="cl-arrow">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Анализ требований</b><p>Определение применимых регламентов, стандартов и процедур.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Подготовка документов</b><p>Техническая документация и заявочные документы.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Испытания и оценка</b><p>Испытания в лаборатории CERINS, аккредитованной по ISO/IEC 17025, инспекция и оценка соответствия.</p></li>
<li><span class="cl-ico cl-ico-eac"></span><span class="n">04</span><b>Сертификация</b><p>Орган по сертификации CERINS выдает сертификат в пределах области аккредитации.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">05</span><b>Поддержка после сертификации</b><p>Использование сертификата и обращение продукции.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Регулирование</div>
<p class="cl-lead">Казахстан является членом Евразийского экономического союза (ЕАЭС). Продукция, подпадающая под технические регламенты ЕАЭС, после получения сертификата или регистрации декларации о соответствии может обращаться во всех государствах-членах.</p>
<h3>ТР ТС или ГОСТ К?</h3>
<div class="cl-duo"><div><b>ТР ТС / EAC</b><em>Единая система сертификации ЕАЭС</em><ul><li>Применяется к продукции, включенной в Единый перечень продукции, подлежащей обязательной оценке соответствия в рамках Таможенного союза.</li><li>Один документ действует во всех государствах-членах: Россия, Казахстан, Беларусь, Кыргызстан, Армения.</li><li>Документ маркируется знаком EAC; ТР ТС, CUTR и EAC — это один и тот же документ.</li><li>Два вида — сертификат соответствия (CoC) и декларация о соответствии (DoC), в зависимости от вида продукции, назначения, условий эксплуатации, технических характеристик и рисков.</li></ul></div><div><b>ГОСТ К</b><em>Сертификация по национальным стандартам Казахстана</em><ul><li>Обязательна для таможенного оформления импорта продукции, на которую еще не распространяются ТР ТС.</li><li>Применяется к продукции, указанной в Постановлении № 367 «Об обязательном подтверждении соответствия продукции в Республике Казахстан».</li><li>Включает сертификат соответствия ГОСТ К (CoC) — обязательное подтверждение соответствия, и добровольный сертификат ГОСТ К.</li><li>Выдается органами по сертификации, одобренными Комитетом технического регулирования и метрологии Казахстана.</li></ul></div></div>
<p>Вместе с тем, в зависимости от вида продукции, назначения и сферы регулирования, могут действовать дополнительные национальные требования Казахстана: сертификаты, разрешения или отраслевые документы. CERINS определяет эти требования с самого начала, исключая нехватку документов и сокращая срок вывода продукции на рынок.</p>
<h3>Дополнительная информация</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Основные нормативные документы</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Продукция, подлежащая сертификации ГОСТ К</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-fire"></span>Испытания на пожарную безопасность</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>Разрешение на применение (ГГТН)</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Область</th><th>Документ</th></tr></thead><tbody>
<tr><td>ГОСТ К</td><td>Постановление № 367 «Об обязательном подтверждении соответствия продукции в Республике Казахстан»</td></tr>
<tr><td>ТР ТС Ex</td><td>ТР ТС 012/2011 «О безопасности оборудования для работы во взрывоопасных средах»</td></tr>
<tr><td>Разрешение на применение (ГГТН)</td><td>Закон № 188-V от 11.04.2014 «О гражданской защите», статья 74; с изменениями, внесенными Законом № 26-VII от 01.04.2021</td></tr>
<tr><td>Испытания на пожарную безопасность</td><td>ПР РК 64.1.01-97 «Порядок согласования нормативных документов по стандартизации с Государственной противопожарной службой»</td></tr>
<tr><td>Метрология</td><td>Закон № 53-II от 07.06.2000 «Об обеспечении единства измерений»</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>Продукция, указанная в Постановлении № 367 «Об обязательном подтверждении соответствия продукции в Республике Казахстан».</li><li>Продукция, не включенная в Единый перечень продукции, подлежащей обязательной оценке (подтверждению) соответствия в рамках Таможенного союза.</li><li>Продукция, не включенная в перечень объектов оценки соответствия, согласованный государствами — членами Таможенного союза.</li></ul><p>Обязательный или добровольный характер зависит от группы продукции и соответствующих детальных требований.</p>
</div>
<div class="post-content">
<p>В Казахстане нет отдельной сертификации пожарной безопасности. Для продукции, подлежащей испытаниям на пожарную безопасность при сертификации ГОСТ К, протокол испытаний на пожарную безопасность обязателен и может быть выдан только уполномоченной лабораторией в Казахстане. Основные группы продукции:</p><ul><li>Жидкости и газы</li><li>Мягкая мебель и предметы интерьера</li><li>Строительные, отделочные и теплоизоляционные материалы</li><li>Пожарно-техническое оборудование и продукция</li><li>Кабельная продукция</li><li>Бытовые и аналогичные электрические приборы</li></ul>
</div>
<div class="post-content">
<p>Разрешение на применение (ГГТН) по-прежнему действует согласно статье 74 Закона № 188-V и дает право применять технологии на опасных производственных объектах и опасные технические устройства. Согласно Закону № 26-VII от 01.04.2021, разрешение не требуется для:</p><ul><li>узлов, деталей, инструментов, комплектующих и запасных частей, входящих в состав опасных технических устройств;</li><li>опасных технических устройств, прошедших процедуру подтверждения соответствия.</li></ul><p><a class="cl-more" href="/ru/news/kazakhstan-ggtn-giay-phep-su-dung" target="_self">Подробнее ›</a></p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'kazakhstan' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Неліктен CERINS</div><h2>Қазақстандағы сертификаттау.<b>CERINS-тің сертификаттау органы мен зертханасы.</b></h2></div>
<ul><li>Алматыдағы аккредиттелген сертификаттау органы: Certification &amp; Inspection "CERINS" LLP аккредиттеу аясы бойынша КО ТР сертификаттарын беруге уәкілетті.</li><li>CERINS зертханасы ISO/IEC 17025 бойынша аккредиттелген: сынақ пен бағалауды тікелей Қазақстанда өз бетімізше жүргіземіз.</li><li>Алматы мен Астанадағы желі; ЕАЭО техникалық регламенттері мен Қазақстанның ұлттық реттеу талаптарын жақсы білетін сарапшылар командасы.</li><li>КО ТР/EAC, ГОСТ К, өнеркәсіптік қауіпсіздік, метрология және басқа да салалық рәсімдер үшін бір байланыс орталығы.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS қызметтері</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-eac"></span><b>КО ТР / EAC</b><p>Қазақстан мен ЕАЭО елдерінде айналым үшін ЕАЭО техникалық регламенттері бойынша сертификаттау және сәйкестік декларацияларын тіркеу.</p><a class="cl-more" href="/kk/certification/kazakhstan/kazakhstan-trcu" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>КО ТР Ex</b><p>TR CU 012/2011 бойынша жарылыс қаупі бар ортада қолданылатын жабдықты сертификаттау.</p><a class="cl-more" href="/kk/certification/kazakhstan/kazakhstan-trcu-ex" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>ГОСТ К</b><p>Қолданылатын өнімдерге Қазақстанның ұлттық стандарттар жүйесі бойынша сертификаттау.</p><a class="cl-more" href="/kk/certification/kazakhstan/kazakhstan-gost-k" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Өнеркәсіптік қауіпсіздік сараптамасы</b><p>Өнеркәсіптік қауіпсіздік бақылауындағы жабдықтарды, машиналарды және нысандарды бағалау мен сараптау.</p><a class="cl-more" href="/kk/certification/kazakhstan/kazakhstan-ise-k" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>Өрт қауіпсіздігі сертификаттауы</b><p>Өнімдер мен жабдықтардың өрт қауіпсіздігі талаптарына сәйкестігін бағалау және сертификаттау.</p><a class="cl-more" href="/kk/certification/kazakhstan/kazakhstan-fire-safety-k" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>Өлшем құралдарының түрін бекіту</b><p>Қазақстанның метрологиялық ережелері бойынша өлшем құралдарының түрін бекіту және тіркеу бойынша қолдау.</p><a class="cl-more" href="/kk/certification/kazakhstan/kazakhstan-metrology-k" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>Санитариялық-эпидемиологиялық рәсімдер</b><p>Санитариялық-эпидемиологиялық рәсімдер (мемлекеттік тіркеу, сараптамалық қорытындылар).</p></div>
<div><span class="cl-ico cl-ico-leaf"></span><b>Ветеринариялық бақылау рәсімдері</b><p>Бақылаудағы өнімге ветеринариялық бақылау рәсімдері.</p></div>
<div><span class="cl-ico cl-ico-list"></span><b>Құқықтық талаптар бойынша кеңес</b><p>Әр өнім бойынша талаптар мен құжаттар тізімі жөнінде кеңес.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Сертификаттау <b>процесі</b></h2>
<ol class="cl-arrow">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Талаптарды талдау</b><p>Қолданылатын регламенттер, стандарттар мен рәсімдерді анықтау.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Құжаттарды дайындау</b><p>Техникалық құжаттама мен өтінім құжаттары.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Сынақ және бағалау</b><p>ISO/IEC 17025 бойынша аккредиттелген CERINS зертханасында сынақ, тексеру және сәйкестікті бағалау.</p></li>
<li><span class="cl-ico cl-ico-eac"></span><span class="n">04</span><b>Сертификаттау</b><p>CERINS сертификаттау органы аккредиттеу аясы бойынша сертификат береді.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">05</span><b>Сертификаттаудан кейінгі қолдау</b><p>Сертификатты пайдалану және өнім айналымы.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Реттеу</div>
<p class="cl-lead">Қазақстан Еуразиялық экономикалық одақтың (ЕАЭО) мүшесі. ЕАЭО техникалық регламенттеріне жататын өнім сертификат алғаннан немесе сәйкестік декларациясы тіркелгеннен кейін барлық мүше мемлекеттерде айналымда бола алады.</p>
<h3>КО ТР ме, әлде ГОСТ К ма?</h3>
<div class="cl-duo"><div><b>КО ТР / EAC</b><em>ЕАЭО-ның бірыңғай сертификаттау жүйесі</em><ul><li>Кеден одағының сәйкестікті бағалаудың бірыңғай тізбесіне енгізілген өнімдерге қолданылады.</li><li>Мүше мемлекеттерде ортақ қолданылатын бір сертификат: Ресей, Қазақстан, Беларусь, Қырғызстан, Армения.</li><li>Сертификат EAC таңбасымен белгіленеді; КО ТР, CUTR және EAC – бір сертификат.</li><li>Өнім түріне, қолдану мақсатына, ортаға, техникалық сипаттамаларға және тәуекелге қарай CoC және DoC деген 2 түрі бар.</li></ul></div><div><b>ГОСТ К</b><em>Қазақстанның ұлттық техникалық стандарттары бойынша сертификаттау</em><ul><li>КО ТР қолданылу аясына әлі кірмейтін өнімдер үшін импорттық кедендік рәсімдеу кезінде міндетті.</li><li>«Қазақстан Республикасында өнімнің сәйкестігін міндетті растау туралы» № 367 қаулыға жататын өнімдерге қолданылады.</li><li>ГОСТ К CoC – міндетті сәйкестік сертификаты және ерікті ГОСТ К CoC түрлерін қамтиды.</li><li>Қазақстанның Стандарттау, метрология және сертификаттау комитеті бекіткен сертификаттау органы береді.</li></ul></div></div>
<p>Алайда өнім түріне, мақсатына және реттеу саласына қарай Қазақстанның қосымша ұлттық талаптары қолданылуы мүмкін: сертификаттар, рұқсаттар немесе салалық құжаттар. CERINS бұл талаптарды басынан бастап анықтап, құжаттардың жетіспеуіне жол бермейді және нарыққа шығу мерзімін қысқартады.</p>
<h3>Қосымша ақпарат</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Негізгі нормативтік құжаттар</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>ГОСТ К сертификаты міндетті өнімдер</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-fire"></span>Өрт қауіпсіздігі сынақтары</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>Қолдануға рұқсат (GGTN)</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Сала</th><th>Құжат</th></tr></thead><tbody>
<tr><td>ГОСТ К</td><td>«Қазақстан Республикасында өнімнің сәйкестігін міндетті растау туралы» № 367 қаулы</td></tr>
<tr><td>КО ТР Ex</td><td>Жарылыс қаупі бар ортада жұмыс істеуге арналған жабдықтың қауіпсіздігі туралы TR CU 012/2011</td></tr>
<tr><td>Қолдануға рұқсат (GGTN)</td><td>2014 жылғы 11 сәуірдегі № 188-V «Азаматтық қорғау туралы» Заң, 74-бап; 2021 жылғы 1 сәуірдегі № 26-VII Заңмен енгізілген өзгерістермен</td></tr>
<tr><td>Өрт қауіпсіздігі сынақтары</td><td>ПР РК 64.1.01-97 «Стандарттау жөніндегі нормативтік құжаттарды Мемлекеттік өртке қарсы қызмет органдарымен келісу тәртібі»</td></tr>
<tr><td>Метрология</td><td>2000 жылғы 7 маусымдағы № 53-II «Өлшем бірлігін қамтамасыз ету туралы» Заң</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>«Қазақстан Республикасында өнімнің сәйкестігін міндетті растау туралы» № 367 қаулыға жататын өнімдер.</li><li>Кеден одағында сәйкестікті міндетті бағалауға (растауға) жататын өнімдердің бірыңғай тізбесіне кірмейтін өнімдер.</li><li>Кеден одағына мүше мемлекеттер келіскен сәйкестікті бағалау объектілерінің тізбесіне кірмейтін өнімдер.</li></ul><p>Міндетті немесе ерікті түрде қолданылуы өнім тобына және тиісті нақты нормативтік талаптарға байланысты.</p>
</div>
<div class="post-content">
<p>Қазақстанда жеке өрт қауіпсіздігі сертификаты жоқ. ГОСТ К сертификатын алу үшін өрт-жарылыс қауіпсіздігі сынағынан өтуі тиіс өнімдер үшін өрт қауіпсіздігі сынағының хаттамасы міндетті талап болып табылады және оны тек Қазақстандағы уәкілетті зертхана ғана бере алады. Негізгі өнім топтары:</p><ul><li>Сұйықтықтар мен газдар</li><li>Жұмсақ жиһаз және интерьер бұйымдары</li><li>Құрылыс материалдары, интерьерді әрлеу материалдары, жылу оқшаулағыш материалдар</li><li>Өртке қарсы жабдықтар мен бұйымдар</li><li>Кабель өнімдері</li><li>Тұрмыстық электр аспаптары және соларға ұқсас электр аспаптары</li></ul>
</div>
<div class="post-content">
<p>Қолдануға рұқсат (GGTN) № 188-V Заңның 74-бабы бойынша әлі де күшінде және қауіпті өндірістік объектілерде технологияларды және қауіпті техникалық құрылғыларды қолдануға рұқсат береді. 2021 жылғы 1 сәуірдегі № 26-VII Заңнан бастап мына жағдайларда рұқсат қажет емес:</p><ul><li>Қауіпті техникалық құрылғылардың құрамына кіретін тораптар, бөлшектер, құралдар, құрамдас бөліктер мен қосалқы бөлшектер;</li><li>Сәйкестікті растау рәсімінен өткен қауіпті техникалық құрылғылар.</li></ul><p><a class="cl-more" href="/kk/news/kazakhstan-ggtn-giay-phep-su-dung" target="_self">Толығырақ ›</a></p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'kazakhstan' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINSが選ばれる理由</div><h2>カザフスタンでの認証。<b>CERINSの認証機関と試験所。</b></h2></div>
<ul><li>アルマトイの認定認証機関：Certification &amp; Inspection "CERINS" LLPは、認定範囲内でTR CU証明書を発行する権限を有しています。</li><li>ISO/IEC 17025認定のCERINS試験所：カザフスタン国内で試験・評価を自ら実施します。</li><li>アルマトイとアスタナの拠点網。EAEU技術規則とカザフスタンの国家規制要件に精通した専門家チーム。</li><li>TR CU/EAC、GOST K、産業安全、計量、その他の分野別手続きに一つの窓口で対応。</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINSのサービス</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-eac"></span><b>TR CU / EAC</b><p>EAEU技術規則に基づく認証と適合宣言の登録により、カザフスタンおよびEAEU加盟国での流通を可能にします。</p><a class="cl-more" href="/ja/certification/kazakhstan/kazakhstan-trcu" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-ex"></span><b>TR CU Ex</b><p>TR CU 012/2011に基づく爆発性雰囲気で使用する機器の認証。</p><a class="cl-more" href="/ja/certification/kazakhstan/kazakhstan-trcu-ex" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>GOST K</b><p>対象製品に対するカザフスタン国家規格体系の認証。</p><a class="cl-more" href="/ja/certification/kazakhstan/kazakhstan-gost-k" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-factory"></span><b>産業安全審査</b><p>産業安全規制の対象となる設備、機械、施設の安全評価と審査。</p><a class="cl-more" href="/ja/certification/kazakhstan/kazakhstan-ise-k" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-fire"></span><b>消防安全認証</b><p>製品・設備の消防安全要件への適合性評価と認証。</p><a class="cl-more" href="/ja/certification/kazakhstan/kazakhstan-fire-safety-k" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-gauge"></span><b>計量器の型式承認</b><p>カザフスタンの計量規則に基づく計量器の型式承認と登録を支援します。</p><a class="cl-more" href="/ja/certification/kazakhstan/kazakhstan-metrology-k" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-drop"></span><b>衛生疫学手続き</b><p>衛生疫学手続き（国家登録、専門家所見）の支援。</p></div>
<div><span class="cl-ico cl-ico-leaf"></span><b>獣医検疫手続き</b><p>規制対象製品の獣医検疫手続きの支援。</p></div>
<div><span class="cl-ico cl-ico-list"></span><b>法的要求事項コンサルティング</b><p>製品ごとの法的要求事項と必要書類に関する助言。</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>認証<b>プロセス</b></h2>
<ol class="cl-arrow">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>要求事項の確認</b><p>適用される技術規則・規格・手続きの特定。</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>書類準備</b><p>技術文書・申請書類の整備。</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>試験・評価</b><p>ISO/IEC 17025認定のCERINS試験所での試験、検査、適合性評価。</p></li>
<li><span class="cl-ico cl-ico-eac"></span><span class="n">04</span><b>認証</b><p>CERINSの認証機関が認定範囲内で証明書を発行。</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">05</span><b>認証後のサポート</b><p>証明書の活用と製品流通。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">規制</div>
<p class="cl-lead">カザフスタンはユーラシア経済連合（EAEU）の加盟国です。EAEU技術規則の対象製品は、証明書の取得または適合宣言の登録により、すべての加盟国で流通できます。</p>
<h3>TR CUかGOST Kか？</h3>
<div class="cl-duo"><div><b>TR CU / EAC</b><em>EAEUの統一認証制度</em><ul><li>関税同盟の統一適合性評価対象製品リストに含まれる製品に適用されます。</li><li>一つの証明書を加盟国（ロシア、カザフスタン、ベラルーシ、キルギス、アルメニア）で共通に使用できます。</li><li>証明書にはEACマークが付されます。TR CU、CUTR、EACは同一の証明書です。</li><li>製品群、用途、使用環境、技術仕様、リスクに応じて、CoCとDoCの2種類があります。</li></ul></div><div><b>GOST K</b><em>カザフスタンの国家技術規格認証</em><ul><li>TR CUの対象外製品の輸入通関手続きに必須です。</li><li>政令第367号«カザフスタン共和国における製品の強制適合確認について»の対象製品に適用されます。</li><li>GOST K CoC（強制適合認証）と任意GOST K CoCがあります。</li><li>カザフスタン技術規制・計量委員会が承認した認証機関が発行します。</li></ul></div></div>
<p>ただし、製品の種類、用途、規制分野によっては、証明書、許可、分野別書類など、カザフスタン独自の要求事項を追加で満たす必要があります。CERINSは最初の段階でこれらを正確に特定し、書類の不備を防ぎ、市場投入までの期間を短縮します。</p>
<h3>参考情報</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>主な法令</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>GOST K認証が必要な製品</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-fire"></span>消防安全試験</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>使用許可（GGTN）</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>分野</th><th>文書</th></tr></thead><tbody>
<tr><td>GOST K</td><td>政令第367号«カザフスタン共和国における製品の強制適合確認について»</td></tr>
<tr><td>TR CU Ex</td><td>爆発性雰囲気で使用する機器の安全性に関するTR CU 012/2011</td></tr>
<tr><td>使用許可（GGTN）</td><td>法律第188-V号（2014年4月11日）«民間防衛について»第74条；法律第26-VII号（2021年4月1日）により改正</td></tr>
<tr><td>消防安全試験</td><td>ПР РК 64.1.01-97«国家消防機関との標準化規範文書の調整手順»</td></tr>
<tr><td>計量</td><td>法律第53-II号（2000年6月7日）«測定の統一性の確保について»</td></tr>
</tbody></table>
</div>
<div class="post-content">
<ul><li>政令第367号«カザフスタン共和国における製品の強制適合確認について»の対象製品。</li><li>関税同盟の適合性評価（確認）対象製品統一リストに含まれない製品。</li><li>関税同盟加盟国が統一した適合性評価対象リストに含まれない製品。</li></ul><p>強制か任意かは、製品群と関連する詳細規定によって異なります。</p>
</div>
<div class="post-content">
<p>カザフスタンには独立した消防安全認証はありません。GOST K認証の取得に火災安全試験が必要な製品については、消防安全試験報告書が必須であり、カザフスタン国内の指定試験所のみが発行できます。主な製品群：</p><ul><li>液体および気体</li><li>布張り家具およびインテリア製品</li><li>建築材料、内装仕上げ材、断熱材</li><li>消防設備および消防製品</li><li>電線・ケーブル製品</li><li>家庭用電気機器および類似の電気機器</li></ul>
</div>
<div class="post-content">
<p>使用許可（GGTN）は法律第188-V号第74条に基づき引き続き有効で、危険生産施設および危険技術機器での技術の使用を認めるものです。法律第26-VII号（2021年4月1日）以降、次のものには許可は不要です：</p><ul><li>危険技術機器に組み込まれるユニット、部品、器具、構成部品、スペアパーツ；</li><li>適合認証手続きを経た危険技術機器。</li></ul><p><a class="cl-more" href="/ja/news/kazakhstan-ggtn-giay-phep-su-dung" target="_self">詳しく見る ›</a></p>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'kazakhstan' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ja';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Why CERINS</div><h2>Certification in China.<b>A clear CCC roadmap.</b></h2></div>
<ul><li>CERINS'' Shanghai office supports companies directly in China.</li><li>Getting it right from the start: whether the product is in the CCC catalogue, and whether third-party certification or self-declaration applies.</li><li>Documentation guidance, sample and factory audit preparation, and follow-up until the certificate is issued.</li><li>CERINS provides consulting; CCC certificates are issued by designated certification bodies in China.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS Services</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-shield"></span><b>CCC Certification Consulting</b><p>Product review against the CCC catalogue, documentation guidance, type testing and factory audit preparation.</p><a class="cl-more" href="/en/certification/china/ccc" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-test"></span><b>Type Testing Preparation</b><p>Guidance on selecting representative samples and working with designated laboratories.</p></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Factory Audit Preparation</b><p>Review of the factory''s quality assurance system before the audit.</p></div>
<div><span class="cl-ico cl-ico-folder"></span><b>Certificate Maintenance And Renewal</b><p>Support with periodic post-certification surveillance and certificate renewal.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Consulting <b>Process</b></h2>
<ol class="cl-stairs">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Product Review</b><p>Check whether the product is in the CCC catalogue.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Documentation Guidance</b><p>Document list and how to prepare it.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Testing And Factory Audit Preparation</b><p>Samples, laboratories and factory audit.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>Support Until Certification</b><p>Follow-up until the certificate is issued.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Regulations</div>
<p class="cl-lead">CCC (China Compulsory Certification) is China''s mandatory product certification system. Products in the CCC catalogue must be certified before being imported, sold or used in China. Regulators: the State Administration for Market Regulation (SAMR) and the Certification and Accreditation Administration (CNCA).</p>
<h3>Third-Party Certification Or Self-Declaration?</h3>
<div class="cl-duo"><div><b>Third-party certification</b><em>Issued by a designated certification body</em><ul><li>Type testing at a designated laboratory.</li><li>Factory audit (where applicable).</li><li>CCC certificate issued and CCC mark applied as required.</li><li>Periodic surveillance after issue.</li></ul></div><div><b>Self-declaration</b><em>Applies to certain products in the CCC catalogue</em><ul><li>SAMR Announcement No. 44/2019 moved 17 product types in the catalogue from third-party certification to self-declaration.</li><li>The company reports conformity information in the self-declaration reporting system and applies the mark before the product leaves the factory, is sold or imported.</li><li>The declaration generated by the system is treated as equivalent to a CCC certificate and is subject to the same subsequent surveillance requirements.</li><li>Type testing at a laboratory of choice (programme A) or a designated laboratory (programme B).</li></ul></div></div>
<h3>Further Reference</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Key legal documents</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Products covered</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-folder"></span>Validity and renewal</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-shield"></span>CCC mark</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Document</th><th>Key content</th></tr></thead><tbody>
<tr><td>Provisions on the Administration of Compulsory Product Certification (强制性产品认证管理规定)<br>Order No. 117/2009, amended by SAMR Order No. 61/2022</td><td>Legal framework of the CCC system: catalogue, certification procedures, certificates and marks, surveillance.</td></tr>
<tr><td>SAMR Announcement No. 44/2019</td><td>Adjusts the CCC catalogue and implementation requirements; moves 17 product types to self-declaration.</td></tr>
<tr><td>CNCA Announcement No. 26/2019</td><td>CCC implementation rules – self-declaration (CNCA-00C-008:2019); acceptance of certificates and CB reports under the IECEE-CB scheme.</td></tr>
<tr><td>CNCA Announcement No. 26/2023</td><td>Strengthens laboratories'' responsibility for testing quality under self-declaration.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>CCC does not apply to all products, only to product groups designated by the Chinese Government. Main groups include:</p><ul><li>Electrical and electronic equipment and household appliances</li><li>Wires and cables</li><li>Motor vehicles and auto parts</li><li>Electrical and electronic safety-related components</li><li>Certain machinery, equipment and protective gear</li></ul><p>Whether a product requires certification depends on its type, specifications and current Chinese regulations.</p>
</div>
<div class="post-content">
<ul><li>A CCC certificate is valid for 5 years.</li><li>To continue using it, the certification applicant must apply for renewal within 90 days before the certificate expires.</li><li>If no renewal is applied for, the certification body cancels the certificate and announces it publicly.</li><li>The certificate shows a website address and phone number for checking its validity status after the annual inspection.</li></ul>
</div>
<div class="post-content">
<ul><li>Official name: China Compulsory Certification.</li><li>Certification mark: the CCC mark (3C mark).</li><li>Products bear the CCC mark after completing the required conformity assessment procedure.</li><li>Purpose: ensuring product safety, protecting consumers and complying with Chinese regulations.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'china' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS의 강점</div><h2>중국 인증.<b>명확한 CCC 로드맵.</b></h2></div>
<ul><li>CERINS 상하이 사무소가 중국 현지에서 기업을 직접 지원합니다.</li><li>처음부터 정확하게 판단: 제품의 CCC 목록 해당 여부와 제3자 인증 또는 자기선언 적용 여부를 확인합니다.</li><li>서류 안내, 시료 준비 및 공장심사 준비, 인증서 발급까지 진행 관리.</li><li>CERINS는 자문을 제공하며, CCC 인증서는 중국 내 지정 인증기관이 발급합니다.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS 서비스</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-shield"></span><b>CCC 인증 자문</b><p>CCC 목록에 따른 제품 검토, 서류 안내, 형식시험 및 공장심사 준비.</p><a class="cl-more" href="/certification/china/ccc" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-test"></span><b>형식시험 준비</b><p>대표 시료 선정 안내 및 지정 시험소와의 업무 협조.</p></div>
<div><span class="cl-ico cl-ico-factory"></span><b>공장심사 준비</b><p>심사 전 공장 품질보증체계 검토.</p></div>
<div><span class="cl-ico cl-ico-folder"></span><b>인증서 유지 및 갱신</b><p>인증 후 정기 사후관리 및 인증서 갱신 절차 지원.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>컨설팅 <b>절차</b></h2>
<ol class="cl-stairs">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>제품 검토</b><p>CCC 목록 해당 여부 확인.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>서류 안내</b><p>필요 서류 목록 및 준비 방법.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>시험 및 공장심사 준비</b><p>시료, 시험소, 공장심사.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>인증 취득까지 지원</b><p>인증서 발급까지 진행 관리.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">규정</div>
<p class="cl-lead">CCC(China Compulsory Certification)는 중국의 강제성 제품 인증 제도입니다. CCC 목록에 포함된 제품은 중국에서 수입, 판매 또는 사용하기 전에 인증을 받아야 합니다. 관리기관: 국가시장감독관리총국(SAMR) 및 국가인증인가감독관리위원회(CNCA).</p>
<h3>제3자 인증인가, 자기선언인가?</h3>
<div class="cl-duo"><div><b>제3자 인증</b><em>지정 인증기관이 발급</em><ul><li>지정 시험소에서 형식시험 실시.</li><li>공장심사(해당 시).</li><li>CCC 인증서 발급 및 규정에 따른 CCC 마크 부착.</li><li>인증 후 정기 사후관리 실시.</li></ul></div><div><b>자기선언</b><em>CCC 목록 내 일부 제품에 적용</em><ul><li>SAMR 공고 제44/2019호에 따라 목록 내 17개 제품군이 제3자 인증에서 자기선언으로 전환되었습니다.</li><li>기업은 자기선언 보고 시스템에 적합성 정보를 보고하고, 출고, 판매 또는 수입 전에 마크를 부착합니다.</li><li>시스템에서 생성된 선언서는 CCC 인증서를 보유한 것으로 간주되며, 이후 동일한 사후관리 요건이 적용됩니다.</li><li>자체 선택 시험소(방식 A) 또는 지정 시험소(방식 B)에서 대표 시료 형식시험 실시.</li></ul></div></div>
<h3>추가 참고 자료</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>주요 법령</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>적용 대상 제품</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-folder"></span>유효기간 및 갱신</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-shield"></span>CCC 마크</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>법령</th><th>주요 내용</th></tr></thead><tbody>
<tr><td>강제성 제품 인증 관리 규정(强制性产品认证管理规定)<br>령 제117/2009호, SAMR 령 제61/2022호로 개정</td><td>CCC 제도의 법적 체계: 목록, 인증 절차, 인증서 및 마크, 사후관리.</td></tr>
<tr><td>SAMR 공고 제44/2019호</td><td>CCC 목록 및 시행 요건 조정, 17개 제품군을 자기선언 방식으로 전환.</td></tr>
<tr><td>CNCA 공고 제26/2019호</td><td>CCC 자기선언 실시규칙(CNCA-00C-008:2019), IECEE-CB 체계에 따른 인증서 및 CB 보고서 수용.</td></tr>
<tr><td>CNCA 공고 제26/2023호</td><td>자기선언 방식에서 시험소의 시험 품질 책임 강화.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>CCC는 모든 제품에 적용되는 것이 아니라 중국 정부가 지정한 품목에만 적용됩니다. 주요 품목:</p><ul><li>전기·전자기기 및 가전제품</li><li>전선 및 케이블</li><li>자동차 및 자동차 부품</li><li>전기·전자 안전 관련 부품</li><li>일부 기계, 설비 및 보호구</li></ul><p>인증 대상 여부는 제품 종류, 사양 및 중국의 현행 규정에 따라 달라집니다.</p>
</div>
<div class="post-content">
<ul><li>CCC 인증서의 유효기간은 5년입니다.</li><li>계속 사용하려면 인증 위탁자가 인증서 만료 전 90일 이내에 갱신을 신청해야 합니다.</li><li>갱신을 신청하지 않으면 인증기관이 인증서를 취소하고 이를 공개합니다.</li><li>인증서에는 연간 점검 후 유효 상태를 조회할 수 있는 웹사이트 주소와 전화번호가 기재되어 있습니다.</li></ul>
</div>
<div class="post-content">
<ul><li>정식 명칭: China Compulsory Certification – 중국 강제성 제품 인증.</li><li>인증 마크: CCC 마크(3C 마크).</li><li>규정에 따른 적합성 평가 절차를 완료한 후 제품에 CCC 마크를 부착합니다.</li><li>목적: 제품 안전 보장, 소비자 보호 및 중국 규정 준수.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'china' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS的优势</div><h2>在中国认证。<b>CCC路径清晰。</b></h2></div>
<ul><li>CERINS上海办事处在中国当地直接为企业提供支持。</li><li>从一开始准确判断：产品是否列入CCC目录，适用第三方认证还是自我声明。</li><li>指导文件准备、样品准备和工厂检查，跟进直至取得证书。</li><li>CERINS提供咨询；CCC证书由中国指定认证机构颁发。</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS服务</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-shield"></span><b>CCC认证咨询</b><p>按CCC目录审查产品，指导文件准备、型式试验及工厂检查准备。</p><a class="cl-more" href="/zh/certification/china/ccc" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-test"></span><b>样品测试准备</b><p>指导选取典型样品，并与指定实验室对接。</p></div>
<div><span class="cl-ico cl-ico-factory"></span><b>工厂检查准备</b><p>在工厂检查前审查工厂质量保证体系。</p></div>
<div><span class="cl-ico cl-ico-folder"></span><b>证书维护与延续</b><p>协助认证后的定期监督及证书延续手续。</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>咨询<b>流程</b></h2>
<ol class="cl-stairs">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>产品审查</b><p>确定产品是否列入CCC目录。</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>文件指导</b><p>文件清单及准备方法。</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>测试与工厂审核准备</b><p>样品、实验室与工厂审核。</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>全程协助至取得证书</b><p>跟进直至证书颁发。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">法规</div>
<p class="cl-lead">CCC（China Compulsory Certification，中国强制性产品认证）是中国的强制性产品认证制度。列入CCC目录的产品在进口、销售或使用前必须取得认证。主管机关：国家市场监督管理总局（SAMR）和国家认证认可监督管理委员会（CNCA）。</p>
<h3>第三方认证还是自我声明？</h3>
<div class="cl-duo"><div><b>第三方认证</b><em>由指定认证机构颁发</em><ul><li>在指定实验室进行样品测试。</li><li>工厂检查（如适用）。</li><li>颁发CCC证书并按规定加施CCC标志。</li><li>获证后进行定期监督。</li></ul></div><div><b>自我声明</b><em>适用于CCC目录中的部分产品</em><ul><li>市场监管总局2019年第44号公告将目录中17类产品由第三方认证转为自我声明。</li><li>企业在自我声明符合性信息报送系统中报送符合性信息，并在出厂、销售或进口前加施标志。</li><li>系统生成的声明视同取得CCC证书，并须接受同样的后续监督要求。</li><li>典型样品在自选实验室（程序A）或指定实验室（程序B）进行测试。</li></ul></div></div>
<h3>更多参考</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>主要法律文件</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>适用产品</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-folder"></span>有效期与延续</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-shield"></span>CCC标志</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>文件</th><th>主要内容</th></tr></thead><tbody>
<tr><td>《强制性产品认证管理规定》<br>国家质检总局令第117号（2009年），2022年市场监管总局令第61号修订</td><td>CCC制度的法律框架：目录、认证程序、证书与标志、监督管理。</td></tr>
<tr><td>市场监管总局2019年第44号公告</td><td>调整CCC目录及实施要求；将17类产品转为自我声明方式。</td></tr>
<tr><td>认监委2019年第26号公告</td><td>强制性产品认证实施规则——自我声明（CNCA-00C-008:2019）；采信IECEE-CB体系下的证书和CB报告。</td></tr>
<tr><td>国家认监委2023年第26号公告</td><td>强化自我声明方式下实验室的检测质量责任。</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>CCC并不适用于所有产品，只适用于中国政府指定的产品类别。主要类别包括：</p><ul><li>电气、电子设备及家用电器</li><li>电线电缆</li><li>汽车及汽车零部件</li><li>与电气、电子安全相关的元器件</li><li>部分机械、设备及防护用品</li></ul><p>产品是否属于认证范围，取决于产品类别、技术参数及中国现行规定。</p>
</div>
<div class="post-content">
<ul><li>CCC证书有效期为5年。</li><li>如需继续使用，认证委托人须在证书到期前90天内申请延续。</li><li>未申请延续的，认证机构将注销证书并予以公布。</li><li>证书上载明网址和电话，可查询年度监督后的有效状态。</li></ul>
</div>
<div class="post-content">
<ul><li>正式名称：China Compulsory Certification——中国强制性产品认证。</li><li>认证标志：CCC标志（3C标志）。</li><li>产品按规定完成合格评定程序后加施CCC标志。</li><li>目的：保障产品安全，保护消费者，并符合中国法规要求。</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'china' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Почему CERINS</div><h2>Сертификация в Китае.<b>Понятный путь к CCC.</b></h2></div>
<ul><li>Офис CERINS в Шанхае поддерживает компании непосредственно в Китае.</li><li>Верное решение с самого начала: входит ли продукция в перечень CCC и применяется ли сертификация третьей стороной или самодекларирование.</li><li>Подготовка документов, образцов и аудита производства, сопровождение до получения сертификата.</li><li>CERINS консультирует; сертификат CCC выдает назначенный орган по сертификации в Китае.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Услуги CERINS</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-shield"></span><b>Консультации по сертификации CCC</b><p>Проверка продукции по перечню CCC, документы, испытания образцов и подготовка к аудиту производства.</p><a class="cl-more" href="/ru/certification/china/ccc" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-test"></span><b>Подготовка к испытаниям образцов</b><p>Помощь в выборе типовых образцов и взаимодействие с назначенной лабораторией.</p></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Подготовка к аудиту производства</b><p>Проверка системы обеспечения качества на заводе до аудита.</p></div>
<div><span class="cl-ico cl-ico-folder"></span><b>Поддержание и продление сертификата</b><p>Сопровождение периодического инспекционного контроля после сертификации и процедуры продления сертификата.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Процесс <b>консультирования</b></h2>
<ol class="cl-stairs">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Анализ продукции</b><p>Определение, входит ли продукция в перечень CCC.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Подготовка документов</b><p>Перечень документов и порядок подготовки.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Подготовка к испытаниям и аудиту производства</b><p>Образцы, лаборатории, аудит производства.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>Сопровождение до получения сертификата</b><p>Контроль процесса до выдачи сертификата.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Регулирование</div>
<p class="cl-lead">CCC (China Compulsory Certification) — система обязательной сертификации продукции в Китае. Продукция из перечня CCC должна быть сертифицирована до ввоза, продажи или использования в Китае. Регулирующие органы: Государственное управление по регулированию рынка (SAMR) и Комиссия по сертификации и аккредитации (CNCA).</p>
<h3>Сертификация третьей стороной или самодекларирование?</h3>
<div class="cl-duo"><div><b>Сертификация третьей стороной</b><em>Выдается назначенным органом по сертификации</em><ul><li>Испытания образцов в назначенной лаборатории.</li><li>Аудит производства (если применимо).</li><li>Выдача сертификата CCC и нанесение знака CCC в установленном порядке.</li><li>После выдачи — периодический инспекционный контроль.</li></ul></div><div><b>Самодекларирование</b><em>Применяется к отдельной продукции из перечня CCC</em><ul><li>Объявление SAMR № 44/2019 перевело 17 видов продукции из перечня с сертификации третьей стороной на самодекларирование.</li><li>Предприятие вносит сведения о соответствии в систему самодекларирования и наносит знак до отгрузки с завода, продажи или ввоза.</li><li>Декларация, сформированная системой, приравнивается к сертификату CCC и подлежит тем же требованиям последующего контроля.</li><li>Испытания типовых образцов в лаборатории по выбору заявителя (схема A) или в назначенной лаборатории (схема B).</li></ul></div></div>
<h3>Дополнительная информация</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Основные нормативные документы</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Продукция, подлежащая сертификации</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-folder"></span>Срок действия и продление</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-shield"></span>Знак CCC</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Документ</th><th>Основное содержание</th></tr></thead><tbody>
<tr><td>Положение об управлении обязательной сертификацией продукции (强制性产品认证管理规定)<br>Приказ № 117/2009, с изменениями по Приказу SAMR № 61/2022</td><td>Правовая основа системы CCC: перечень, процедуры сертификации, сертификат и знак, контроль.</td></tr>
<tr><td>Объявление SAMR № 44/2019</td><td>Корректировка перечня и требований к CCC; перевод 17 видов продукции на самодекларирование.</td></tr>
<tr><td>Объявление CNCA № 26/2019</td><td>Правила CCC — самодекларирование (CNCA-00C-008:2019); признание сертификатов и протоколов CB по схеме IECEE-CB.</td></tr>
<tr><td>Объявление CNCA № 26/2023</td><td>Усиление ответственности лабораторий за качество испытаний при самодекларировании.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>CCC распространяется не на всю продукцию, а только на группы товаров, определенные правительством Китая. Основные группы:</p><ul><li>Электрическое и электронное оборудование, бытовая техника</li><li>Провода и кабели</li><li>Автомобили и автокомпоненты</li><li>Компоненты, влияющие на электрическую и электронную безопасность</li><li>Отдельные виды машин, оборудования и средств защиты</li></ul><p>Подпадает ли продукция под сертификацию, зависит от ее вида, характеристик и действующих правил Китая.</p>
</div>
<div class="post-content">
<ul><li>Сертификат CCC действует 5 лет.</li><li>Для дальнейшего использования заявитель должен подать заявку на продление в течение 90 дней до истечения срока действия сертификата.</li><li>Если заявка на продление не подана, орган по сертификации аннулирует сертификат и публикует об этом информацию.</li><li>В сертификате указаны адрес сайта и номер телефона для проверки его статуса после ежегодной инспекции.</li></ul>
</div>
<div class="post-content">
<ul><li>Официальное название: China Compulsory Certification — обязательная сертификация продукции Китая.</li><li>Знак соответствия: знак CCC (знак 3C).</li><li>Знак CCC наносится на продукцию после завершения процедуры оценки соответствия в установленном порядке.</li><li>Цель: обеспечение безопасности продукции, защита потребителей и соблюдение требований Китая.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'china' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Неліктен CERINS</div><h2>Қытайдағы сертификаттау.<b>CCC бойынша нақты жол картасы.</b></h2></div>
<ul><li>CERINS-тің Шанхайдағы кеңсесі кәсіпорындарға тікелей Қытайда қолдау көрсетеді.</li><li>Басынан бастап дұрыс анықтау: өнім CCC тізіміне кіре ме, үшінші тараптың сертификаттауы қолданыла ма, әлде өзін-өзі декларациялау ма.</li><li>Құжаттар бойынша нұсқаулық, үлгілер мен өндіріс аудитіне дайындық, сертификат алғанға дейін құжаттарды бақылау.</li><li>CERINS кеңес береді; CCC сертификатын Қытайдағы тағайындалған сертификаттау органы береді.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS қызметтері</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-shield"></span><b>CCC сертификаттау бойынша кеңес</b><p>Өнімді CCC тізімі бойынша тексеру, құжаттар, үлгілерді сынау және өндіріс аудитіне дайындық.</p><a class="cl-more" href="/kk/certification/china/ccc" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-test"></span><b>Үлгілерді сынауға дайындау</b><p>Типтік үлгілерді таңдау және тағайындалған зертханамен жұмыс істеу бойынша нұсқаулық.</p></div>
<div><span class="cl-ico cl-ico-factory"></span><b>Өндіріс аудитіне дайындық</b><p>Аудит алдында зауыттың сапаны қамтамасыз ету жүйесін тексеру.</p></div>
<div><span class="cl-ico cl-ico-folder"></span><b>Сертификатты қолдау және ұзарту</b><p>Сертификаттаудан кейінгі мерзімді инспекциялық бақылау мен сертификатты ұзарту рәсімдеріне қолдау.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Кеңес беру <b>процесі</b></h2>
<ol class="cl-stairs">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Өнімді талдау</b><p>Өнімнің CCC тізіміне кіретінін анықтау.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Құжаттар бойынша нұсқаулық</b><p>Құжаттар тізімі және дайындау тәртібі.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Сынақ пен өндірісті аудитке дайындау</b><p>Үлгілер, зертханалар, өндіріс аудиті.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>Сертификат алғанға дейін сүйемелдеу</b><p>Сертификат берілгенге дейін бақылау.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Реттеу</div>
<p class="cl-lead">CCC (China Compulsory Certification) – Қытайдың өнімді міндетті сертификаттау жүйесі. CCC тізіміне енгізілген өнім Қытайға әкелінгенге, сатылғанға немесе пайдаланылғанға дейін сертификатқа ие болуы тиіс. Реттеуші органдар: Нарықты реттеу жөніндегі мемлекеттік бас басқарма (SAMR) және Сертификаттау мен аккредиттеуді бақылау комитеті (CNCA).</p>
<h3>Үшінші тараптың сертификаттауы ма, әлде өзін-өзі декларациялау ма?</h3>
<div class="cl-duo"><div><b>Үшінші тараптың сертификаттауы</b><em>Тағайындалған сертификаттау органы береді</em><ul><li>Тағайындалған зертханада үлгілерді сынау.</li><li>Өндіріс аудиті (қолданылатын болса).</li><li>CCC сертификатын беру және талаптарға сәйкес CCC таңбасын қою.</li><li>Сертификат берілгеннен кейін мерзімді инспекциялық бақылау жүргізіледі.</li></ul></div><div><b>Өзін-өзі декларациялау</b><em>CCC тізіміндегі кейбір өнімдерге қолданылады</em><ul><li>SAMR-дің 2019 жылғы № 44 хабарламасы тізімдегі 17 өнім түрін үшінші тараптың сертификаттауынан өзін-өзі декларациялауға ауыстырды.</li><li>Кәсіпорын сәйкестік туралы ақпаратты өзін-өзі декларациялау жүйесінде тіркеп, өнімді зауыттан шығарғанға, сатқанға немесе әкелгенге дейін таңба қояды.</li><li>Жүйе жасаған декларация CCC сертификатына теңестіріледі және кейінгі бақылау талаптары оған да бірдей қолданылады.</li><li>Типтік үлгілерді өз таңдауыңыз бойынша зертханада (А бағдарламасы) немесе тағайындалған зертханада (B бағдарламасы) сынау.</li></ul></div></div>
<h3>Қосымша ақпарат</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Негізгі нормативтік құжаттар</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Қамтылатын өнімдер</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-folder"></span>Қолданылу мерзімі және ұзарту</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-shield"></span>CCC таңбасы</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Құжат</th><th>Негізгі мазмұны</th></tr></thead><tbody>
<tr><td>Өнімді міндетті сертификаттауды басқару ережесі (强制性产品认证管理规定)<br>2009 жылғы № 117 бұйрық, SAMR-дің 2022 жылғы № 61 бұйрығымен енгізілген өзгерістермен</td><td>CCC жүйесінің құқықтық негізі: тізім, сертификаттау рәсімдері, сертификат пен таңба, бақылау.</td></tr>
<tr><td>SAMR-дің 2019 жылғы № 44 хабарламасы</td><td>CCC тізімі мен оны жүзеге асыру талаптарын түзету; 17 өнім түрін өзін-өзі декларациялау тәсіліне ауыстыру.</td></tr>
<tr><td>CNCA-ның 2019 жылғы № 26 хабарламасы</td><td>CCC – өзін-өзі декларациялауды жүзеге асыру ережелері (CNCA-00C-008:2019); IECEE-CB жүйесі бойынша сертификаттар мен CB хаттамаларын тану.</td></tr>
<tr><td>CNCA-ның 2023 жылғы № 26 хабарламасы</td><td>Өзін-өзі декларациялау тәсілінде зертханалардың сынақ сапасы үшін жауапкершілігін күшейту.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>CCC барлық өнімге емес, тек Қытай Үкіметі белгілеген тауар топтарына қолданылады. Негізгі топтар:</p><ul><li>Электр, электрондық жабдықтар және тұрмыстық техника</li><li>Электр сымдары мен кабельдер</li><li>Автомобильдер және автомобиль бөлшектері</li><li>Электр және электрондық қауіпсіздікке қатысты құрамдас бөліктер</li><li>Кейбір машиналар, жабдықтар және қорғаныс құралдары</li></ul><p>Өнімнің сертификаттауға жататын-жатпайтыны оның түріне, сипаттамаларына және Қытайдың қолданыстағы ережелеріне байланысты.</p>
</div>
<div class="post-content">
<ul><li>CCC сертификатының қолданылу мерзімі – 5 жыл.</li><li>Сертификатты әрі қарай пайдалану үшін сертификаттауға өтініш беруші оның мерзімі аяқталғанға дейін 90 күн ішінде ұзартуға өтініш беруі тиіс.</li><li>Ұзартуға өтініш берілмесе, сертификаттау органы сертификатты жойып, бұл туралы жария түрде жариялайды.</li><li>Сертификатта жыл сайынғы тексеруден кейін оның жарамдылық мәртебесін тексеруге арналған веб-сайт мекенжайы мен телефон нөмірі көрсетіледі.</li></ul>
</div>
<div class="post-content">
<ul><li>Ресми атауы: China Compulsory Certification – Қытайдың өнімді міндетті сертификаттауы.</li><li>Сертификаттау таңбасы: CCC таңбасы (3C таңбасы).</li><li>CCC таңбасы өнімге белгіленген тәртіппен сәйкестікті бағалау рәсімдері аяқталғаннан кейін қойылады.</li><li>Мақсаты: өнім қауіпсіздігін қамтамасыз ету, тұтынушыларды қорғау және Қытай талаптарын сақтау.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'china' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINSが選ばれる理由</div><h2>中国での認証。<b>明確なCCC取得ロードマップ。</b></h2></div>
<ul><li>CERINS上海事務所が中国現地で企業を直接サポートします。</li><li>最初の段階で正確に判断：製品がCCC目録の対象かどうか、第三者認証か自己宣言か。</li><li>書類の案内、サンプルと工場審査の準備、証明書取得までの申請フォロー。</li><li>CERINSはコンサルティングを行い、CCC証明書は中国の指定認証機関が発行します。</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINSのサービス</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-shield"></span><b>CCC認証コンサルティング</b><p>CCC目録に基づく製品の確認、書類案内、型式試験、工場審査の準備。</p><a class="cl-more" href="/ja/certification/china/ccc" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-test"></span><b>型式試験の準備</b><p>代表サンプルの選定と指定試験所とのやり取りを案内します。</p></div>
<div><span class="cl-ico cl-ico-factory"></span><b>工場審査の準備</b><p>審査前に工場の品質保証体制を確認します。</p></div>
<div><span class="cl-ico cl-ico-folder"></span><b>証明書の維持・更新</b><p>認証後の定期監査と証明書更新手続きを支援します。</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>コンサルティング<b>プロセス</b></h2>
<ol class="cl-stairs">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>製品の確認</b><p>CCC目録の対象かどうかを確認。</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>書類のご案内</b><p>必要書類と準備方法。</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>試験・工場審査の準備</b><p>サンプル・試験所・工場審査。</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>認証取得までのサポート</b><p>証明書発行までのフォロー。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">規制</div>
<p class="cl-lead">CCC（China Compulsory Certification）は中国の強制製品認証制度です。CCC目録の対象製品は、中国での輸入、販売、使用の前に認証を取得する必要があります。所管機関：国家市場監督管理総局（SAMR）および国家認証認可監督管理委員会（CNCA）。</p>
<h3>第三者認証か自己宣言か？</h3>
<div class="cl-duo"><div><b>第三者認証</b><em>指定認証機関が発行</em><ul><li>指定試験所での型式試験。</li><li>工場審査（該当する場合）。</li><li>CCC証明書の発行と規定に基づくCCCマークの表示。</li><li>発行後は定期監査があります。</li></ul></div><div><b>自己宣言</b><em>CCC目録の一部製品に適用</em><ul><li>SAMR公告2019年第44号により、目録内の17品目が第三者認証から自己宣言に移行しました。</li><li>企業は自己宣言報告システムで適合情報を報告し、出荷、販売または輸入の前にマークを表示します。</li><li>システムで生成された宣言はCCC証明書取得と同等とみなされ、その後も同じ監督要件が適用されます。</li><li>自ら選んだ試験所（方式A）または指定試験所（方式B）での代表サンプルの型式試験。</li></ul></div></div>
<h3>参考情報</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>主な法令</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>対象製品</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-folder"></span>有効期間と更新</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-shield"></span>CCCマーク</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>文書</th><th>主な内容</th></tr></thead><tbody>
<tr><td>強制製品認証管理規定（强制性产品认证管理规定）<br>命令2009年第117号、SAMR命令2022年第61号により改正</td><td>CCC制度の法的枠組み：目録、認証手続き、証明書とマーク、監督。</td></tr>
<tr><td>SAMR公告2019年第44号</td><td>CCCの目録と実施要件の調整；17品目を自己宣言方式に移行。</td></tr>
<tr><td>CNCA公告2019年第26号</td><td>CCC実施規則 – 自己宣言（CNCA-00C-008:2019）；IECEE-CB制度に基づく証明書・CB報告書の受け入れ。</td></tr>
<tr><td>CNCA公告2023年第26号</td><td>自己宣言方式における試験所の試験品質責任の強化。</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>CCCはすべての製品に適用されるわけではなく、中国政府が指定した製品群にのみ適用されます。主な製品群：</p><ul><li>電気・電子機器および家電製品</li><li>電線・ケーブル</li><li>自動車および自動車部品</li><li>電気・電子の安全に関わる部品</li><li>一部の機械、設備および保護具</li></ul><p>製品が認証対象となるかどうかは、種類、仕様、および中国の現行規定によって異なります。</p>
</div>
<div class="post-content">
<ul><li>CCC証明書の有効期間は5年です。</li><li>引き続き使用するには、認証委託者が証明書の有効期限の90日前以内に更新を申請する必要があります。</li><li>更新を申請しない場合、認証機関は証明書を取り消し、公表します。</li><li>証明書には、年次検査後の有効状況を確認するためのウェブサイトアドレスと電話番号が記載されています。</li></ul>
</div>
<div class="post-content">
<ul><li>正式名称：China Compulsory Certification – 中国強制製品認証。</li><li>認証マーク：CCCマーク（3Cマーク）。</li><li>製品は、規定に基づく適合性評価手続きを完了した後にCCCマークを表示します。</li><li>目的：製品の安全確保、消費者保護、中国の規定の遵守。</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'china' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ja';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Why CERINS</div><h2>Certification in India.<b>A clear BIS roadmap.</b></h2></div>
<ul><li>CERINS'' Gujarat office supports companies directly in India.</li><li>Identifying the right route: ISI mark (Scheme-I) or CRS registration (Scheme-II), plus other sector approvals.</li><li>Documentation guidance, testing and factory audit preparation, and follow-up until the certificate is issued.</li><li>CERINS provides consulting; BIS licences are issued by the Bureau of Indian Standards (BIS).</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS Services</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>BIS Consulting – ISI Mark</b><p>Products under Quality Control Orders (QCO): guidance on documentation, testing and factory audit preparation.</p><a class="cl-more" href="/en/certification/indiacerti/india-bis-isi" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>BIS Consulting – CRS Registration</b><p>Electronics and IT products: guidance on testing at BIS-recognised laboratories and registration.</p><a class="cl-more" href="/en/certification/indiacerti/india-bis-crs" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Sector Approvals</b><p>Identifying sector approvals beyond BIS, such as for explosion-proof equipment, radio equipment, telecom equipment or medical devices.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Consulting <b>Process</b></h2>
<ol class="cl-rings">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Product Review</b><p>Check whether the product requires mandatory certification.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Documentation Guidance</b><p>Document list and how to prepare it.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Testing And Factory Audit Preparation</b><p>Samples, laboratories and factory audit.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>Support Until Certification</b><p>Follow-up until the certificate is issued.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Regulations</div>
<p class="cl-lead">India keeps expanding the list of products that require BIS certification under Quality Control Orders (QCO). Goods covered may not be imported or sold without certification. Besides BIS, some product groups also need sector approvals, for example explosion-proof equipment, radio and telecom equipment or medical devices.</p>
<h3>ISI Mark Or CRS Registration?</h3>
<div class="cl-duo"><div><b>ISI mark – Scheme-I</b><em>Product certification</em><ul><li>Under Scheme-I, Schedule II of the BIS (Conformity Assessment) Regulations, 2018.</li><li>Mandatory for products whose standards are made compulsory by the Government; voluntary for other products.</li><li>Before granting a licence, BIS audits the factory and may draw samples for third-party testing; after grant, unannounced surveillance inspections apply.</li><li>Foreign manufacturers are licensed under the Foreign Manufacturers Certification Scheme (FMCS).</li></ul></div><div><b>CRS registration – Scheme-II</b><em>Compulsory registration scheme</em><ul><li>Under Scheme-II, Schedule II of the BIS (Conformity Assessment) Regulations, 2018.</li><li>Applies to products under Compulsory Registration Orders (CRO) of MeitY, MNRE, the Ministry of Chemicals and Fertilizers and the Ministry of Textiles.</li><li>Based on self-declaration: testing at a third-party laboratory, then BIS reviews the documents and grants registration.</li><li>Products must bear the Standard Mark with a unique registration number.</li></ul></div></div>
<h3>Further Reference</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Key legal documents</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Products under mandatory certification</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Foreign manufacturers</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>CRS labelling</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Document</th><th>Key content</th></tr></thead><tbody>
<tr><td>Bureau of Indian Standards Act (BIS Act), 2016</td><td>Legal basis for BIS standardization and certification activities.</td></tr>
<tr><td>BIS (Conformity Assessment) Regulations, 2018</td><td>Conformity assessment schemes, including Scheme-I (product certification – ISI mark) and Scheme-II (compulsory registration – CRS).</td></tr>
<tr><td>Quality Control Orders (QCO)</td><td>Issued by ministries, specifying products that require mandatory BIS certification.</td></tr>
<tr><td>Compulsory Registration Orders (CRO)</td><td>Issued by MeitY, MNRE, the Ministry of Chemicals and Fertilizers and the Ministry of Textiles, specifying products that require CRS registration.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>Under the mandatory orders, no one may manufacture for sale, import, sell or distribute goods that do not conform to the Indian standards specified in the order and do not bear the Standard Mark with a registration number.</p><p>The product list changes with new notifications; check the current BIS list before applying.</p>
</div>
<div class="post-content">
<ul><li>Foreign manufacturers must appoint an Authorised Indian Representative (AIR) when applying.</li><li>The AIR must be resident in India and undertake responsibility for compliance with the BIS Act and the licence conditions.</li><li>The AIR assists with market sampling of imported consignments under BIS certification.</li><li>To grant an ISI licence, BIS sends an audit team to the factory: production facilities, processes, quality control and testing capability.</li></ul>
</div>
<div class="post-content">
<ul><li>Products bear the Standard Mark with a unique registration number issued by BIS.</li><li>Labelling requirements under paragraph 6 of Scheme-II; the registration holder must comply.</li><li>The website address www.bis.gov.in must be shown on the product or packaging, even when e-labelling is used.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'indiacerti' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS의 강점</div><h2>인도 인증.<b>명확한 BIS 로드맵.</b></h2></div>
<ul><li>CERINS 구자라트 사무소가 인도 현지에서 기업을 직접 지원합니다.</li><li>적용 방식을 정확히 판단: ISI 마크(Scheme-I) 또는 CRS 등록(Scheme-II), 그리고 기타 분야별 승인.</li><li>서류 안내, 시험 및 공장심사 준비, 인증서 발급까지 진행 관리.</li><li>CERINS는 자문을 제공하며, BIS 라이선스는 인도표준국(BIS)이 발급합니다.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS 서비스</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>BIS 자문 – ISI 마크</b><p>품질관리명령(QCO) 대상 제품: 서류, 시험, 공장심사 준비 안내.</p><a class="cl-more" href="/certification/indiacerti/india-bis-isi" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>BIS 자문 – CRS 등록</b><p>전자·IT 제품: BIS 인정 시험소 시험 및 등록 안내.</p><a class="cl-more" href="/certification/indiacerti/india-bis-crs" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>분야별 승인</b><p>방폭기기, 무선기기, 통신기기, 의료기기 등 BIS 외 분야별 승인 확인.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>컨설팅 <b>절차</b></h2>
<ol class="cl-rings">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>제품 검토</b><p>의무 인증 대상 여부 확인.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>서류 안내</b><p>필요 서류 목록 및 준비 방법.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>시험 및 공장심사 준비</b><p>시료, 시험소, 공장심사.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>인증 취득까지 지원</b><p>인증서 발급까지 진행 관리.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">규정</div>
<p class="cl-lead">인도는 품질관리명령(QCO)에 따라 BIS 인증이 필요한 제품 목록을 계속 확대하고 있습니다. 해당 제품은 인증 없이 수입하거나 판매할 수 없습니다. BIS 외에도 방폭기기, 무선·통신기기, 의료기기 등 일부 품목은 분야별 승인이 추가로 필요합니다.</p>
<h3>ISI 마크인가, CRS 등록인가?</h3>
<div class="cl-duo"><div><b>ISI 마크 – Scheme-I</b><em>제품 인증</em><ul><li>2018년 BIS(적합성 평가) 규정 부속서 II의 Scheme-I에 따릅니다.</li><li>정부가 의무로 지정한 표준이 적용되는 제품은 의무이며, 그 밖의 제품은 자율입니다.</li><li>라이선스 발급 전 BIS가 공장심사를 실시하고 제3자 시험을 위해 시료를 채취할 수 있으며, 발급 후에는 불시 사후 점검이 있습니다.</li><li>해외 제조업체는 해외 제조업체 인증 제도(FMCS)에 따라 발급받습니다.</li></ul></div><div><b>CRS 등록 – Scheme-II</b><em>의무 등록 제도</em><ul><li>2018년 BIS(적합성 평가) 규정 부속서 II의 Scheme-II에 따릅니다.</li><li>MeitY, MNRE, 화학비료부, 섬유부의 의무등록명령(CRO) 대상 제품에 적용됩니다.</li><li>자기선언 기반: 제3자 시험소에서 시험하고, BIS가 서류를 검토한 후 등록을 부여합니다.</li><li>제품에는 고유 등록번호와 함께 표준 마크를 표시해야 합니다.</li></ul></div></div>
<h3>추가 참고 자료</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>주요 법령</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>의무 대상 품목</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>해외 제조업체</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>CRS 표시</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>법령</th><th>주요 내용</th></tr></thead><tbody>
<tr><td>인도표준국법(BIS Act), 2016</td><td>BIS의 표준화 및 인증 활동에 대한 법적 근거.</td></tr>
<tr><td>BIS(적합성 평가) 규정, 2018</td><td>Scheme-I(제품 인증 – ISI 마크)과 Scheme-II(의무 등록 – CRS)를 포함한 적합성 평가 제도.</td></tr>
<tr><td>품질관리명령(QCO)</td><td>각 부처가 발령하며, BIS 인증이 의무인 제품을 규정합니다.</td></tr>
<tr><td>의무등록명령(CRO)</td><td>MeitY, MNRE, 화학비료부, 섬유부가 발령하며, CRS 등록이 필요한 제품을 규정합니다.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>의무 명령에 따라 누구도 명령에 규정된 인도 표준에 부합하지 않고 등록번호가 포함된 표준 마크를 표시하지 않은 물품을 판매 목적으로 제조, 수입, 판매 또는 유통할 수 없습니다.</p><p>제품 목록은 새로운 고시에 따라 변경되므로 적용 전에 BIS의 현행 목록을 확인해야 합니다.</p>
</div>
<div class="post-content">
<ul><li>해외 제조업체는 신청 시 인도 내 수권대리인(AIR)을 지정해야 합니다.</li><li>AIR는 인도 거주자여야 하며, BIS법 및 라이선스 조건 준수에 대한 책임을 확약해야 합니다.</li><li>AIR는 BIS 인증에 따라 수입된 물품에 대한 시장 시료 채취를 지원합니다.</li><li>ISI 라이선스 발급을 위해 BIS는 공장심사단을 파견하여 생산시설, 공정, 품질관리 및 시험 능력을 심사합니다.</li></ul>
</div>
<div class="post-content">
<ul><li>제품에는 BIS가 부여한 고유 등록번호와 함께 표준 마크를 표시합니다.</li><li>표시 요건은 Scheme-II 제6항에 따르며, 등록 보유자는 이를 준수해야 합니다.</li><li>웹사이트 주소 www.bis.gov.in을 제품 또는 포장에 표시해야 하며, 전자 라벨을 사용하는 경우에도 마찬가지입니다.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'indiacerti' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS的优势</div><h2>在印度认证。<b>BIS路径清晰。</b></h2></div>
<ul><li>CERINS古吉拉特办事处在印度当地直接为企业提供支持。</li><li>准确确定适用方式：ISI标志（Scheme-I）还是CRS注册（Scheme-II），以及其他行业审批。</li><li>指导文件准备、测试和工厂审核准备，跟进直至取得证书。</li><li>CERINS提供咨询；BIS许可由印度标准局（BIS）颁发。</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS服务</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>BIS咨询——ISI标志</b><p>质量控制令（QCO）范围内的产品：指导文件、测试及工厂审核准备。</p><a class="cl-more" href="/zh/certification/indiacerti/india-bis-isi" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>BIS咨询——CRS注册</b><p>电子和IT产品：指导在BIS认可实验室测试及注册。</p><a class="cl-more" href="/zh/certification/indiacerti/india-bis-crs" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>行业审批</b><p>确定BIS以外的行业审批，如防爆设备、无线电设备、电信设备或医疗器械。</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>咨询<b>流程</b></h2>
<ol class="cl-rings">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>产品审查</b><p>确定产品是否属于强制性认证范围。</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>文件指导</b><p>文件清单及准备方法。</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>测试与工厂审核准备</b><p>样品、实验室与工厂审核。</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>全程协助至取得证书</b><p>跟进直至证书颁发。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">法规</div>
<p class="cl-lead">印度不断扩大须依据质量控制令（QCO）取得BIS认证的产品清单。属于该范围的产品未经认证不得进口或销售。除BIS外，部分产品类别还需取得行业审批，如防爆设备、无线电和电信设备或医疗器械。</p>
<h3>ISI标志还是CRS注册？</h3>
<div class="cl-duo"><div><b>ISI标志——Scheme-I</b><em>产品认证</em><ul><li>依据《2018年BIS（合格评定）条例》附录II的Scheme-I。</li><li>政府规定标准为强制性的产品必须认证；其他产品为自愿认证。</li><li>颁发许可前，BIS对工厂进行审核，并可抽取样品进行第三方测试；获证后进行不定期监督检查。</li><li>境外制造商按境外制造商认证计划（FMCS）获证。</li></ul></div><div><b>CRS注册——Scheme-II</b><em>强制性注册计划</em><ul><li>依据《2018年BIS（合格评定）条例》附录II的Scheme-II。</li><li>适用于MeitY、MNRE、化学品和化肥部、纺织部发布的强制性注册令（CRO）范围内的产品。</li><li>基于自我声明：在第三方实验室测试，BIS审查文件后颁发注册。</li><li>产品须加施标准标志及唯一注册号。</li></ul></div></div>
<h3>更多参考</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>主要法律文件</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>强制性产品</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>境外制造商</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>CRS标签</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>文件</th><th>主要内容</th></tr></thead><tbody>
<tr><td>《2016年印度标准局法》（BIS Act）</td><td>BIS开展标准化和认证活动的法律依据。</td></tr>
<tr><td>《2018年BIS（合格评定）条例》</td><td>各项合格评定计划，其中包括Scheme-I（产品认证——ISI标志）和Scheme-II（强制性注册——CRS）。</td></tr>
<tr><td>质量控制令（QCO）</td><td>由各部委发布，规定须取得BIS认证的产品。</td></tr>
<tr><td>强制性注册令（CRO）</td><td>由MeitY、MNRE、化学品和化肥部、纺织部发布，规定须进行CRS注册的产品。</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>根据各项强制性命令，任何人不得为销售而生产、进口、销售或分销不符合命令所规定印度标准且未加施带注册号的标准标志的商品。</p><p>产品清单随新通知而变化，适用前须核对BIS现行清单。</p>
</div>
<div class="post-content">
<ul><li>境外制造商申请时须指定印度授权代表（AIR）。</li><li>AIR须为印度居民，并承诺对遵守BIS法及许可条款承担责任。</li><li>AIR协助对依据BIS认证进口的货物进行市场抽样。</li><li>为颁发ISI许可，BIS派遣审核组对工厂进行审核：生产设施、工艺流程、质量控制及检测能力。</li></ul>
</div>
<div class="post-content">
<ul><li>产品加施标准标志及BIS颁发的唯一注册号。</li><li>标签要求依据Scheme-II第6段；注册持有人须遵守。</li><li>网址www.bis.gov.in须标注在产品或包装上，使用电子标签时亦然。</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'indiacerti' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Почему CERINS</div><h2>Сертификация в Индии.<b>Понятный путь к BIS.</b></h2></div>
<ul><li>Офис CERINS в Гуджарате поддерживает компании непосредственно в Индии.</li><li>Верный выбор схемы: знак ISI (Scheme-I) или регистрация CRS (Scheme-II), а также другие отраслевые разрешения.</li><li>Подготовка документов, испытаний и аудита производства, сопровождение до получения сертификата.</li><li>CERINS консультирует; лицензию BIS выдает Бюро стандартов Индии (BIS).</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Услуги CERINS</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>Консультации BIS – знак ISI</b><p>Продукция по приказам о контроле качества (QCO): документы, испытания и подготовка к аудиту производства.</p><a class="cl-more" href="/ru/certification/indiacerti/india-bis-isi" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Консультации BIS – регистрация CRS</b><p>Электроника и ИТ-продукция: испытания в признанных BIS лабораториях и регистрация.</p><a class="cl-more" href="/ru/certification/indiacerti/india-bis-crs" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Отраслевые разрешения</b><p>Определение отраслевых разрешений помимо BIS, например для взрывозащищенного, радио- и телекоммуникационного оборудования или медицинских изделий.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Процесс <b>консультирования</b></h2>
<ol class="cl-rings">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Анализ продукции</b><p>Определение, подлежит ли продукция обязательной сертификации.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Подготовка документов</b><p>Перечень документов и порядок подготовки.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Подготовка к испытаниям и аудиту производства</b><p>Образцы, лаборатории, аудит производства.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>Сопровождение до получения сертификата</b><p>Контроль процесса до выдачи сертификата.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Регулирование</div>
<p class="cl-lead">Индия постоянно расширяет перечень продукции, требующей сертификации BIS по приказам о контроле качества (QCO). Такую продукцию нельзя ввозить или продавать без сертификата. Помимо BIS, для некоторых групп товаров нужны отраслевые разрешения, например для взрывозащищенного, радио- и телекоммуникационного оборудования или медицинских изделий.</p>
<h3>Знак ISI или регистрация CRS?</h3>
<div class="cl-duo"><div><b>Знак ISI – Scheme-I</b><em>Сертификация продукции</em><ul><li>По Scheme-I, Приложение II к Правилам BIS (оценка соответствия) 2018 года.</li><li>Обязательна для продукции, стандарты на которую признаны правительством обязательными; для остальной продукции — добровольна.</li><li>До выдачи лицензии BIS проводит аудит производства и может отобрать образцы для испытаний третьей стороной; после выдачи — внеплановые инспекционные проверки.</li><li>Иностранным производителям лицензия выдается по Программе сертификации иностранных производителей (FMCS).</li></ul></div><div><b>Регистрация CRS – Scheme-II</b><em>Схема обязательной регистрации</em><ul><li>По Scheme-II, Приложение II к Правилам BIS (оценка соответствия) 2018 года.</li><li>Применяется к продукции, подпадающей под приказы об обязательной регистрации (CRO) MeitY, MNRE, Министерства химии и удобрений и Министерства текстильной промышленности.</li><li>На основе самодекларирования: испытания в сторонней лаборатории, BIS рассматривает документы и выдает регистрацию.</li><li>Продукция должна иметь стандартный знак с уникальным регистрационным номером.</li></ul></div></div>
<h3>Дополнительная информация</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Основные нормативные документы</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Продукция, подлежащая обязательной сертификации</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Иностранные производители</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>Маркировка CRS</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Документ</th><th>Основное содержание</th></tr></thead><tbody>
<tr><td>Закон о Бюро стандартов Индии (BIS Act) 2016 года</td><td>Правовая основа деятельности BIS по стандартизации и сертификации.</td></tr>
<tr><td>Правила BIS (оценка соответствия) 2018 года</td><td>Схемы оценки соответствия, в том числе Scheme-I (сертификация продукции — знак ISI) и Scheme-II (обязательная регистрация — CRS).</td></tr>
<tr><td>Приказы о контроле качества (QCO)</td><td>Издаются министерствами и ведомствами, определяют продукцию, подлежащую обязательной сертификации BIS.</td></tr>
<tr><td>Приказы об обязательной регистрации (CRO)</td><td>Издаются MeitY, MNRE, Министерством химии и удобрений и Министерством текстильной промышленности, определяют продукцию, подлежащую регистрации CRS.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>Согласно обязательным приказам, никто не вправе производить для продажи, ввозить, продавать или распространять товары, не соответствующие указанному в приказе индийскому стандарту и не имеющие стандартного знака с регистрационным номером.</p><p>Перечень продукции меняется с выходом новых уведомлений, поэтому перед применением необходимо сверяться с действующим перечнем BIS.</p>
</div>
<div class="post-content">
<ul><li>При подаче заявки иностранный производитель должен назначить уполномоченного представителя в Индии (AIR).</li><li>AIR должен быть резидентом Индии и брать на себя ответственность за соблюдение Закона о BIS и условий лицензии.</li><li>AIR содействует отбору образцов на рынке для импортных партий, сертифицированных BIS.</li><li>Для выдачи лицензии ISI BIS направляет комиссию для аудита производства: производственные мощности, процессы, контроль качества и возможности испытаний.</li></ul>
</div>
<div class="post-content">
<ul><li>Продукция маркируется стандартным знаком с уникальным регистрационным номером, присвоенным BIS.</li><li>Требования к маркировке установлены пунктом 6 Scheme-II; держатель регистрации обязан их соблюдать.</li><li>Адрес сайта www.bis.gov.in должен указываться на продукции или упаковке, в том числе при использовании электронной маркировки.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'indiacerti' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Неліктен CERINS</div><h2>Үндістандағы сертификаттау.<b>BIS бойынша нақты жол картасы.</b></h2></div>
<ul><li>CERINS-тің Гуджараттағы кеңсесі кәсіпорындарға тікелей Үндістанда қолдау көрсетеді.</li><li>Қолданылатын нысанды дұрыс анықтау: ISI таңбасы (Scheme-I) ме, CRS тіркеуі (Scheme-II) ме, және басқа да салалық рұқсаттар.</li><li>Құжаттар бойынша нұсқаулық, сынақ және өндіріс аудитіне дайындық, сертификат алғанға дейін құжаттарды бақылау.</li><li>CERINS кеңес береді; BIS лицензиясын Үндістан стандарттар бюросы (BIS) береді.</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS қызметтері</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>BIS кеңесі – ISI таңбасы</b><p>Сапаны бақылау бұйрықтарындағы (QCO) өнім: құжаттар, сынақ және өндіріс аудитіне дайындық.</p><a class="cl-more" href="/kk/certification/indiacerti/india-bis-isi" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>BIS кеңесі – CRS тіркеу</b><p>Электроника және АТ өнімдері: BIS мойындаған зертханаларда сынақ және тіркеу.</p><a class="cl-more" href="/kk/certification/indiacerti/india-bis-crs" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Салалық рұқсаттар</b><p>BIS-тен тыс салалық рұқсаттарды анықтау, мысалы жарылыстан қорғалған жабдық, радио, телекоммуникациялық жабдық немесе медициналық бұйымдар үшін.</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>Кеңес беру <b>процесі</b></h2>
<ol class="cl-rings">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>Өнімді талдау</b><p>Өнімнің міндетті сертификаттауға жататынын анықтау.</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>Құжаттар бойынша нұсқаулық</b><p>Құжаттар тізімі және дайындау тәртібі.</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>Сынақ пен өндірісті аудитке дайындау</b><p>Үлгілер, зертханалар, өндіріс аудиті.</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>Сертификат алғанға дейін сүйемелдеу</b><p>Сертификат берілгенге дейін бақылау.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Реттеу</div>
<p class="cl-lead">Үндістан сапаны бақылау бұйрықтары (QCO) бойынша BIS сертификатын қажет ететін өнімдер тізімін үнемі кеңейтіп келеді. Мұндай өнімді сертификатсыз әкелуге немесе сатуға болмайды. BIS-тен басқа, кейбір тауар топтарына салалық рұқсаттар қажет, мысалы жарылыстан қорғалған, радио және телекоммуникациялық жабдықтар немесе медициналық бұйымдар үшін.</p>
<h3>ISI таңбасы ма, әлде CRS тіркеуі ме?</h3>
<div class="cl-duo"><div><b>ISI таңбасы – Scheme-I</b><em>Өнімді сертификаттау</em><ul><li>BIS (Сәйкестікті бағалау) ережелері 2018, II қосымша, Scheme-I бойынша.</li><li>Стандарты Үкімет міндетті деп белгілеген өнімдер үшін міндетті; басқа өнімдер үшін ерікті.</li><li>Лицензия берер алдында BIS өндіріс аудитін жүргізеді және үшінші тарап сынағы үшін үлгі алуы мүмкін; лицензия берілгеннен кейін кенеттен инспекциялық тексерулер жүргізіледі.</li><li>Шетелдік өндірушілерге Шетелдік өндірушілерді сертификаттау бағдарламасы (FMCS) бойынша беріледі.</li></ul></div><div><b>CRS тіркеуі – Scheme-II</b><em>Міндетті тіркеу бағдарламасы</em><ul><li>BIS (Сәйкестікті бағалау) ережелері 2018, II қосымша, Scheme-II бойынша.</li><li>MeitY, MNRE, Химия және тыңайтқыштар министрлігі, Тоқыма министрлігінің Міндетті тіркеу бұйрықтарына (CRO) жататын өнімдерге қолданылады.</li><li>Өзін-өзі декларациялауға негізделген: үшінші тарап зертханасында сынақ, BIS құжаттарды қарап, тіркеу береді.</li><li>Өнімде бірегей тіркеу нөмірі бар Стандарт таңбасы болуы тиіс.</li></ul></div></div>
<h3>Қосымша ақпарат</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Негізгі нормативтік құжаттар</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>Міндетті тауарлар</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Шетелдік өндірушілер</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>CRS таңбалауы</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>Құжат</th><th>Негізгі мазмұны</th></tr></thead><tbody>
<tr><td>Үндістан стандарттар бюросы туралы заң (BIS Act), 2016</td><td>BIS-тің стандарттау және сертификаттау қызметінің құқықтық негізі.</td></tr>
<tr><td>BIS (Сәйкестікті бағалау) ережелері, 2018</td><td>Сәйкестікті бағалау схемалары, соның ішінде Scheme-I (өнімді сертификаттау – ISI таңбасы) және Scheme-II (міндетті тіркеу – CRS).</td></tr>
<tr><td>Сапаны бақылау бұйрықтары (QCO)</td><td>Министрліктер шығарады, BIS сертификаты міндетті өнімдерді белгілейді.</td></tr>
<tr><td>Міндетті тіркеу бұйрықтары (CRO)</td><td>MeitY, MNRE, Химия және тыңайтқыштар министрлігі, Тоқыма министрлігі шығарады, CRS тіркеуі міндетті өнімдерді белгілейді.</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>Міндетті бұйрықтарға сәйкес ешкім бұйрықта белгіленген Үндістан стандарттарына сәйкес келмейтін және тіркеу нөмірі бар Стандарт таңбасы жоқ тауарларды сату үшін өндіре, әкеле, сата немесе тарата алмайды.</p><p>Өнімдер тізімі жаңа хабарламаларға қарай өзгереді, қолданар алдында BIS-тің қолданыстағы тізімімен салыстыру қажет.</p>
</div>
<div class="post-content">
<ul><li>Шетелдік өндіруші өтінім берген кезде Үндістандағы уәкілетті өкілді (AIR) тағайындауы тиіс.</li><li>AIR Үндістанның резиденті болуы және BIS заңы мен лицензия шарттарының сақталуына жауапкершілікті өз мойнына алуы тиіс.</li><li>AIR BIS сертификаты бойынша әкелінген тауар партияларынан нарықта үлгі алуға жәрдемдеседі.</li><li>ISI лицензиясын беру үшін BIS өндіріс аудитіне топ жібереді: өндірістік база, процестер, сапаны бақылау және сынақ мүмкіндіктері тексеріледі.</li></ul>
</div>
<div class="post-content">
<ul><li>Өнімде BIS берген бірегей тіркеу нөмірі бар Стандарт таңбасы болады.</li><li>Таңбалау талаптары Scheme-II-нің 6-тармағына сәйкес; тіркеу алған тұлға оларды сақтауы тиіс.</li><li>www.bis.gov.in веб-сайтының мекенжайы өнімде немесе қаптамада, тіпті электрондық таңбалау қолданылса да, көрсетілуі тиіс.</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'indiacerti' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINSが選ばれる理由</div><h2>インドでの認証。<b>明確なBIS取得ロードマップ。</b></h2></div>
<ul><li>CERINSグジャラート事務所がインド現地で企業を直接サポートします。</li><li>適用される形態を正確に判断：ISIマーク（Scheme-I）かCRS登録（Scheme-II）か、その他の分野別承認。</li><li>書類、試験、工場審査準備の案内、証明書取得までの申請フォロー。</li><li>CERINSはコンサルティングを行い、BISライセンスはインド規格局（BIS）が発行します。</li></ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINSのサービス</h2>
<div class="cl-svc-grid">
<div><span class="cl-ico cl-ico-shield"></span><b>BISコンサルティング – ISIマーク</b><p>品質管理令（QCO）対象製品：書類、試験、工場審査準備の案内。</p><a class="cl-more" href="/ja/certification/indiacerti/india-bis-isi" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>BISコンサルティング – CRS登録</b><p>電子・IT製品：BIS認定試験所での試験と登録の案内。</p><a class="cl-more" href="/ja/certification/indiacerti/india-bis-crs" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>分野別承認</b><p>防爆機器、無線機器、通信機器、医療機器など、BIS以外の分野別承認を特定します。</p></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps full"><div class="cl-w">
<h2>コンサルティング<b>プロセス</b></h2>
<ol class="cl-rings">
<li><span class="cl-ico cl-ico-list"></span><span class="n">01</span><b>製品の確認</b><p>強制認証の対象かどうかを確認。</p></li>
<li><span class="cl-ico cl-ico-folder"></span><span class="n">02</span><b>書類のご案内</b><p>必要書類と準備方法。</p></li>
<li><span class="cl-ico cl-ico-test"></span><span class="n">03</span><b>試験・工場審査の準備</b><p>サンプル・試験所・工場審査。</p></li>
<li><span class="cl-ico cl-ico-shield"></span><span class="n">04</span><b>認証取得までのサポート</b><p>証明書発行までのフォロー。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">規制</div>
<p class="cl-lead">インドは品質管理令（QCO）に基づきBIS認証が必要な製品の範囲を拡大し続けています。対象製品は認証なしに輸入・販売できません。BISのほか、防爆機器、無線・通信機器、医療機器など、一部の製品群には分野別の承認も必要です。</p>
<h3>ISIマークかCRS登録か？</h3>
<div class="cl-duo"><div><b>ISIマーク – Scheme-I</b><em>製品認証</em><ul><li>BIS（適合性評価）規則2018の付則IIのScheme-Iに基づきます。</li><li>政府が規格を強制指定した製品は必須、その他の製品は任意です。</li><li>ライセンス発行前にBISが工場審査を行い、第三者試験のためにサンプルを採取する場合があります。発行後は抜き打ちの監視検査があります。</li><li>海外製造業者には海外製造業者認証制度（FMCS）に基づいて発行されます。</li></ul></div><div><b>CRS登録 – Scheme-II</b><em>強制登録制度</em><ul><li>BIS（適合性評価）規則2018の付則IIのScheme-IIに基づきます。</li><li>MeitY、MNRE、化学肥料省、繊維省の強制登録令（CRO）の対象製品に適用されます。</li><li>自己宣言に基づく：第三者試験所で試験し、BISが書類を審査した上で登録を付与します。</li><li>製品には固有の登録番号付きの規格マークを表示する必要があります。</li></ul></div></div>
<h3>参考情報</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>主な法令</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-list"></span>強制対象製品</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>海外製造業者</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-sign"></span>CRSの表示</label>
<div class="cl-panels">
<div class="post-content">
<table class="tbl"><thead><tr><th>文書</th><th>主な内容</th></tr></thead><tbody>
<tr><td>インド規格局法（BIS Act）2016</td><td>BISの標準化および認証活動の法的根拠。</td></tr>
<tr><td>BIS（適合性評価）規則2018</td><td>適合性評価制度。Scheme-I（製品認証 – ISIマーク）とScheme-II（強制登録 – CRS）を含みます。</td></tr>
<tr><td>品質管理令（QCO）</td><td>各省庁が発行し、BIS認証が必須の製品を定めます。</td></tr>
<tr><td>強制登録令（CRO）</td><td>MeitY、MNRE、化学肥料省、繊維省が発行し、CRS登録が必要な製品を定めます。</td></tr>
</tbody></table>
</div>
<div class="post-content">
<p>強制令に基づき、令で定められたインド規格に適合せず、登録番号付きの規格マークを表示していない製品は、何人も販売目的で製造、輸入、販売、流通させることはできません。</p><p>製品リストは新たな通知により変更されるため、適用前にBISの現行リストを確認する必要があります。</p>
</div>
<div class="post-content">
<ul><li>海外製造業者は申請時にインド国内の授権代理人（AIR）を指定する必要があります。</li><li>AIRはインド居住者でなければならず、BIS法およびライセンス条件の遵守に責任を負うことを確約します。</li><li>AIRは、BIS認証に基づく輸入品の市場でのサンプル採取を支援します。</li><li>ISIライセンス発行のため、BISは工場審査チームを派遣し、製造設備、工程、品質管理、試験能力を審査します。</li></ul>
</div>
<div class="post-content">
<ul><li>製品にはBISが付与する固有の登録番号付きの規格マークを表示します。</li><li>Scheme-II第6項に基づく表示要件。登録取得者はこれを遵守する必要があります。</li><li>電子ラベルを使用する場合でも、製品または包装にウェブサイトアドレスwww.bis.gov.inを表示する必要があります。</li></ul>
</div>
</div>
</div>
</div></div>
')
 WHERE p.slug = 'indiacerti' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ja';
SELECT p.slug, pt.locale, (JSON_UNQUOTE(pt.content) LIKE '%cl-sec%') AS landing FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug IN ('russia','kazakhstan','china','indiacerti') AND p.template = 'certification' AND p.parent_id IS NULL ORDER BY p.slug, pt.locale;
