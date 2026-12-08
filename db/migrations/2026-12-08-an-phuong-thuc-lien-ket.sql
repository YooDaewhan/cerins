-- 0133: (1) an trang Phuong Thuc Danh Gia Su Phu Hop (vietnm-cr-methods), proxy.ts chuyen 301 sang trang Viet Nam;
--   (2) trang Chung Nhan > Viet Nam: bo nut Xem Chi Tiet, bang 8 phuong thuc theo trang chi tiet (TT 14/2026), 7 ngon ngu;
--   (3) bai Hang Rui Ro: cau dan sang trang Chung Nhan Viet Nam; (4) bai ISO 14000 KO: sua link /ko/news -> /news;
--   (5) bo/thay nguon khong chinh thong trong 4 bai tin (CCC, Amazon, EU MDR, ISO 20816). Brian duyet 08/12/2026.
--   Sao luu: bk_0133_pages, bk_0133_page_translations, bk_0133_posts. Hoan tac: -hoantac.sql.
SET NAMES utf8mb4;
CREATE TABLE IF NOT EXISTS bk_0133_pages AS SELECT * FROM pages WHERE template = 'certification' AND slug = 'vietnm-cr-methods';
CREATE TABLE IF NOT EXISTS bk_0133_page_translations AS SELECT pt.* FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.template = 'certification' AND p.slug = 'vietnam';
CREATE TABLE IF NOT EXISTS bk_0133_posts AS SELECT * FROM posts WHERE board_code = 'news' AND slug IN ('hang-rui-ro-trung-binh-rui-ro-cao-2026','iso-14000-tong-quan-ho-tieu-chuan','trung-quoc-ccc-16-san-pham-2027','amazon-cpsc-thu-hoi-hang-nguy-hiem-2026','eu-mdr-9-tieu-chuan-hai-hoa-2026','iso-20816-1-3-2026-machine-vibration');
UPDATE pages SET is_published = 0 WHERE template = 'certification' AND slug = 'vietnm-cr-methods';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(REPLACE(JSON_UNQUOTE(pt.content), '<p><a class="cl-more" href="/certification/vietnam/vietnm-cr-methods" target="_self">자세히 보기 ›</a></p>', ''), '<table class="tbl"><thead><tr><th>방식</th><th>평가 내용</th></tr></thead><tbody>
<tr><td>방식 1</td><td>제품 형식을 대표하는 샘플 시험.</td></tr>
<tr><td>방식 2</td><td>대표 샘플 시험; 시장에서 채취한 샘플 시험으로 사후관리.</td></tr>
<tr><td>방식 3</td><td>대표 샘플 시험; 생산 현장에서 채취한 샘플 시험으로 사후관리.</td></tr>
<tr><td>방식 4</td><td>대표 샘플 시험; 품질경영시스템(QMS) 평가 및 사후관리.</td></tr>
<tr><td>방식 5</td><td>대표 샘플 시험; 생산공정/QMS 평가; 생산 샘플과 시장 샘플 모두 사후관리.</td></tr>
<tr><td>방식 6</td><td>품질경영시스템 평가(형식 샘플 시험 없음).</td></tr>
<tr><td>방식 7</td><td>제품·상품 로트별 시험 및 평가.</td></tr>
<tr><td>방식 8</td><td>개별 단일 제품별 시험 및 평가.</td></tr>
</tbody></table>', '<table class="tbl"><thead><tr><th>방식</th><th>평가 내용</th></tr></thead><tbody>
<tr><td>방식 1</td><td>제품·상품의 형식 또는 종류를 대표하는 샘플 시험.</td></tr>
<tr><td>방식 2</td><td>대표 샘플 시험, 시장에서 채취한 샘플 시험을 통한 사후 감시.</td></tr>
<tr><td>방식 3</td><td>대표 샘플 시험 및 생산 공정 평가, 생산 현장에서 채취한 샘플 시험 및 생산 공정 평가를 통한 사후 감시.</td></tr>
<tr><td>방식 4</td><td>대표 샘플 시험 및 생산 공정 평가, 감시용 샘플은 생산 현장, 시장 또는 양쪽 모두에서 채취 가능.</td></tr>
<tr><td>방식 5</td><td>대표 샘플 시험과 생산 공정 또는 경영시스템 평가를 병행하며, 그에 상응하는 사후 감시 수행.</td></tr>
<tr><td>방식 6</td><td>경영시스템 평가 및 감시.</td></tr>
<tr><td>방식 7</td><td>제품·상품 로트 시험 및 평가.</td></tr>
<tr><td>방식 8</td><td>제품·상품 전수 시험 또는 검사.</td></tr>
</tbody></table>'))
 WHERE p.template = 'certification' AND p.slug = 'vietnam' AND pt.locale = 'ko' AND JSON_UNQUOTE(pt.content) LIKE '%vietnm-cr-methods%';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(REPLACE(JSON_UNQUOTE(pt.content), '<p><a class="cl-more" href="/en/certification/vietnam/vietnm-cr-methods" target="_self">View Details ›</a></p>', ''), '<table class="tbl"><thead><tr><th>Method</th><th>Assessment content</th></tr></thead><tbody>
<tr><td>Method 1</td><td>Testing of representative samples of the product type.</td></tr>
<tr><td>Method 2</td><td>Representative sample testing; surveillance by testing samples taken from the market.</td></tr>
<tr><td>Method 3</td><td>Representative sample testing; surveillance by testing samples taken at the production site.</td></tr>
<tr><td>Method 4</td><td>Representative sample testing; assessment and surveillance of the quality management system (QMS).</td></tr>
<tr><td>Method 5</td><td>Representative sample testing; assessment of the production process/QMS; surveillance of both production and market samples.</td></tr>
<tr><td>Method 6</td><td>Assessment of the quality management system (no type sample testing).</td></tr>
<tr><td>Method 7</td><td>Testing and assessment of each batch of products/goods.</td></tr>
<tr><td>Method 8</td><td>Testing and assessment of each individual product.</td></tr>
</tbody></table>', '<table class="tbl"><thead><tr><th>Method</th><th>Assessment content</th></tr></thead><tbody>
<tr><td>Method 1</td><td>Testing of a representative sample of a product or goods type/category.</td></tr>
<tr><td>Method 2</td><td>Testing of a representative sample; surveillance through testing of samples taken from the market.</td></tr>
<tr><td>Method 3</td><td>Testing of a representative sample and assessment of the production process; surveillance through sample testing and production process assessment, with samples taken at the production site.</td></tr>
<tr><td>Method 4</td><td>Testing of a representative sample and assessment of the production process; surveillance samples may be taken at the production site, from the market, or both.</td></tr>
<tr><td>Method 5</td><td>Testing of a representative sample combined with assessment of the production process or management system, with corresponding surveillance activities.</td></tr>
<tr><td>Method 6</td><td>Assessment and surveillance of the management system.</td></tr>
<tr><td>Method 7</td><td>Testing and assessment of a batch of products or goods.</td></tr>
<tr><td>Method 8</td><td>Testing or inspection of every product or item of goods.</td></tr>
</tbody></table>'))
 WHERE p.template = 'certification' AND p.slug = 'vietnam' AND pt.locale = 'en' AND JSON_UNQUOTE(pt.content) LIKE '%vietnm-cr-methods%';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(REPLACE(JSON_UNQUOTE(pt.content), '<p><a class="cl-more" href="/vi/certification/vietnam/vietnm-cr-methods" target="_self">Xem Chi Tiết ›</a></p>', ''), '<table class="tbl"><thead><tr><th>Phương thức</th><th>Nội dung đánh giá</th></tr></thead><tbody>
<tr><td>Phương thức 1</td><td>Thử nghiệm mẫu đại diện cho kiểu, loại sản phẩm.</td></tr>
<tr><td>Phương thức 2</td><td>Thử mẫu đại diện; giám sát bằng thử nghiệm mẫu lấy trên thị trường.</td></tr>
<tr><td>Phương thức 3</td><td>Thử mẫu đại diện; giám sát bằng thử nghiệm mẫu lấy tại nơi sản xuất.</td></tr>
<tr><td>Phương thức 4</td><td>Thử mẫu đại diện; đánh giá và giám sát hệ thống quản lý chất lượng (QMS).</td></tr>
<tr><td>Phương thức 5</td><td>Thử mẫu đại diện; đánh giá quá trình sản xuất/QMS; giám sát cả mẫu sản xuất lẫn mẫu thị trường.</td></tr>
<tr><td>Phương thức 6</td><td>Đánh giá hệ thống quản lý chất lượng (không thử mẫu kiểu loại).</td></tr>
<tr><td>Phương thức 7</td><td>Thử nghiệm và đánh giá theo từng lô sản phẩm, hàng hóa.</td></tr>
<tr><td>Phương thức 8</td><td>Thử nghiệm, đánh giá từng sản phẩm đơn chiếc.</td></tr>
</tbody></table>', '<table class="tbl"><thead><tr><th>Phương thức</th><th>Nội dung đánh giá</th></tr></thead><tbody>
<tr><td>Phương thức 1</td><td>Thử nghiệm mẫu đại diện cho kiểu hoặc loại sản phẩm, hàng hóa.</td></tr>
<tr><td>Phương thức 2</td><td>Thử nghiệm mẫu đại diện; giám sát bằng thử nghiệm mẫu lấy trên thị trường.</td></tr>
<tr><td>Phương thức 3</td><td>Thử nghiệm mẫu đại diện và đánh giá quá trình sản xuất; giám sát bằng thử nghiệm mẫu và đánh giá quá trình sản xuất, mẫu lấy tại nơi sản xuất.</td></tr>
<tr><td>Phương thức 4</td><td>Thử nghiệm mẫu đại diện và đánh giá quá trình sản xuất; mẫu giám sát có thể lấy tại nơi sản xuất, trên thị trường hoặc cả hai.</td></tr>
<tr><td>Phương thức 5</td><td>Thử nghiệm mẫu đại diện kết hợp đánh giá quá trình sản xuất hoặc hệ thống quản lý; có hoạt động giám sát tương ứng.</td></tr>
<tr><td>Phương thức 6</td><td>Đánh giá và giám sát hệ thống quản lý.</td></tr>
<tr><td>Phương thức 7</td><td>Thử nghiệm và đánh giá lô sản phẩm, hàng hóa.</td></tr>
<tr><td>Phương thức 8</td><td>Thử nghiệm hoặc giám định toàn bộ sản phẩm, hàng hóa.</td></tr>
</tbody></table>'))
 WHERE p.template = 'certification' AND p.slug = 'vietnam' AND pt.locale = 'vi' AND JSON_UNQUOTE(pt.content) LIKE '%vietnm-cr-methods%';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(REPLACE(JSON_UNQUOTE(pt.content), '<p><a class="cl-more" href="/ru/certification/vietnam/vietnm-cr-methods" target="_self">Подробнее ›</a></p>', ''), '<table class="tbl"><thead><tr><th>Схема</th><th>Содержание оценки</th></tr></thead><tbody>
<tr><td>Схема 1</td><td>Испытания репрезентативных образцов типа продукции.</td></tr>
<tr><td>Схема 2</td><td>Испытания репрезентативных образцов; надзор путём испытаний образцов, отобранных на рынке.</td></tr>
<tr><td>Схема 3</td><td>Испытания репрезентативных образцов; надзор путём испытаний образцов, отобранных на производстве.</td></tr>
<tr><td>Схема 4</td><td>Испытания репрезентативных образцов; оценка и надзор за системой менеджмента качества (СМК).</td></tr>
<tr><td>Схема 5</td><td>Испытания репрезентативных образцов; оценка производственного процесса/СМК; надзор за образцами с производства и с рынка.</td></tr>
<tr><td>Схема 6</td><td>Оценка системы менеджмента качества (без испытаний образцов типа).</td></tr>
<tr><td>Схема 7</td><td>Испытания и оценка каждой партии продукции/товаров.</td></tr>
<tr><td>Схема 8</td><td>Испытания и оценка каждого единичного изделия.</td></tr>
</tbody></table>', '<table class="tbl"><thead><tr><th>Схема</th><th>Содержание оценки</th></tr></thead><tbody>
<tr><td>Схема 1</td><td>Испытание типового образца, представляющего тип или вид продукции, товара.</td></tr>
<tr><td>Схема 2</td><td>Испытание типового образца; надзор путём испытания образцов, отобранных на рынке.</td></tr>
<tr><td>Схема 3</td><td>Испытание типового образца и оценка производственного процесса; надзор путём испытания образцов и оценки производственного процесса, образцы отбираются на месте производства.</td></tr>
<tr><td>Схема 4</td><td>Испытание типового образца и оценка производственного процесса; образцы для надзора могут отбираться на месте производства, на рынке или и там, и там.</td></tr>
<tr><td>Схема 5</td><td>Испытание типового образца в сочетании с оценкой производственного процесса или системы менеджмента; с соответствующим надзором.</td></tr>
<tr><td>Схема 6</td><td>Оценка системы менеджмента и надзор за ней.</td></tr>
<tr><td>Схема 7</td><td>Испытание и оценка партии продукции, товаров.</td></tr>
<tr><td>Схема 8</td><td>Испытание или экспертиза всей продукции, товаров.</td></tr>
</tbody></table>'))
 WHERE p.template = 'certification' AND p.slug = 'vietnam' AND pt.locale = 'ru' AND JSON_UNQUOTE(pt.content) LIKE '%vietnm-cr-methods%';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(REPLACE(JSON_UNQUOTE(pt.content), '<p><a class="cl-more" href="/kk/certification/vietnam/vietnm-cr-methods" target="_self">Толығырақ ›</a></p>', ''), '<table class="tbl"><thead><tr><th>Схема</th><th>Бағалау мазмұны</th></tr></thead><tbody>
<tr><td>1-схема</td><td>Өнім түрінің өкілді үлгілерін сынау.</td></tr>
<tr><td>2-схема</td><td>Өкілді үлгілерді сынау; нарықтан алынған үлгілерді сынау арқылы қадағалау.</td></tr>
<tr><td>3-схема</td><td>Өкілді үлгілерді сынау; өндіріс орнынан алынған үлгілерді сынау арқылы қадағалау.</td></tr>
<tr><td>4-схема</td><td>Өкілді үлгілерді сынау; сапа менеджменті жүйесін (СМЖ) бағалау және қадағалау.</td></tr>
<tr><td>5-схема</td><td>Өкілді үлгілерді сынау; өндіріс процесін/СМЖ бағалау; өндірістен және нарықтан алынған үлгілерді қадағалау.</td></tr>
<tr><td>6-схема</td><td>Сапа менеджменті жүйесін бағалау (түр үлгілерін сынаусыз).</td></tr>
<tr><td>7-схема</td><td>Өнімдер/тауарлардың әр партиясын сынау және бағалау.</td></tr>
<tr><td>8-схема</td><td>Әр жеке бұйымды сынау және бағалау.</td></tr>
</tbody></table>', '<table class="tbl"><thead><tr><th>Схема</th><th>Бағалау мазмұны</th></tr></thead><tbody>
<tr><td>1-схема</td><td>Өнімнің, тауардың түрін немесе типін білдіретін үлгіні сынау.</td></tr>
<tr><td>2-схема</td><td>Типтік үлгіні сынау; нарықтан алынған үлгілерді сынау арқылы қадағалау.</td></tr>
<tr><td>3-схема</td><td>Типтік үлгіні сынау және өндіріс процесін бағалау; үлгілерді сынау және өндіріс процесін бағалау арқылы қадағалау, үлгілер өндіріс орнында алынады.</td></tr>
<tr><td>4-схема</td><td>Типтік үлгіні сынау және өндіріс процесін бағалау; қадағалауға арналған үлгілер өндіріс орнында, нарықта немесе екеуінде де алынуы мүмкін.</td></tr>
<tr><td>5-схема</td><td>Типтік үлгіні сынау өндіріс процесін немесе менеджмент жүйесін бағалаумен бірге; тиісті қадағалаумен.</td></tr>
<tr><td>6-схема</td><td>Менеджмент жүйесін бағалау және қадағалау.</td></tr>
<tr><td>7-схема</td><td>Өнім, тауар партиясын сынау және бағалау.</td></tr>
<tr><td>8-схема</td><td>Барлық өнімді, тауарды сынау немесе сараптау.</td></tr>
</tbody></table>'))
 WHERE p.template = 'certification' AND p.slug = 'vietnam' AND pt.locale = 'kk' AND JSON_UNQUOTE(pt.content) LIKE '%vietnm-cr-methods%';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(REPLACE(JSON_UNQUOTE(pt.content), '<p><a class="cl-more" href="/zh/certification/vietnam/vietnm-cr-methods" target="_self">查看详情 ›</a></p>', ''), '<table class="tbl"><thead><tr><th>方式</th><th>评定内容</th></tr></thead><tbody>
<tr><td>方式1</td><td>对代表产品型号的样品进行检测。</td></tr>
<tr><td>方式2</td><td>代表样品检测；通过检测从市场抽取的样品进行监督。</td></tr>
<tr><td>方式3</td><td>代表样品检测；通过检测在生产场所抽取的样品进行监督。</td></tr>
<tr><td>方式4</td><td>代表样品检测；对质量管理体系（QMS）进行评定和监督。</td></tr>
<tr><td>方式5</td><td>代表样品检测；评定生产过程/QMS；同时监督生产样品和市场样品。</td></tr>
<tr><td>方式6</td><td>评定质量管理体系（不进行型式样品检测）。</td></tr>
<tr><td>方式7</td><td>按批次对产品、货物进行检测和评定。</td></tr>
<tr><td>方式8</td><td>对每件单一产品进行检测和评定。</td></tr>
</tbody></table>', '<table class="tbl"><thead><tr><th>方式</th><th>评定内容</th></tr></thead><tbody>
<tr><td>方式1</td><td>对代表产品、货物型号或类别的样品进行测试。</td></tr>
<tr><td>方式2</td><td>对代表性样品进行测试；通过测试市场抽取的样品进行监督。</td></tr>
<tr><td>方式3</td><td>对代表性样品进行测试并评估生产过程；通过测试在生产现场抽取的样品并评估生产过程进行监督。</td></tr>
<tr><td>方式4</td><td>对代表性样品进行测试并评估生产过程；监督样品可在生产现场、市场或两者同时抽取。</td></tr>
<tr><td>方式5</td><td>代表性样品测试结合生产过程或管理体系评估；并进行相应的监督。</td></tr>
<tr><td>方式6</td><td>管理体系的评估和监督。</td></tr>
<tr><td>方式7</td><td>对产品、货物批次进行测试和评估。</td></tr>
<tr><td>方式8</td><td>对全部产品、货物进行测试或检验。</td></tr>
</tbody></table>'))
 WHERE p.template = 'certification' AND p.slug = 'vietnam' AND pt.locale = 'zh' AND JSON_UNQUOTE(pt.content) LIKE '%vietnm-cr-methods%';
UPDATE page_translations pt JOIN pages p ON p.id = pt.page_id SET pt.content = JSON_QUOTE(REPLACE(REPLACE(JSON_UNQUOTE(pt.content), '<p><a class="cl-more" href="/ja/certification/vietnam/vietnm-cr-methods" target="_self">詳しく見る ›</a></p>', ''), '<table class="tbl"><thead><tr><th>方式</th><th>評価内容</th></tr></thead><tbody>
<tr><td>方式1</td><td>製品型式の代表サンプルの試験。</td></tr>
<tr><td>方式2</td><td>代表サンプルの試験；市場から採取したサンプルの試験による監視。</td></tr>
<tr><td>方式3</td><td>代表サンプルの試験；生産現場で採取したサンプルの試験による監視。</td></tr>
<tr><td>方式4</td><td>代表サンプルの試験；品質マネジメントシステム（QMS）の評価と監視。</td></tr>
<tr><td>方式5</td><td>代表サンプルの試験；生産工程／QMSの評価；生産サンプルと市場サンプルの両方の監視。</td></tr>
<tr><td>方式6</td><td>品質マネジメントシステムの評価（型式サンプル試験なし）。</td></tr>
<tr><td>方式7</td><td>製品・商品のロットごとの試験と評価。</td></tr>
<tr><td>方式8</td><td>個々の製品ごとの試験と評価。</td></tr>
</tbody></table>', '<table class="tbl"><thead><tr><th>方式</th><th>評価内容</th></tr></thead><tbody>
<tr><td>方式1</td><td>製品・商品の型式または種類を代表するサンプルの試験。</td></tr>
<tr><td>方式2</td><td>代表サンプルの試験。市場で採取したサンプルの試験による監視。</td></tr>
<tr><td>方式3</td><td>代表サンプルの試験および生産工程の評価。生産現場で採取したサンプルの試験と生産工程の評価による監視。</td></tr>
<tr><td>方式4</td><td>代表サンプルの試験および生産工程の評価。監視用サンプルは生産現場、市場またはその両方で採取可能。</td></tr>
<tr><td>方式5</td><td>代表サンプルの試験と生産工程またはマネジメントシステムの評価の組み合わせ。相応の監視を実施。</td></tr>
<tr><td>方式6</td><td>マネジメントシステムの評価および監視。</td></tr>
<tr><td>方式7</td><td>製品・商品ロットの試験および評価。</td></tr>
<tr><td>方式8</td><td>製品・商品の全数試験または検査。</td></tr>
</tbody></table>'))
 WHERE p.template = 'certification' AND p.slug = 'vietnam' AND pt.locale = 'ja' AND JSON_UNQUOTE(pt.content) LIKE '%vietnm-cr-methods%';
UPDATE posts SET content = REPLACE(content, '<p>Nội dung từng phương thức đánh giá xem tại trang <a href="/vi/certification/vietnam/vietnm-cr-methods" target="_self" rel="noopener noreferrer">Phương Thức Đánh Giá Sự Phù Hợp</a>.</p>', '<p>Nội dung từng phương thức đánh giá xem tại trang <a href="/vi/certification/vietnam" target="_self" rel="noopener noreferrer">Chứng Nhận Việt Nam</a>.</p>') WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'vi';
UPDATE posts SET content = REPLACE(content, '<p>The content of each assessment method is described on the <a href="/en/certification/vietnam/vietnm-cr-methods" target="_self" rel="noopener noreferrer">Conformity Assessment Methods</a> page.</p>', '<p>The content of each assessment method is described on the <a href="/en/certification/vietnam" target="_self" rel="noopener noreferrer">Vietnam Certification</a> page.</p>') WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'en';
UPDATE posts SET content = REPLACE(content, '<p>각 평가 방식의 내용은 <a href="/certification/vietnam/vietnm-cr-methods" target="_self" rel="noopener noreferrer">적합성 평가 방식</a> 페이지를 참조하십시오.</p>', '<p>각 평가 방식의 내용은 <a href="/certification/vietnam" target="_self" rel="noopener noreferrer">베트남 인증</a> 페이지를 참조하십시오.</p>') WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'ko';
UPDATE posts SET content = REPLACE(content, '<p>Содержание каждой схемы оценки см. на странице <a href="/ru/certification/vietnam/vietnm-cr-methods" target="_self" rel="noopener noreferrer">Схемы оценки соответствия</a>.</p>', '<p>Содержание каждой схемы оценки см. на странице <a href="/ru/certification/vietnam" target="_self" rel="noopener noreferrer">Сертификация во Вьетнаме</a>.</p>') WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'ru';
UPDATE posts SET content = REPLACE(content, '<p>Әр бағалау схемасының мазмұнын <a href="/kk/certification/vietnam/vietnm-cr-methods" target="_self" rel="noopener noreferrer">Сәйкестікті бағалау схемалары</a> бетінен қараңыз.</p>', '<p>Әр бағалау схемасының мазмұнын <a href="/kk/certification/vietnam" target="_self" rel="noopener noreferrer">Вьетнамдағы сертификаттау</a> бетінен қараңыз.</p>') WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'kk';
UPDATE posts SET content = REPLACE(content, '<p>各评估方式的具体内容请见<a href="/zh/certification/vietnam/vietnm-cr-methods" target="_self" rel="noopener noreferrer">合规评估方式</a>页面。</p>', '<p>各评估方式的具体内容请见<a href="/zh/certification/vietnam" target="_self" rel="noopener noreferrer">越南认证</a>页面。</p>') WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'zh';
UPDATE posts SET content = REPLACE(content, '<p>各評価方式の内容は<a href="/ja/certification/vietnam/vietnm-cr-methods" target="_self" rel="noopener noreferrer">適合性評価方式</a>のページをご覧ください。</p>', '<p>各評価方式の内容は<a href="/ja/certification/vietnam" target="_self" rel="noopener noreferrer">ベトナム認証</a>のページをご覧ください。</p>') WHERE board_code = 'news' AND slug = 'hang-rui-ro-trung-binh-rui-ro-cao-2026' AND locale = 'ja';
UPDATE posts SET content = REPLACE(content, 'href="/ko/news/', 'href="/news/') WHERE board_code = 'news' AND slug = 'iso-14000-tong-quan-ho-tieu-chuan' AND locale = 'ko';
UPDATE posts SET content = REGEXP_REPLACE(content, '[ ]?[(（]<a [^>]*href="[^"]*people\\.com\\.cn[^"]*"[^>]*>((?!</a>).)*</a>[)）]', '') WHERE board_code = 'news' AND slug = 'trung-quoc-ccc-16-san-pham-2027';
UPDATE posts SET content = REGEXP_REPLACE(content, '[ ]?[(（]<a [^>]*href="[^"]*chnbctc\\.com[^"]*"[^>]*>((?!</a>).)*</a>[)）]', '') WHERE board_code = 'news' AND slug = 'trung-quoc-ccc-16-san-pham-2027';
UPDATE posts SET content = REGEXP_REPLACE(content, '[ ]?[(（]<a [^>]*href="[^"]*inquirer\\.net[^"]*"[^>]*>((?!</a>).)*</a>[)）]', '') WHERE board_code = 'news' AND slug = 'amazon-cpsc-thu-hoi-hang-nguy-hiem-2026';
UPDATE posts SET content = REGEXP_REPLACE(content, '[ ]?[(（]<a [^>]*href="[^"]*prnewswire\\.com[^"]*"[^>]*>((?!</a>).)*</a>[)）]', '') WHERE board_code = 'news' AND slug = 'amazon-cpsc-thu-hoi-hang-nguy-hiem-2026';
UPDATE posts SET content = REGEXP_REPLACE(content, '[ ]?[(（]<a [^>]*href="[^"]*foley\\.com[^"]*"[^>]*>((?!</a>).)*</a>[)）]', '') WHERE board_code = 'news' AND slug = 'amazon-cpsc-thu-hoi-hang-nguy-hiem-2026';
UPDATE posts SET content = REGEXP_REPLACE(content, '[ ]?[(（]<a [^>]*href="[^"]*consumerfed\\.org[^"]*"[^>]*>((?!</a>).)*</a>[)）]', '') WHERE board_code = 'news' AND slug = 'amazon-cpsc-thu-hoi-hang-nguy-hiem-2026';
UPDATE posts SET content = REGEXP_REPLACE(content, '<a ([^>]*)href="[^"]*lovguiden\\.dk/en/det\\-offentlige/eur\\-lex\\-eu\\-tidende/2026\\-11\\-10\\-eu\\-updates\\-harmonised[^"]*"([^>]*)>((?!</a>).)*</a>', '<a \\1href="https://eur-lex.europa.eu/eli/dec_impl/2026/2479/oj"\\2>EUR-Lex 2026/2479</a>') WHERE board_code = 'news' AND slug = 'eu-mdr-9-tieu-chuan-hai-hoa-2026';
UPDATE posts SET content = REGEXP_REPLACE(content, '<a ([^>]*)href="[^"]*lovguiden\\.dk/en/det\\-offentlige/eur\\-lex\\-eu\\-tidende/2026\\-11\\-10\\-eu\\-adopts\\-new\\-radiation[^"]*"([^>]*)>((?!</a>).)*</a>', '<a \\1href="https://eur-lex.europa.eu/eli/dec_impl/2026/2481/oj"\\2>EUR-Lex 2026/2481</a>') WHERE board_code = 'news' AND slug = 'eu-mdr-9-tieu-chuan-hai-hoa-2026';
UPDATE posts SET content = REGEXP_REPLACE(content, '<a ([^>]*)href="[^"]*webstore\\.ansi\\.org[^"]*"([^>]*)>((?!</a>).)*</a>', '<a \\1href="https://www.iso.org/standard/89922.html"\\2>ISO – ISO 20816-3:2026</a>') WHERE board_code = 'news' AND slug = 'iso-20816-1-3-2026-machine-vibration';
-- Kiem tra: tat ca cot phai la 0
SELECT 'trang_an' AS muc, COUNT(*) AS con FROM pages WHERE slug = 'vietnm-cr-methods' AND is_published = 1 UNION ALL SELECT 'link_trang_vn', COUNT(*) FROM page_translations pt JOIN pages p ON p.id = pt.page_id WHERE p.slug = 'vietnam' AND JSON_UNQUOTE(pt.content) LIKE '%vietnm-cr-methods%' UNION ALL SELECT 'link_bai', COUNT(*) FROM posts WHERE content LIKE '%vietnm-cr-methods%' UNION ALL SELECT 'ko_news', COUNT(*) FROM posts WHERE locale = 'ko' AND content LIKE '%href="/ko/%' UNION ALL SELECT 'nguon_ngoai', COUNT(*) FROM posts WHERE content REGEXP 'people\\.com\\.cn|chnbctc|inquirer\\.net|prnewswire|foley\\.com|consumerfed|lovguiden|webstore\\.ansi';
