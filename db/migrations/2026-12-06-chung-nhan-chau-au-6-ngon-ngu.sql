-- 0074: Chung Nhan > Chau Au - bo cuc landing cho 6 ngon ngu con lai (en ko zh ru kk ja), dich tu ban tieng Viet (0071). Banner anh EU.
--   Nguon HTML: db/content/europe-<ngon ngu>.html
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0074_page_translations AS
  SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale <> 'vi';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Why CERINS</div><h2>One partner –<b>A clear CE roadmap for the European market.</b></h2></div>
<ul>
<li>The right people for the job: a team well versed in EU legislation and harmonised standards, continuously updated — including the major transition taking effect on 20/01/2027.</li>
<li>A single point of contact: the roadmap is set out clearly from the start, so businesses do not have to work their way from one requirement to the next on their own.</li>
<li>Files built to market-authority standards: compiled the way EU surveillance authorities review them, minimising the risk of being questioned at the border.</li>
<li>Not just done for you, but handed over: businesses receive a complete file and are trained to maintain and update it themselves.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS Services</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-ce"></span><b>CE Marking Consulting</b><p>Identify the applicable EU directives and regulations (Machinery Regulation, EMC, LVD, RoHS…) and the CE marking roadmap for each product line.</p><a class="cl-more" href="/en/certification/europe/cemark" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Technical File &amp; EU DoC</b><p>Guidance on preparing the Technical File and the EU Declaration of Conformity in the correct format and content for each piece of legislation.</p><a class="cl-more" href="/en/certification/europe/eu-technical-file" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Notified Body Coordination</b><p>Working with Notified Bodies for products that require third-party assessment: from choosing the NB to explaining the assessment results.</p><a class="cl-more" href="/en/certification/europe/eu-notified-body" target="_self">View Details ›</a></div>
<div><span class="cl-ico cl-ico-train"></span><b>CE Training</b><p>A 2–3 hour "Understanding CE marking" course for engineering and export teams, with a quiz and hands-on practice on the company''s own files.</p><a class="cl-more" href="/en/certification/europe/eu-ce-training" target="_self">View Details ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>Consulting <b>Process</b></h2>
<ol class="cl-flow wave">
<li><span class="n">01</span><b>Identify Requirements</b><p>Review the product, confirm the applicable EU legislation and EN standards and the conformity assessment procedure. Result: a written CE roadmap.</p></li>
<li><span class="n">02</span><b>Risk Assessment &amp; Technical File</b><p>Risk analysis (consistent with ISO 12100) and a complete Technical File: design, test evidence and risk-reduction measures.</p></li>
<li><span class="n">03</span><b>Notified Body Coordination</b><p>For products requiring a third party: prepare the submission, follow testing and factory assessment, and explain the results until the certificate is issued.</p></li>
<li><span class="n">04</span><b>Declaration of Conformity &amp; CE Marking</b><p>Draft the EU DoC for the right legislation, guide correct placement and size of the mark, and hand over a complete file for archiving.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Regulations</div>
<h3>What Is the CE Mark?</h3>
<div class="cl-what"><p class="cl-lead">The CE mark (Conformité Européenne) is the manufacturer''s declaration that the product complies with all relevant EU legal requirements. By affixing the CE mark, the manufacturer signs a legal commitment: <i>"I confirm that this product meets all requirements of the applicable EU legislation, and I am ready to prove it with documentation when the competent authority requests it."</i></p><img class="cl-ce-mark" src="/marks/ce-mark.svg" alt="CE mark" width="140" height="100"></div>
<div class="cl-cmp">
<div class="ok"><b>✔ The CE mark is…</b><ul><li>A mandatory condition for free circulation throughout the EU/EEA</li><li>A declaration of conformity under the manufacturer''s responsibility</li><li>A commitment to meeting all applicable legislation, not just one</li><li>Accompanied by the 4-digit Notified Body number when the legislation requires it</li></ul></div>
<div class="no"><b>✘ The CE mark is not…</b><ul><li>Not a quality label — it does not rate good or bad</li><li>Not an origin label — it does not mean "made in Europe"</li><li>Not a certification in every case — most products are self-assessed by the manufacturer</li><li>Not an EU "safety approval" — there is no "CE office" that issues it</li></ul></div>
</div>
<h3>Conformity Assessment Sequence</h3>
<p>Whether a product is simple or complex, the CE journey goes through the following 7 steps (step 3 applies only to high-risk groups).</p>
<ol class="cl-tl">
<li><span class="n">01</span><span class="cl-ico cl-ico-doc"></span><b>Identify the legislation</b>review all relevant directives/regulations</li>
<li><span class="n">02</span><span class="cl-ico cl-ico-list"></span><b>Identify the requirements</b>from the legislation and EN standards</li>
<li><span class="n">03</span><span class="cl-ico cl-ico-gov"></span><b>Check the NB requirement</b>is a third party mandatory?</li>
<li><span class="n">04</span><span class="cl-ico cl-ico-test"></span><b>Assess the product</b>testing, risk analysis</li>
<li><span class="n">05</span><span class="cl-ico cl-ico-folder"></span><b>Compile the technical file</b>keep ≥ 10 years as required</li>
<li><span class="n">06</span><span class="cl-ico cl-ico-sign"></span><b>Sign the EU DoC</b>correct template and content</li>
<li><span class="n">07</span><span class="cl-ico cl-ico-ce"></span><b>Affix the CE mark</b>with the NB number if required</li>
</ol>
<h3>Further Reference</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Legal basis: the EU harmonisation principle</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-doc"></span>Main applicable legislation</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Responsibilities in the supply chain</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-ce"></span>Marking rules</label>
<div class="cl-panels">
<div class="post-content">
<p>Instead of each country setting its own standards and creating trade barriers, the EU issues harmonised legislation laying down essential requirements for safety, health and environmental protection. Member states may not prohibit, restrict or add technical requirements for products that comply and bear a valid CE mark. Two forms of legislation should be distinguished:</p>
<table class="tbl"><thead><tr><th>Form</th><th>Characteristics</th><th>Examples</th></tr></thead><tbody>
<tr><td>Directive</td><td>Must be transposed into each country''s national law before it applies; the common form in the previous generation of legislation.</td><td>Machinery 2006/42/EC, LVD 2014/35/EU, EMC 2014/30/EU</td></tr>
<tr><td>Regulation</td><td>Applies directly and uniformly throughout the EU without transposition — the trend in the new generation of legislation.</td><td>Machinery (EU) 2023/1230, MDR (EU) 2017/745, CPR (EU) 305/2011</td></tr>
</tbody></table></div>
<div class="post-content">
<p>A product often falls within the scope of several pieces of legislation at once and must meet all of them — for example, an electrically powered industrial machine may fall under the Machinery Regulation, EMC, LVD and RoHS at the same time.</p>
<table class="tbl"><thead><tr><th>Group</th><th>Legislation</th><th>Scope / product examples</th></tr></thead><tbody>
<tr><td>Machinery</td><td>Machinery Regulation (EU) 2023/1230 (applies from 20/01/2027)<br>Machinery Directive 2006/42/EC (machines placed on the market before that date)</td><td>Machinery, safety components, interchangeable equipment, partly completed machinery.</td></tr>
<tr><td>Electrical safety</td><td>LVD 2014/35/EU<br>RoHS 2011/65/EU</td><td>LVD: electrical equipment 50–1000 V AC / 75–1500 V DC. RoHS: limits hazardous substances (lead, mercury, cadmium, Cr⁶⁺, PBB, PBDE, phthalates) in electronic equipment.</td></tr>
<tr><td>Electromagnetic compatibility</td><td>EMC 2014/30/EU<br>RED 2014/53/EU</td><td>EMC: no excessive interference emissions and correct operation in an environment with interference. RED: products with Wi-Fi/Bluetooth/GSM.</td></tr>
<tr><td>Personal protective equipment</td><td>PPE (EU) 2016/425</td><td>Helmets, gloves, goggles, safety footwear… (category III requires a Notified Body).</td></tr>
<tr><td>Pressure</td><td>PED 2014/68/EU<br>SPVD 2014/29/EU</td><td>Boilers, pressure vessels, piping — the higher the risk, the stricter the third-party requirements.</td></tr>
<tr><td>Medical</td><td>MDR (EU) 2017/745<br>IVDR (EU) 2017/746</td><td>Medical devices and in vitro diagnostic devices.</td></tr>
<tr><td>Explosive atmospheres</td><td>ATEX 2014/34/EU</td><td>Equipment used in areas with flammable gas or dust.</td></tr>
<tr><td>Construction — measurement — consumer</td><td>CPR (EU) 305/2011<br>MID 2014/32/EU<br>GPSR (EU) 2023/988</td><td>Construction products; measuring instruments used in trade; general consumer product safety.</td></tr>
</tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Role</th><th>Main obligations under Regulation (EU) 2019/1020</th></tr></thead><tbody>
<tr><td>Manufacturer</td><td>Design and manufacture to the requirements; carry out the conformity assessment; compile the technical file; sign the EU Declaration of Conformity; affix the CE mark; keep the file for the required period.</td></tr>
<tr><td>Importer</td><td>Check that the manufacturer has fulfilled its obligations; keep a copy of the Declaration of Conformity; put its name and address on the product; do not import non-compliant goods.</td></tr>
<tr><td>Distributor</td><td>Sell only compliant goods; do not modify a CE-marked product in a way that affects its conformity.</td></tr>
<tr><td>Authorised representative in the EU</td><td>Mandated by a non-EU manufacturer to keep the file and cooperate with market authorities — mandatory under many pieces of legislation.</td></tr>
</tbody></table></div>
<div class="post-content">
<div class="cl-rule"><img src="/marks/ce-mark-5mm.svg" alt="CE mark – minimum height 5 mm" width="235" height="120"><ul><li>Visible, legible and indelible; at least 5 mm high, keeping the proportions when enlarged or reduced.</li><li>On the product; if not possible — on the data plate; if that is not possible either — on the packaging and accompanying documents.</li><li>Affix only when all applicable legislation has been met — affixing it when only some are met is an infringement.</li><li>Do not add text or symbols that could be confused with the CE mark or reduce its visibility.</li></ul></div>
</div>
</div>
</div>
</div></div>
'),
       pt.hero_image = '/images/hero/europe-eu.jpg'
 WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'en';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS의 강점</div><h2>하나의 파트너 –<b>유럽 시장을 위한 명확한 CE 로드맵.</b></h2></div>
<ul>
<li>적합한 전문가: EU 법령과 조화 표준에 정통한 팀이 지속적으로 업데이트합니다 — 2027년 1월 20일 시행되는 대규모 전환까지 포함합니다.</li>
<li>단일 연락 창구: 처음부터 로드맵을 명확히 수립하므로, 기업이 요구사항을 하나씩 직접 찾아다닐 필요가 없습니다.</li>
<li>시장 감독기관 기준의 서류: EU 감독기관의 검토 방식에 맞춰 작성하여 통관 시 문제 제기 위험을 최소화합니다.</li>
<li>대행에 그치지 않고 이전까지: 기업은 완성된 서류 일체를 받고, 이후 스스로 유지·갱신할 수 있도록 교육을 받습니다.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS 서비스</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-ce"></span><b>CE 마킹 컨설팅</b><p>제품군별로 적용되는 EU 지침·규정(기계 규정, EMC, LVD, RoHS 등)과 CE 마킹 로드맵을 확인합니다.</p><a class="cl-more" href="/certification/europe/cemark" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>기술문서 &amp; EU DoC</b><p>법령별로 올바른 양식과 내용에 맞게 기술문서(Technical File)와 EU 적합성 선언서 작성을 안내합니다.</p><a class="cl-more" href="/certification/europe/eu-technical-file" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>인증기관(NB) 협력</b><p>제3자 평가가 필수인 제품에 대해 인증기관(Notified Body)과 협력합니다: NB 선정부터 평가 결과 소명까지.</p><a class="cl-more" href="/certification/europe/eu-notified-body" target="_self">자세히 보기 ›</a></div>
<div><span class="cl-ico cl-ico-train"></span><b>CE 교육</b><p>기술·수출 담당자를 위한 2–3시간 "CE 마킹 바로 알기" 과정으로, 퀴즈와 자사 서류를 활용한 실습을 포함합니다.</p><a class="cl-more" href="/certification/europe/eu-ce-training" target="_self">자세히 보기 ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>컨설팅 <b>절차</b></h2>
<ol class="cl-flow wave">
<li><span class="n">01</span><b>요구사항 파악</b><p>제품을 검토하고 적용 EU 법령, EN 표준 및 적합성 평가 절차를 확정합니다. 결과물: 서면 CE 로드맵.</p></li>
<li><span class="n">02</span><b>위험성 평가 &amp; 기술문서</b><p>위험성 분석(ISO 12100 부합)과 설계, 시험 근거, 위험 감소 대책을 담은 완전한 기술문서를 작성합니다.</p></li>
<li><span class="n">03</span><b>인증기관 협력</b><p>제3자 평가가 필수인 제품: 제출 서류 준비, 시험 및 공장 심사 진행 관리, 인증서 발급까지 결과 소명.</p></li>
<li><span class="n">04</span><b>적합성 선언 &amp; CE 마킹</b><p>해당 법령에 맞는 EU DoC를 작성하고, 마크의 올바른 위치·크기를 안내하며, 보관용 완성 서류 일체를 전달합니다.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">규정</div>
<h3>CE 마크란?</h3>
<div class="cl-what"><p class="cl-lead">CE 마크(Conformité Européenne)는 제품이 관련된 모든 EU 법적 요구사항을 준수한다는 제조자의 선언입니다. CE 마크를 부착함으로써 제조자는 다음과 같은 법적 약속에 서명하는 것입니다: <i>"본인은 이 제품이 적용되는 EU 법령의 모든 요구사항을 충족함을 확인하며, 관할 당국이 요청할 경우 서류로 이를 입증할 준비가 되어 있습니다."</i></p><img class="cl-ce-mark" src="/marks/ce-mark.svg" alt="CE 마크" width="140" height="100"></div>
<div class="cl-cmp">
<div class="ok"><b>✔ CE 마크는…</b><ul><li>EU/EEA 전역에서 자유 유통을 위한 필수 조건</li><li>제조자가 책임지는 적합성 선언</li><li>하나가 아닌 모든 적용 법령을 충족했다는 약속</li><li>법령에서 요구하는 경우 인증기관의 4자리 번호 병기</li></ul></div>
<div class="no"><b>✘ CE 마크는 다음이 아닙니다…</b><ul><li>품질 마크가 아님 — 좋고 나쁨을 평가하지 않음</li><li>원산지 표시가 아님 — "made in Europe"을 의미하지 않음</li><li>모든 경우의 인증이 아님 — 대부분의 제품은 제조자가 자체 평가</li><li>EU의 "안전 승인" 마크가 아님 — CE를 발급하는 "CE 사무소"는 없음</li></ul></div>
</div>
<h3>적합성 평가 순서</h3>
<p>제품이 단순하든 복잡하든 CE 절차는 다음 7단계를 거칩니다(3단계는 고위험군에만 적용).</p>
<ol class="cl-tl">
<li><span class="n">01</span><span class="cl-ico cl-ico-doc"></span><b>적용 법령 확인</b>관련 지침·규정 전체 검토</li>
<li><span class="n">02</span><span class="cl-ico cl-ico-list"></span><b>요구사항 확인</b>법령 및 EN 표준 기준</li>
<li><span class="n">03</span><span class="cl-ico cl-ico-gov"></span><b>NB 요구 여부 확인</b>제3자 평가가 필수인가?</li>
<li><span class="n">04</span><span class="cl-ico cl-ico-test"></span><b>제품 평가</b>시험, 위험성 분석</li>
<li><span class="n">05</span><span class="cl-ico cl-ico-folder"></span><b>기술문서 작성</b>법령에 따라 10년 이상 보관</li>
<li><span class="n">06</span><span class="cl-ico cl-ico-sign"></span><b>EU DoC 서명</b>올바른 양식과 내용</li>
<li><span class="n">07</span><span class="cl-ico cl-ico-ce"></span><b>CE 마크 부착</b>필요 시 NB 번호 병기</li>
</ol>
<h3>추가 참고 자료</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>법적 근거: EU 조화 원칙</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-doc"></span>주요 적용 법령</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>공급망 내 책임</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-ce"></span>마크 부착 규칙</label>
<div class="cl-panels">
<div class="post-content">
<p>각국이 독자 표준을 만들어 무역 장벽이 생기지 않도록, EU는 안전·보건·환경 보호에 관한 필수 요구사항을 정한 조화 법령을 제정합니다. 요구사항을 충족하고 유효한 CE 마크를 부착한 제품에 대해 회원국은 판매 금지·제한이나 추가 기술 요구를 할 수 없습니다. 구분해야 할 두 가지 법령 형식은 다음과 같습니다:</p>
<table class="tbl"><thead><tr><th>형식</th><th>특징</th><th>예시</th></tr></thead><tbody>
<tr><td>지침(Directive)</td><td>적용 전에 각국 국내법으로 전환되어야 하며, 이전 세대 법령의 일반적인 형식입니다.</td><td>기계 2006/42/EC, LVD 2014/35/EU, EMC 2014/30/EU</td></tr>
<tr><td>규정(Regulation)</td><td>전환 절차 없이 EU 전역에 직접·동일하게 적용 — 새로운 세대 법령의 추세입니다.</td><td>기계 (EU) 2023/1230, MDR (EU) 2017/745, CPR (EU) 305/2011</td></tr>
</tbody></table></div>
<div class="post-content">
<p>하나의 제품은 보통 여러 법령의 적용을 동시에 받으며 모두 충족해야 합니다 — 예를 들어 전기를 사용하는 산업용 기계는 기계 규정, EMC, LVD, RoHS에 동시에 해당될 수 있습니다.</p>
<table class="tbl"><thead><tr><th>분야</th><th>법령</th><th>적용 범위 / 제품 예시</th></tr></thead><tbody>
<tr><td>기계류</td><td>기계 규정 (EU) 2023/1230 (2027년 1월 20일 시행)<br>기계 지침 2006/42/EC (해당 시점 이전 출시 기계)</td><td>기계, 안전 기능을 가진 안전 부품, 교체형 장비, 반제품 기계.</td></tr>
<tr><td>전기 안전</td><td>LVD 2014/35/EU<br>RoHS 2011/65/EU</td><td>LVD: 50–1000 V AC / 75–1500 V DC 전기기기. RoHS: 전자기기 내 유해물질(납, 수은, 카드뮴, Cr⁶⁺, PBB, PBDE, 프탈레이트) 제한.</td></tr>
<tr><td>전자파 적합성</td><td>EMC 2014/30/EU<br>RED 2014/53/EU</td><td>EMC: 과도한 전자파 방출 금지, 간섭 환경에서 정상 작동. RED: Wi-Fi/Bluetooth/GSM 탑재 제품.</td></tr>
<tr><td>개인 보호구</td><td>PPE (EU) 2016/425</td><td>안전모, 장갑, 보안경, 안전화 등 (Ⅲ등급은 인증기관 필수).</td></tr>
<tr><td>압력</td><td>PED 2014/68/EU<br>SPVD 2014/29/EU</td><td>보일러, 압력용기, 배관 — 위험도가 높을수록 제3자 요구사항이 엄격해집니다.</td></tr>
<tr><td>의료</td><td>MDR (EU) 2017/745<br>IVDR (EU) 2017/746</td><td>의료기기 및 체외진단 의료기기.</td></tr>
<tr><td>폭발성 분위기</td><td>ATEX 2014/34/EU</td><td>가연성 가스나 분진이 있는 구역에서 사용하는 장비.</td></tr>
<tr><td>건설 — 계량 — 소비재</td><td>CPR (EU) 305/2011<br>MID 2014/32/EU<br>GPSR (EU) 2023/988</td><td>건설 자재; 상거래용 계량기; 일반 소비자 제품 안전.</td></tr>
</tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>역할</th><th>규정 (EU) 2019/1020에 따른 주요 의무</th></tr></thead><tbody>
<tr><td>제조자</td><td>요구사항에 맞게 설계·제조; 적합성 평가 수행; 기술문서 작성; EU 적합성 선언서 서명; CE 마크 부착; 규정 기간 동안 서류 보관.</td></tr>
<tr><td>수입자</td><td>제조자의 의무 이행 여부 확인; 적합성 선언서 사본 보관; 제품에 자사 명칭과 주소 표시; 부적합 제품 수입 금지.</td></tr>
<tr><td>유통업자</td><td>적합한 제품만 판매; 적합성에 영향을 주는 경우 CE 마크가 부착된 제품을 변경하지 않음.</td></tr>
<tr><td>EU 내 대리인</td><td>EU 역외 제조자의 위임을 받아 서류를 보관하고 시장 감독기관과 협력 — 많은 법령에서 필수입니다.</td></tr>
</tbody></table></div>
<div class="post-content">
<div class="cl-rule"><img src="/marks/ce-mark-5mm.svg" alt="CE 마크 – 최소 높이 5 mm" width="235" height="120"><ul><li>명확하고 읽기 쉬우며 지워지지 않아야 함; 최소 높이 5 mm, 확대·축소 시 비율 유지.</li><li>제품에 부착; 불가능한 경우 — 명판에; 그것도 불가능한 경우 — 포장 및 첨부 서류에.</li><li>모든 적용 법령을 충족한 경우에만 부착 — 일부만 충족한 상태에서 부착하면 위반입니다.</li><li>CE 마크와 혼동될 수 있거나 마크의 식별성을 떨어뜨리는 문자·기호를 추가해서는 안 됩니다.</li></ul></div>
</div>
</div>
</div>
</div></div>
'),
       pt.hero_image = '/images/hero/europe-eu.jpg'
 WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ko';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINS的优势</div><h2>一个合作伙伴 ——<b>清晰的欧洲市场CE路线图。</b></h2></div>
<ul>
<li>专业的人做专业的事：团队熟悉欧盟法规和协调标准并持续更新——包括2027年1月20日生效的重大转换。</li>
<li>唯一联系窗口：从一开始就明确路线图，企业无需自行逐项摸索各项要求。</li>
<li>符合市场监管机构标准的文件：按照欧盟监管机构的审查思路编制，最大限度降低在口岸被质疑的风险。</li>
<li>不仅代办，更交付到手：企业获得完整的文件，并接受培训以便日后自行维护和更新。</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS服务</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-ce"></span><b>CE标志咨询</b><p>确定适用的欧盟指令和法规（机械法规、EMC、LVD、RoHS等）以及各产品线的CE标志路线图。</p><a class="cl-more" href="/zh/certification/europe/cemark" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>技术文件与EU DoC</b><p>指导按各项法规的正确格式和内容编制技术文件（Technical File）和欧盟符合性声明。</p><a class="cl-more" href="/zh/certification/europe/eu-technical-file" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>公告机构协调</b><p>针对必须由第三方评估的产品与公告机构（Notified Body）合作：从选择NB到解释评估结果。</p><a class="cl-more" href="/zh/certification/europe/eu-notified-body" target="_self">查看详情 ›</a></div>
<div><span class="cl-ico cl-ico-train"></span><b>CE培训</b><p>面向技术和出口团队的2–3小时“正确理解CE标志”课程，包含测验以及基于企业自身文件的实操练习。</p><a class="cl-more" href="/zh/certification/europe/eu-ce-training" target="_self">查看详情 ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>咨询<b>流程</b></h2>
<ol class="cl-flow wave">
<li><span class="n">01</span><b>确定要求</b><p>审查产品，确定适用的欧盟法规、EN标准及合格评定程序。成果：书面CE路线图。</p></li>
<li><span class="n">02</span><b>风险评估与技术文件</b><p>风险分析（符合ISO 12100），编制完整的技术文件：设计、测试证据、降低风险的措施。</p></li>
<li><span class="n">03</span><b>公告机构协调</b><p>对于必须由第三方评估的产品：准备提交文件，跟进测试和工厂审核，解释结果直至获得证书。</p></li>
<li><span class="n">04</span><b>符合性声明与加贴CE标志</b><p>按正确法规起草EU DoC，指导标志的正确位置和尺寸，交付完整文件以供存档。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">法规</div>
<h3>什么是CE标志？</h3>
<div class="cl-what"><p class="cl-lead">CE标志（Conformité Européenne）是制造商声明其产品符合所有相关欧盟法律要求。加贴CE标志即表示制造商签署了一项法律承诺：<i>“我确认本产品符合所适用欧盟法律的全部要求，并准备在主管机关要求时以文件加以证明。”</i></p><img class="cl-ce-mark" src="/marks/ce-mark.svg" alt="CE标志" width="140" height="100"></div>
<div class="cl-cmp">
<div class="ok"><b>✔ CE标志是……</b><ul><li>在整个EU/EEA自由流通的必要条件</li><li>由制造商负责的符合性声明</li><li>承诺满足所有适用法规，而不仅仅是一项</li><li>法规要求时附有公告机构的4位编号</li></ul></div>
<div class="no"><b>✘ CE标志不是……</b><ul><li>不是质量标志——不评定好坏</li><li>不是原产地标志——并不意味着“made in Europe”</li><li>并非在所有情况下都是认证——大多数产品由制造商自我评估</li><li>不是欧盟的“安全审批”标志——不存在颁发CE的“CE办公室”</li></ul></div>
</div>
<h3>合格评定顺序</h3>
<p>无论产品简单还是复杂，CE流程都要经过以下7个步骤（第3步仅适用于高风险类别）。</p>
<ol class="cl-tl">
<li><span class="n">01</span><span class="cl-ico cl-ico-doc"></span><b>确定适用法规</b>审查所有相关指令/法规</li>
<li><span class="n">02</span><span class="cl-ico cl-ico-list"></span><b>确定要求</b>依据法规和EN标准</li>
<li><span class="n">03</span><span class="cl-ico cl-ico-gov"></span><b>检查是否需要NB</b>是否必须由第三方评估？</li>
<li><span class="n">04</span><span class="cl-ico cl-ico-test"></span><b>评估产品</b>测试、风险分析</li>
<li><span class="n">05</span><span class="cl-ico cl-ico-folder"></span><b>编制技术文件</b>按法规保存≥10年</li>
<li><span class="n">06</span><span class="cl-ico cl-ico-sign"></span><b>签署EU DoC</b>正确的格式和内容</li>
<li><span class="n">07</span><span class="cl-ico cl-ico-ce"></span><b>加贴CE标志</b>需要时附NB编号</li>
</ol>
<h3>更多参考</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>法律依据：欧盟协调原则</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-doc"></span>主要适用法规</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>供应链中的责任</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-ce"></span>标志加贴规则</label>
<div class="cl-panels">
<div class="post-content">
<p>为避免各国自行制定标准造成贸易壁垒，欧盟颁布协调法规，规定安全、健康和环境保护方面的基本要求。符合要求并加贴有效CE标志的产品，成员国不得禁止、限制或增加技术要求。需要区分两种法规形式：</p>
<table class="tbl"><thead><tr><th>形式</th><th>特点</th><th>示例</th></tr></thead><tbody>
<tr><td>指令（Directive）</td><td>须先转化为各成员国国内法后才能适用；是上一代法规的常见形式。</td><td>机械 2006/42/EC、LVD 2014/35/EU、EMC 2014/30/EU</td></tr>
<tr><td>法规（Regulation）</td><td>无需转化，直接在全欧盟统一适用——新一代法规的趋势。</td><td>机械 (EU) 2023/1230、MDR (EU) 2017/745、CPR (EU) 305/2011</td></tr>
</tbody></table></div>
<div class="post-content">
<p>一种产品通常同时属于多项法规的范围，并须全部满足——例如，一台用电的工业机械可能同时适用机械法规、EMC、LVD和RoHS。</p>
<table class="tbl"><thead><tr><th>类别</th><th>法规</th><th>范围 / 产品示例</th></tr></thead><tbody>
<tr><td>机械</td><td>机械法规 (EU) 2023/1230（2027年1月20日起适用）<br>机械指令 2006/42/EC（在该日期前投放市场的机械）</td><td>机械、具有安全功能的安全部件、可互换设备、半成品机械。</td></tr>
<tr><td>电气安全</td><td>LVD 2014/35/EU<br>RoHS 2011/65/EU</td><td>LVD：50–1000 V AC / 75–1500 V DC电气设备。RoHS：限制电子设备中的有害物质（铅、汞、镉、Cr⁶⁺、PBB、PBDE、邻苯二甲酸酯）。</td></tr>
<tr><td>电磁兼容</td><td>EMC 2014/30/EU<br>RED 2014/53/EU</td><td>EMC：不产生过量干扰，并能在有干扰的环境中正常工作。RED：带Wi-Fi/蓝牙/GSM的产品。</td></tr>
<tr><td>个人防护装备</td><td>PPE (EU) 2016/425</td><td>安全帽、手套、护目镜、安全鞋等（III类须公告机构参与）。</td></tr>
<tr><td>压力</td><td>PED 2014/68/EU<br>SPVD 2014/29/EU</td><td>锅炉、压力容器、管道——风险越高，对第三方的要求越严格。</td></tr>
<tr><td>医疗</td><td>MDR (EU) 2017/745<br>IVDR (EU) 2017/746</td><td>医疗器械和体外诊断器械。</td></tr>
<tr><td>爆炸性环境</td><td>ATEX 2014/34/EU</td><td>在有可燃气体或粉尘区域使用的设备。</td></tr>
<tr><td>建筑——计量——消费品</td><td>CPR (EU) 305/2011<br>MID 2014/32/EU<br>GPSR (EU) 2023/988</td><td>建筑材料；贸易用计量器具；一般消费品安全。</td></tr>
</tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>角色</th><th>依据法规 (EU) 2019/1020 的主要义务</th></tr></thead><tbody>
<tr><td>制造商</td><td>按要求设计和制造；进行合格评定；编制技术文件；签署欧盟符合性声明；加贴CE标志；在规定期限内保存文件。</td></tr>
<tr><td>进口商</td><td>检查制造商是否已履行义务；保存符合性声明副本；在产品上标明自己的名称和地址；不进口不合规产品。</td></tr>
<tr><td>分销商</td><td>只销售合规产品；如影响符合性，不得改动带有CE标志的产品。</td></tr>
<tr><td>欧盟授权代表</td><td>受欧盟以外制造商委托保存文件并与市场监管机构合作——许多法规对此有强制要求。</td></tr>
</tbody></table></div>
<div class="post-content">
<div class="cl-rule"><img src="/marks/ce-mark-5mm.svg" alt="CE标志——最小高度5 mm" width="235" height="120"><ul><li>清晰、易读、不可擦除；最小高度5 mm，放大或缩小时保持比例。</li><li>加贴在产品上；无法加贴时——在铭牌上；仍无法时——在包装和随附文件上。</li><li>仅在满足所有适用法规后方可加贴——仅满足部分即加贴属于违规。</li><li>禁止添加可能与CE标志混淆或降低其可识别性的文字、符号。</li></ul></div>
</div>
</div>
</div>
</div></div>
'),
       pt.hero_image = '/images/hero/europe-eu.jpg'
 WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'zh';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Почему CERINS</div><h2>Один партнёр —<b>понятная дорожная карта CE для европейского рынка.</b></h2></div>
<ul>
<li>Нужные специалисты: команда хорошо знает законодательство ЕС и гармонизированные стандарты и постоянно следит за изменениями — включая масштабный переход, вступающий в силу 20.01.2027.</li>
<li>Единое контактное лицо: дорожная карта составляется с самого начала, и предприятию не нужно самостоятельно разбираться в требованиях одно за другим.</li>
<li>Документы по стандартам надзорных органов: составляются так, как их проверяют органы рыночного надзора ЕС, что снижает риск вопросов на границе.</li>
<li>Не просто делаем за вас, а передаём: предприятие получает полный комплект документов и обучение, чтобы самостоятельно поддерживать и обновлять их.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>Услуги CERINS</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-ce"></span><b>Консультации по маркировке CE</b><p>Определение применимых директив и регламентов ЕС (Регламент о машинах, EMC, LVD, RoHS…) и дорожной карты маркировки CE для каждой линейки продукции.</p><a class="cl-more" href="/ru/certification/europe/cemark" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Техническое досье и EU DoC</b><p>Помощь в подготовке технического досье и Декларации соответствия ЕС по правильной форме и содержанию для каждого акта.</p><a class="cl-more" href="/ru/certification/europe/eu-technical-file" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Взаимодействие с нотифицированным органом</b><p>Работа с нотифицированными органами для продукции, требующей оценки третьей стороной: от выбора NB до пояснения результатов оценки.</p><a class="cl-more" href="/ru/certification/europe/eu-notified-body" target="_self">Подробнее ›</a></div>
<div><span class="cl-ico cl-ico-train"></span><b>Обучение по CE</b><p>Курс «Правильное понимание маркировки CE» продолжительностью 2–3 часа для технических и экспортных специалистов, с тестом и практикой на документах самого предприятия.</p><a class="cl-more" href="/ru/certification/europe/eu-ce-training" target="_self">Подробнее ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>Процесс <b>консультирования</b></h2>
<ol class="cl-flow wave">
<li><span class="n">01</span><b>Определение требований</b><p>Анализ продукции, определение применимых актов ЕС и стандартов EN, процедуры оценки соответствия. Результат: письменная дорожная карта CE.</p></li>
<li><span class="n">02</span><b>Оценка рисков и техническое досье</b><p>Анализ рисков (в соответствии с ISO 12100), подготовка полного технического досье: конструкция, доказательства испытаний, меры по снижению рисков.</p></li>
<li><span class="n">03</span><b>Взаимодействие с нотифицированным органом</b><p>Для продукции с обязательной оценкой третьей стороной: подготовка заявки, сопровождение испытаний и аудита производства, пояснение результатов до получения сертификата.</p></li>
<li><span class="n">04</span><b>Декларация соответствия и маркировка CE</b><p>Подготовка EU DoC по нужному акту, рекомендации по месту и размеру знака, передача полного комплекта документов на хранение.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Регулирование</div>
<h3>Что такое знак CE?</h3>
<div class="cl-what"><p class="cl-lead">Знак CE (Conformité Européenne) — это заявление изготовителя о том, что продукция соответствует всем применимым правовым требованиям ЕС. Нанося знак CE, изготовитель берёт на себя юридическое обязательство: <i>«Я подтверждаю, что эта продукция отвечает всем требованиям применимого законодательства ЕС, и готов доказать это документами по запросу компетентного органа».</i></p><img class="cl-ce-mark" src="/marks/ce-mark.svg" alt="Знак CE" width="140" height="100"></div>
<div class="cl-cmp">
<div class="ok"><b>✔ Знак CE — это…</b><ul><li>Обязательное условие свободного обращения на всей территории ЕС/ЕЭЗ</li><li>Декларация соответствия под ответственность изготовителя</li><li>Обязательство выполнить все применимые акты, а не только один</li><li>С 4-значным номером нотифицированного органа, если этого требует акт</li></ul></div>
<div class="no"><b>✘ Знак CE — это не…</b><ul><li>Не знак качества — не оценивает «хорошо/плохо»</li><li>Не знак происхождения — не означает «made in Europe»</li><li>Не сертификация во всех случаях — большинство продукции оценивается изготовителем самостоятельно</li><li>Не «одобрение безопасности» ЕС — никакого «офиса CE», выдающего знак, не существует</li></ul></div>
</div>
<h3>Порядок оценки соответствия</h3>
<p>Независимо от сложности продукции, путь к CE проходит через следующие 7 шагов (шаг 3 применяется только к группам высокого риска).</p>
<ol class="cl-tl">
<li><span class="n">01</span><span class="cl-ico cl-ico-doc"></span><b>Определить акты</b>проверить все относящиеся директивы/регламенты</li>
<li><span class="n">02</span><span class="cl-ico cl-ico-list"></span><b>Определить требования</b>по актам и стандартам EN</li>
<li><span class="n">03</span><span class="cl-ico cl-ico-gov"></span><b>Проверить необходимость NB</b>обязательна ли третья сторона?</li>
<li><span class="n">04</span><span class="cl-ico cl-ico-test"></span><b>Оценить продукцию</b>испытания, анализ рисков</li>
<li><span class="n">05</span><span class="cl-ico cl-ico-folder"></span><b>Составить техническое досье</b>хранить ≥ 10 лет согласно акту</li>
<li><span class="n">06</span><span class="cl-ico cl-ico-sign"></span><b>Подписать EU DoC</b>правильная форма и содержание</li>
<li><span class="n">07</span><span class="cl-ico cl-ico-ce"></span><b>Нанести знак CE</b>с номером NB, если требуется</li>
</ol>
<h3>Дополнительная информация</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Правовая основа: принцип гармонизации ЕС</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-doc"></span>Основные применимые акты</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Ответственность в цепочке поставок</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-ce"></span>Правила нанесения знака</label>
<div class="cl-panels">
<div class="post-content">
<p>Чтобы национальные стандарты не создавали торговых барьеров, ЕС принимает гармонизированные акты с основными требованиями к безопасности, здоровью и охране окружающей среды. Государства-члены не вправе запрещать, ограничивать или вводить дополнительные технические требования к продукции, которая им соответствует и имеет действительный знак CE. Следует различать две формы актов:</p>
<table class="tbl"><thead><tr><th>Форма</th><th>Особенности</th><th>Примеры</th></tr></thead><tbody>
<tr><td>Директива (Directive)</td><td>Должна быть перенесена в национальное законодательство каждой страны до применения; распространённая форма актов прежнего поколения.</td><td>Машины 2006/42/EC, LVD 2014/35/EU, EMC 2014/30/EU</td></tr>
<tr><td>Регламент (Regulation)</td><td>Применяется напрямую и единообразно во всём ЕС без переноса — тенденция актов нового поколения.</td><td>Машины (EU) 2023/1230, MDR (EU) 2017/745, CPR (EU) 305/2011</td></tr>
</tbody></table></div>
<div class="post-content">
<p>Продукция часто подпадает под действие нескольких актов одновременно и должна соответствовать им всем — например, промышленная машина с электроприводом может одновременно подпадать под Регламент о машинах, EMC, LVD и RoHS.</p>
<table class="tbl"><thead><tr><th>Группа</th><th>Акт</th><th>Сфера / примеры продукции</th></tr></thead><tbody>
<tr><td>Машины</td><td>Регламент о машинах (EU) 2023/1230 (применяется с 20.01.2027)<br>Директива о машинах 2006/42/EC (машины, выпущенные на рынок до этой даты)</td><td>Машины, компоненты безопасности, сменное оборудование, частично завершённые машины.</td></tr>
<tr><td>Электробезопасность</td><td>LVD 2014/35/EU<br>RoHS 2011/65/EU</td><td>LVD: электрооборудование 50–1000 В переменного / 75–1500 В постоянного тока. RoHS: ограничение опасных веществ (свинец, ртуть, кадмий, Cr⁶⁺, PBB, PBDE, фталаты) в электронном оборудовании.</td></tr>
<tr><td>Электромагнитная совместимость</td><td>EMC 2014/30/EU<br>RED 2014/53/EU</td><td>EMC: отсутствие чрезмерных помех и корректная работа в среде с помехами. RED: продукция с Wi-Fi/Bluetooth/GSM.</td></tr>
<tr><td>Средства индивидуальной защиты</td><td>PPE (EU) 2016/425</td><td>Каски, перчатки, очки, защитная обувь… (для категории III обязателен нотифицированный орган).</td></tr>
<tr><td>Давление</td><td>PED 2014/68/EU<br>SPVD 2014/29/EU</td><td>Котлы, сосуды под давлением, трубопроводы — чем выше риск, тем строже требования к третьей стороне.</td></tr>
<tr><td>Медицина</td><td>MDR (EU) 2017/745<br>IVDR (EU) 2017/746</td><td>Медицинские изделия и изделия для диагностики in vitro.</td></tr>
<tr><td>Взрывоопасные среды</td><td>ATEX 2014/34/EU</td><td>Оборудование для зон с горючими газами или пылью.</td></tr>
<tr><td>Строительство — измерения — потребительские товары</td><td>CPR (EU) 305/2011<br>MID 2014/32/EU<br>GPSR (EU) 2023/988</td><td>Строительные материалы; средства измерений в торговле; общая безопасность потребительской продукции.</td></tr>
</tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Роль</th><th>Основные обязанности по Регламенту (EU) 2019/1020</th></tr></thead><tbody>
<tr><td>Изготовитель</td><td>Проектирование и производство по требованиям; оценка соответствия; техническое досье; подписание Декларации соответствия ЕС; нанесение знака CE; хранение документов в установленный срок.</td></tr>
<tr><td>Импортёр</td><td>Проверка выполнения обязанностей изготовителем; хранение копии Декларации соответствия; указание своего наименования и адреса на продукции; запрет ввоза несоответствующей продукции.</td></tr>
<tr><td>Дистрибьютор</td><td>Продаёт только соответствующую продукцию; не изменяет продукцию со знаком CE, если это влияет на соответствие.</td></tr>
<tr><td>Уполномоченный представитель в ЕС</td><td>Действует по поручению изготовителя из-за пределов ЕС: хранит документы и взаимодействует с органами надзора — обязателен по многим актам.</td></tr>
</tbody></table></div>
<div class="post-content">
<div class="cl-rule"><img src="/marks/ce-mark-5mm.svg" alt="Знак CE – минимальная высота 5 мм" width="235" height="120"><ul><li>Чётко, разборчиво, несмываемо; высота не менее 5 мм, с сохранением пропорций при увеличении/уменьшении.</li><li>На продукции; если невозможно — на табличке технических данных; если и это невозможно — на упаковке и сопроводительных документах.</li><li>Наносится только после выполнения всех применимых актов — нанесение при частичном соответствии является нарушением.</li><li>Запрещено добавлять надписи и символы, которые можно спутать со знаком CE или которые ухудшают его заметность.</li></ul></div>
</div>
</div>
</div>
</div></div>
'),
       pt.hero_image = '/images/hero/europe-eu.jpg'
 WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ru';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">Неліктен CERINS</div><h2>Бір серіктес —<b>еуропалық нарыққа арналған нақты CE жол картасы.</b></h2></div>
<ul>
<li>Білікті мамандар: ЕО заңнамасы мен үйлестірілген стандарттарды жақсы білетін, үнемі жаңартылып отыратын команда — 20.01.2027 бастап күшіне енетін ауқымды өзгерісті қоса алғанда.</li>
<li>Бірыңғай байланыс тұлғасы: жол картасы басынан бастап нақты жасалады, кәсіпорынға талаптарды бір-бірлеп өз бетінше іздеудің қажеті жоқ.</li>
<li>Нарықты қадағалау органдарының талабына сай құжаттар: ЕО қадағалау органдары тексеретін тәсілмен әзірленеді, шекарада сұрақ туындау қаупін азайтады.</li>
<li>Тек орындап қана қоймай, тапсырамыз: кәсіпорын толық құжаттар жиынтығын алады және оларды кейін өз бетінше жүргізу мен жаңартуға оқытылады.</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINS қызметтері</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-ce"></span><b>CE таңбалау бойынша кеңес</b><p>Әр өнім желісі үшін қолданылатын ЕО директивалары мен регламенттерін (Машиналар туралы регламент, EMC, LVD, RoHS…) және CE таңбалау жол картасын анықтау.</p><a class="cl-more" href="/kk/certification/europe/cemark" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>Техникалық құжаттама және EU DoC</b><p>Әр акт бойынша техникалық құжаттаманы және ЕО сәйкестік декларациясын дұрыс нысан мен мазмұнда дайындауға нұсқау беру.</p><a class="cl-more" href="/kk/certification/europe/eu-technical-file" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>Хабарланған органмен өзара іс-қимыл</b><p>Үшінші тарап бағалауы міндетті өнімдер бойынша хабарланған органдармен (Notified Body) жұмыс: NB таңдаудан бастап бағалау нәтижелерін түсіндіруге дейін.</p><a class="cl-more" href="/kk/certification/europe/eu-notified-body" target="_self">Толығырақ ›</a></div>
<div><span class="cl-ico cl-ico-train"></span><b>CE бойынша оқыту</b><p>Техникалық және экспорт мамандарына арналған 2–3 сағаттық «CE таңбалауын дұрыс түсіну» курсы, тест және кәсіпорынның өз құжаттарымен практика.</p><a class="cl-more" href="/kk/certification/europe/eu-ce-training" target="_self">Толығырақ ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>Кеңес беру <b>процесі</b></h2>
<ol class="cl-flow wave">
<li><span class="n">01</span><b>Талаптарды анықтау</b><p>Өнімді талдау, қолданылатын ЕО актілерін, EN стандарттарын және сәйкестікті бағалау рәсімін бекіту. Нәтиже: жазбаша CE жол картасы.</p></li>
<li><span class="n">02</span><b>Тәуекелді бағалау және техникалық құжаттама</b><p>Тәуекелдерді талдау (ISO 12100-ге сәйкес), толық техникалық құжаттама әзірлеу: конструкция, сынақ дәлелдері, тәуекелді азайту шаралары.</p></li>
<li><span class="n">03</span><b>Хабарланған органмен өзара іс-қимыл</b><p>Үшінші тарап бағалауы міндетті өнімдер үшін: өтінім құжаттарын дайындау, сынақтар мен зауыт аудитін қадағалау, сертификат алғанға дейін нәтижелерді түсіндіру.</p></li>
<li><span class="n">04</span><b>Сәйкестік декларациясы және CE таңбасын салу</b><p>Тиісті акт бойынша EU DoC дайындау, таңбаның дұрыс орны мен өлшемі бойынша нұсқау, сақтауға толық құжаттар жиынтығын тапсыру.</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">Реттеу</div>
<h3>CE таңбасы дегеніміз не?</h3>
<div class="cl-what"><p class="cl-lead">CE таңбасы (Conformité Européenne) — өнімнің ЕО-ның барлық тиісті құқықтық талаптарына сәйкес екені туралы өндірушінің мәлімдемесі. CE таңбасын салу арқылы өндіруші заңды міндеттемеге қол қояды: <i>«Мен бұл өнімнің қолданылатын ЕО заңнамасының барлық талаптарына сай екенін растаймын және құзыретті орган талап еткенде мұны құжаттармен дәлелдеуге дайынмын».</i></p><img class="cl-ce-mark" src="/marks/ce-mark.svg" alt="CE таңбасы" width="140" height="100"></div>
<div class="cl-cmp">
<div class="ok"><b>✔ CE таңбасы —…</b><ul><li>Бүкіл ЕО/ЕЭА аумағында еркін айналымның міндетті шарты</li><li>Өндірушінің жауапкершілігіндегі сәйкестік декларациясы</li><li>Бір ғана емес, барлық қолданылатын актілерді орындау міндеттемесі</li><li>Акт талап етсе, хабарланған органның 4 таңбалы нөмірімен бірге</li></ul></div>
<div class="no"><b>✘ CE таңбасы — бұл емес…</b><ul><li>Сапа белгісі емес — жақсы/жаман деп бағаламайды</li><li>Шығу тегі белгісі емес — «made in Europe» дегенді білдірмейді</li><li>Барлық жағдайда сертификаттау емес — өнімдердің көбін өндіруші өзі бағалайды</li><li>ЕО-ның «қауіпсіздік мақұлдауы» емес — CE беретін «CE кеңсесі» жоқ</li></ul></div>
</div>
<h3>Сәйкестікті бағалау реті</h3>
<p>Өнім қарапайым болсын, күрделі болсын, CE жолы келесі 7 қадамнан өтеді (3-қадам тек жоғары тәуекел топтарына қолданылады).</p>
<ol class="cl-tl">
<li><span class="n">01</span><span class="cl-ico cl-ico-doc"></span><b>Актілерді анықтау</b>барлық тиісті директивалар/регламенттерді қарау</li>
<li><span class="n">02</span><span class="cl-ico cl-ico-list"></span><b>Талаптарды анықтау</b>актілер мен EN стандарттары бойынша</li>
<li><span class="n">03</span><span class="cl-ico cl-ico-gov"></span><b>NB қажеттілігін тексеру</b>үшінші тарап міндетті ме?</li>
<li><span class="n">04</span><span class="cl-ico cl-ico-test"></span><b>Өнімді бағалау</b>сынақ, тәуекелді талдау</li>
<li><span class="n">05</span><span class="cl-ico cl-ico-folder"></span><b>Техникалық құжаттама жасау</b>акт бойынша ≥ 10 жыл сақтау</li>
<li><span class="n">06</span><span class="cl-ico cl-ico-sign"></span><b>EU DoC қол қою</b>дұрыс нысан мен мазмұн</li>
<li><span class="n">07</span><span class="cl-ico cl-ico-ce"></span><b>CE таңбасын салу</b>қажет болса NB нөмірімен</li>
</ol>
<h3>Қосымша ақпарат</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>Құқықтық негіз: ЕО үйлестіру қағидаты</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-doc"></span>Негізгі қолданылатын актілер</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>Жеткізу тізбегіндегі жауапкершілік</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-ce"></span>Таңба салу ережелері</label>
<div class="cl-panels">
<div class="post-content">
<p>Әр елдің өз стандарттары сауда кедергілерін тудырмауы үшін ЕО қауіпсіздік, денсаулық және қоршаған ортаны қорғау бойынша негізгі талаптарды белгілейтін үйлестірілген актілер қабылдайды. Талаптарға сай және жарамды CE таңбасы бар өнімге мүше мемлекеттер тыйым сала, шектей немесе қосымша техникалық талап қоя алмайды. Актілердің екі нысанын ажырату керек:</p>
<table class="tbl"><thead><tr><th>Нысаны</th><th>Ерекшеліктері</th><th>Мысалдар</th></tr></thead><tbody>
<tr><td>Директива (Directive)</td><td>Қолданар алдында әр елдің ұлттық заңнамасына енгізілуі тиіс; алдыңғы буын актілерінің кең тараған нысаны.</td><td>Машиналар 2006/42/EC, LVD 2014/35/EU, EMC 2014/30/EU</td></tr>
<tr><td>Регламент (Regulation)</td><td>Енгізусіз бүкіл ЕО-да тікелей және бірдей қолданылады — жаңа буын актілерінің үрдісі.</td><td>Машиналар (EU) 2023/1230, MDR (EU) 2017/745, CPR (EU) 305/2011</td></tr>
</tbody></table></div>
<div class="post-content">
<p>Бір өнім көбінесе бір мезгілде бірнеше актінің қолданылу аясына кіреді және бәріне сай болуы тиіс — мысалы, электрмен жұмыс істейтін өнеркәсіптік машина бір мезгілде Машиналар туралы регламентке, EMC, LVD және RoHS-қа жатуы мүмкін.</p>
<table class="tbl"><thead><tr><th>Топ</th><th>Акт</th><th>Қолданылу аясы / өнім мысалдары</th></tr></thead><tbody>
<tr><td>Машиналар</td><td>Машиналар туралы регламент (EU) 2023/1230 (20.01.2027 бастап қолданылады)<br>Машиналар туралы директива 2006/42/EC (осы күнге дейін нарыққа шығарылған машиналар)</td><td>Машиналар, қауіпсіздік компоненттері, ауыстырылатын жабдықтар, ішінара аяқталған машиналар.</td></tr>
<tr><td>Электр қауіпсіздігі</td><td>LVD 2014/35/EU<br>RoHS 2011/65/EU</td><td>LVD: 50–1000 В айнымалы / 75–1500 В тұрақты ток электр жабдықтары. RoHS: электрондық жабдықтардағы қауіпті заттарды (қорғасын, сынап, кадмий, Cr⁶⁺, PBB, PBDE, фталаттар) шектеу.</td></tr>
<tr><td>Электромагниттік үйлесімділік</td><td>EMC 2014/30/EU<br>RED 2014/53/EU</td><td>EMC: шамадан тыс кедергі тудырмау және кедергі бар ортада дұрыс жұмыс істеу. RED: Wi-Fi/Bluetooth/GSM бар өнімдер.</td></tr>
<tr><td>Жеке қорғаныс құралдары</td><td>PPE (EU) 2016/425</td><td>Дулығалар, қолғаптар, көзілдіріктер, қорғаныс аяқ киімі… (III санат үшін хабарланған орган міндетті).</td></tr>
<tr><td>Қысым</td><td>PED 2014/68/EU<br>SPVD 2014/29/EU</td><td>Қазандықтар, қысымды ыдыстар, құбырлар — тәуекел неғұрлым жоғары болса, үшінші тарапқа талап соғұрлым қатаң.</td></tr>
<tr><td>Медицина</td><td>MDR (EU) 2017/745<br>IVDR (EU) 2017/746</td><td>Медициналық бұйымдар және in vitro диагностикалық бұйымдар.</td></tr>
<tr><td>Жарылыс қаупі бар орта</td><td>ATEX 2014/34/EU</td><td>Жанғыш газ немесе шаң бар аймақтарда қолданылатын жабдықтар.</td></tr>
<tr><td>Құрылыс — өлшеу — тұтыну тауарлары</td><td>CPR (EU) 305/2011<br>MID 2014/32/EU<br>GPSR (EU) 2023/988</td><td>Құрылыс материалдары; саудада қолданылатын өлшеу құралдары; тұтыну өнімдерінің жалпы қауіпсіздігі.</td></tr>
</tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>Рөлі</th><th>(EU) 2019/1020 Регламенті бойынша негізгі міндеттер</th></tr></thead><tbody>
<tr><td>Өндіруші</td><td>Талаптарға сай жобалау және өндіру; сәйкестікті бағалау; техникалық құжаттама жасау; ЕО сәйкестік декларациясына қол қою; CE таңбасын салу; құжаттарды белгіленген мерзім сақтау.</td></tr>
<tr><td>Импорттаушы</td><td>Өндірушінің міндеттерін орындағанын тексеру; сәйкестік декларациясының көшірмесін сақтау; өнімге өз атауы мен мекенжайын көрсету; сәйкес емес тауарды әкелмеу.</td></tr>
<tr><td>Дистрибьютор</td><td>Тек сәйкес тауарды сатады; сәйкестікке әсер етсе, CE таңбасы бар өнімді өзгертпейді.</td></tr>
<tr><td>ЕО-дағы уәкілетті өкіл</td><td>ЕО-дан тыс өндірушінің тапсырмасымен құжаттарды сақтайды және нарықты қадағалау органдарымен әрекеттеседі — көптеген актілер бойынша міндетті.</td></tr>
</tbody></table></div>
<div class="post-content">
<div class="cl-rule"><img src="/marks/ce-mark-5mm.svg" alt="CE таңбасы – ең аз биіктігі 5 мм" width="235" height="120"><ul><li>Анық, оқылатын, өшірілмейтін; биіктігі кемінде 5 мм, үлкейткенде/кішірейткенде пропорция сақталады.</li><li>Өнімге; мүмкін болмаса — техникалық деректер тақтайшасына; ол да мүмкін болмаса — қаптамаға және ілеспе құжаттарға.</li><li>Барлық қолданылатын актілер орындалғанда ғана салынады — ішінара сәйкестікпен салу бұзушылық болып табылады.</li><li>CE таңбасымен шатастыруы мүмкін немесе оның көрінуін төмендететін жазулар мен белгілерді қосуға тыйым салынады.</li></ul></div>
</div>
</div>
</div>
</div></div>
'),
       pt.hero_image = '/images/hero/europe-eu.jpg'
 WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'kk';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id
   SET pt.content = JSON_QUOTE('<div class="cl-sec cl-why"><div class="cl-w">
<div><div class="cl-k">CERINSが選ばれる理由</div><h2>ひとつのパートナー ——<b>欧州市場への明確なCEロードマップ。</b></h2></div>
<ul>
<li>適材適所：EU法令と整合規格に精通したチームが継続的に情報を更新 — 2027年1月20日施行の大きな移行にも対応します。</li>
<li>単一の窓口：最初から明確なロードマップを作成するため、企業が要件を一つずつ手探りで確認する必要はありません。</li>
<li>市場監視当局の基準に沿った書類：EU監視当局の確認方法に合わせて作成し、国境での指摘リスクを最小限に抑えます。</li>
<li>代行だけでなく引き継ぎまで：企業は完成した書類一式を受け取り、今後自社で維持・更新できるよう研修を受けられます。</li>
</ul>
</div></div>
<div class="cl-sec cl-dark cl-svc"><div class="cl-w">
<h2>CERINSのサービス</h2>
<div class="cl-svc-grid n4">
<div><span class="cl-ico cl-ico-ce"></span><b>CEマーキング・コンサルティング</b><p>製品ラインごとに適用されるEU指令・規則（機械規則、EMC、LVD、RoHSなど）とCEマーキングのロードマップを特定します。</p><a class="cl-more" href="/ja/certification/europe/cemark" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-doc"></span><b>技術文書とEU DoC</b><p>法令ごとに正しい書式と内容で技術文書（Technical File）とEU適合宣言書を作成できるよう指導します。</p><a class="cl-more" href="/ja/certification/europe/eu-technical-file" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-gov"></span><b>ノーティファイドボディとの調整</b><p>第三者評価が必要な製品について、ノーティファイドボディ（Notified Body）と連携します：NBの選定から評価結果の説明まで。</p><a class="cl-more" href="/ja/certification/europe/eu-notified-body" target="_self">詳しく見る ›</a></div>
<div><span class="cl-ico cl-ico-train"></span><b>CE研修</b><p>技術・輸出担当者向けの2〜3時間の「CEマーキングを正しく理解する」講座。確認テストと自社書類を使った実習付きです。</p><a class="cl-more" href="/ja/certification/europe/eu-ce-training" target="_self">詳しく見る ›</a></div>
</div>
</div></div>
<div class="cl-sec cl-dark cl-steps"><div class="cl-w">
<h2>コンサルティング<b>プロセス</b></h2>
<ol class="cl-flow wave">
<li><span class="n">01</span><b>要件の特定</b><p>製品を確認し、適用されるEU法令、EN規格、適合性評価手続きを確定します。成果物：書面によるCEロードマップ。</p></li>
<li><span class="n">02</span><b>リスクアセスメントと技術文書</b><p>リスク分析（ISO 12100準拠）を行い、設計、試験エビデンス、リスク低減策を含む完全な技術文書を作成します。</p></li>
<li><span class="n">03</span><b>ノーティファイドボディとの調整</b><p>第三者評価が必要な製品：提出書類の準備、試験と工場審査のフォロー、認証書取得までの結果説明を行います。</p></li>
<li><span class="n">04</span><b>適合宣言とCEマーキング</b><p>該当法令に沿ってEU DoCを作成し、マークの正しい位置・サイズを指導し、保管用の完成書類一式をお渡しします。</p></li>
</ol>
</div></div>
<div class="cl-sec cl-legal"><div class="cl-w">
<div class="cl-k">規制</div>
<h3>CEマークとは？</h3>
<div class="cl-what"><p class="cl-lead">CEマーク（Conformité Européenne）は、製品が関連するすべてのEU法的要件に適合しているという製造者の宣言です。CEマークを表示することで、製造者は次の法的な約束に署名することになります：<i>「本製品が適用されるEU法令のすべての要件を満たしていることを確認し、所管当局から求められた場合には書類によりこれを証明する用意があります。」</i></p><img class="cl-ce-mark" src="/marks/ce-mark.svg" alt="CEマーク" width="140" height="100"></div>
<div class="cl-cmp">
<div class="ok"><b>✔ CEマークとは…</b><ul><li>EU/EEA全域での自由流通のための必須条件</li><li>製造者の責任による適合宣言</li><li>一つだけでなく、適用されるすべての法令を満たしているという約束</li><li>法令で求められる場合はノーティファイドボディの4桁番号を併記</li></ul></div>
<div class="no"><b>✘ CEマークではないもの…</b><ul><li>品質マークではない — 良し悪しを評価しない</li><li>原産地表示ではない — 「made in Europe」を意味しない</li><li>常に認証というわけではない — 大半の製品は製造者が自己評価</li><li>EUの「安全承認」マークではない — CEを発行する「CE事務所」は存在しない</li></ul></div>
</div>
<h3>適合性評価の手順</h3>
<p>製品が単純でも複雑でも、CEの道のりは次の7つのステップを経ます（ステップ3は高リスク群のみ）。</p>
<ol class="cl-tl">
<li><span class="n">01</span><span class="cl-ico cl-ico-doc"></span><b>法令の特定</b>関連するすべての指令・規則を確認</li>
<li><span class="n">02</span><span class="cl-ico cl-ico-list"></span><b>要件の特定</b>法令とEN規格から</li>
<li><span class="n">03</span><span class="cl-ico cl-ico-gov"></span><b>NB要否の確認</b>第三者評価は必須か？</li>
<li><span class="n">04</span><span class="cl-ico cl-ico-test"></span><b>製品の評価</b>試験、リスク分析</li>
<li><span class="n">05</span><span class="cl-ico cl-ico-folder"></span><b>技術文書の作成</b>法令に従い10年以上保管</li>
<li><span class="n">06</span><span class="cl-ico cl-ico-sign"></span><b>EU DoCへの署名</b>正しい書式と内容</li>
<li><span class="n">07</span><span class="cl-ico cl-ico-ce"></span><b>CEマークの表示</b>必要に応じてNB番号を併記</li>
</ol>
<h3>参考情報</h3>
<div class="cl-tabs">
<input type="radio" name="tra-cuu" id="tc1" checked><label for="tc1"><span class="cl-ico cl-ico-gov"></span>法的根拠：EUの整合化原則</label>
<input type="radio" name="tra-cuu" id="tc2"><label for="tc2"><span class="cl-ico cl-ico-doc"></span>主な適用法令</label>
<input type="radio" name="tra-cuu" id="tc3"><label for="tc3"><span class="cl-ico cl-ico-users"></span>サプライチェーンにおける責任</label>
<input type="radio" name="tra-cuu" id="tc4"><label for="tc4"><span class="cl-ico cl-ico-ce"></span>マーク表示のルール</label>
<div class="cl-panels">
<div class="post-content">
<p>各国が独自の規格を定めて貿易障壁が生じないよう、EUは安全・健康・環境保護に関する必須要件を定めた整合法令を制定しています。要件を満たし有効なCEマークを表示した製品について、加盟国は禁止・制限や追加の技術要件を課すことができません。区別すべき法令の形式は次の2つです：</p>
<table class="tbl"><thead><tr><th>形式</th><th>特徴</th><th>例</th></tr></thead><tbody>
<tr><td>指令（Directive）</td><td>適用前に各国の国内法へ置き換える必要があり、旧世代の法令で一般的な形式です。</td><td>機械 2006/42/EC、LVD 2014/35/EU、EMC 2014/30/EU</td></tr>
<tr><td>規則（Regulation）</td><td>国内法化を経ずにEU全域で直接かつ一律に適用 — 新世代の法令の傾向です。</td><td>機械 (EU) 2023/1230、MDR (EU) 2017/745、CPR (EU) 305/2011</td></tr>
</tbody></table></div>
<div class="post-content">
<p>一つの製品は通常、同時に複数の法令の対象となり、そのすべてを満たす必要があります — 例えば電気で動く産業機械は、機械規則、EMC、LVD、RoHSに同時に該当することがあります。</p>
<table class="tbl"><thead><tr><th>分野</th><th>法令</th><th>対象範囲／製品例</th></tr></thead><tbody>
<tr><td>機械</td><td>機械規則 (EU) 2023/1230（2027年1月20日適用）<br>機械指令 2006/42/EC（その日以前に上市された機械）</td><td>機械、安全機能を持つ安全部品、交換式装置、半完成機械。</td></tr>
<tr><td>電気安全</td><td>LVD 2014/35/EU<br>RoHS 2011/65/EU</td><td>LVD：50〜1000 V AC／75〜1500 V DCの電気機器。RoHS：電子機器中の有害物質（鉛、水銀、カドミウム、Cr⁶⁺、PBB、PBDE、フタル酸エステル）の制限。</td></tr>
<tr><td>電磁両立性</td><td>EMC 2014/30/EU<br>RED 2014/53/EU</td><td>EMC：過度な妨害を発生させず、妨害のある環境でも正常に動作すること。RED：Wi-Fi/Bluetooth/GSM搭載製品。</td></tr>
<tr><td>個人用保護具</td><td>PPE (EU) 2016/425</td><td>ヘルメット、手袋、保護メガネ、安全靴など（カテゴリーIIIはノーティファイドボディが必須）。</td></tr>
<tr><td>圧力</td><td>PED 2014/68/EU<br>SPVD 2014/29/EU</td><td>ボイラー、圧力容器、配管 — リスクが高いほど第三者要件が厳しくなります。</td></tr>
<tr><td>医療</td><td>MDR (EU) 2017/745<br>IVDR (EU) 2017/746</td><td>医療機器および体外診断用医療機器。</td></tr>
<tr><td>爆発性雰囲気</td><td>ATEX 2014/34/EU</td><td>可燃性ガスや粉じんのある区域で使用する機器。</td></tr>
<tr><td>建設 — 計量 — 消費財</td><td>CPR (EU) 305/2011<br>MID 2014/32/EU<br>GPSR (EU) 2023/988</td><td>建設資材；取引に用いる計量器；一般消費者製品の安全。</td></tr>
</tbody></table></div>
<div class="post-content">
<table class="tbl"><thead><tr><th>役割</th><th>規則 (EU) 2019/1020に基づく主な義務</th></tr></thead><tbody>
<tr><td>製造者</td><td>要件に沿った設計・製造；適合性評価の実施；技術文書の作成；EU適合宣言書への署名；CEマークの表示；規定期間の書類保管。</td></tr>
<tr><td>輸入者</td><td>製造者が義務を果たしているかの確認；適合宣言書の写しの保管；製品への自社名と住所の表示；不適合品を輸入しないこと。</td></tr>
<tr><td>販売業者</td><td>適合品のみを販売；適合性に影響する場合、CEマーク付き製品を改変しないこと。</td></tr>
<tr><td>EU域内の認定代理人</td><td>EU域外の製造者から委任を受け、書類を保管し市場監視当局と協力 — 多くの法令で必須です。</td></tr>
</tbody></table></div>
<div class="post-content">
<div class="cl-rule"><img src="/marks/ce-mark-5mm.svg" alt="CEマーク – 最低高さ5 mm" width="235" height="120"><ul><li>明瞭で読みやすく、消えないこと。高さは最低5 mm、拡大・縮小時も比率を維持。</li><li>製品に表示；不可能な場合 — 銘板に；それも不可能な場合 — 包装と添付書類に。</li><li>適用されるすべての法令を満たした場合にのみ表示 — 一部のみ満たした状態での表示は違反です。</li><li>CEマークと混同されるおそれのある文字・記号や、マークの視認性を下げるものを付け加えてはなりません。</li></ul></div>
</div>
</div>
</div>
</div></div>
'),
       pt.hero_image = '/images/hero/europe-eu.jpg'
 WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL AND pt.locale = 'ja';
SELECT pt.id, pt.locale, pt.hero_image, (JSON_UNQUOTE(pt.content) LIKE '%cl-sec%') AS landing
  FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'europe' AND p.template = 'certification' AND p.parent_id IS NULL;
