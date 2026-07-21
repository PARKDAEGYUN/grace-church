-- Sync intro pages from thegracechurch.co.kr
UPDATE page_contents SET title = '교회소개', body_html = '<h2>교회소개</h2>
<p><img class="intro-hero-img" src="https://img.rh2.kr/solution/soojoo/sub01/01_01a.jpg" alt="은혜교회"></p>
<dl class="intro-info-list">
  <dt>소속 교단</dt>
  <dd>은혜교회는 한국에 수많은 교단들 가운데 대한예수교장로회(백석) 교단에 소속되어 있으며, 백석 교단은 글로벌 대학의 리더인 백석대학교·백석문화대학·백석예술대학·백석신학교를 가지고 있는 한국 굴지의 교단입니다. 우리 교회는 부천노회에 소속되어 있습니다.</dd>
  <dt>교회 역사</dt>
  <dd>은혜교회는 1986년 6월 22일 부천시 오정구 고강본동 394번지 상가 2층에서 박인걸 목사님 가족에 의하여 설립되었으며, 처음에는 세상이 등불이 되라는 의미로 「등불교회」로 불려졌습니다. 1993년 예배당을 건축하고 수주로변에 위치하여 수주중앙교회로 개명하여 28년간 한 곳에서 부흥하였습니다. 하나님의 섭리와 뜻 안에서 2021년 1월 24일 부천시 도당동에 있는 참사랑교회를 매입하고 두 교회가 통합하였으며, 은혜교회로 명칭을 변경하게 되었습니다.</dd>
  <dt>은혜교회의 특징</dt>
  <dd>선교, 교육, 봉사, 성도의 교제, 예배를 교회 존재의 기본 이념으로 하지만 담임목사님의 목회 철학에 따라 교육 목회에 중점을 두는 교회입니다. G5시스템으로 운영되며 새가족이 등록하여 단계별로 제자훈련과 사역훈련을 통하여 「온전한 성도가 되게 하며」(엡4:12) 「그리스도의 몸을 세우는 교회」(엡4:12)입니다.<br><br>목회 중심은 <strong class="intro-em">「오직 주님(The only Lord)이며 하나님의 영광을 나타내고 영혼을 구원하는 일에 최선을 다하는 교회」</strong>입니다.</dd>
</dl>
<div class="intro-photo-grid">
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_01b.jpg" alt="은혜교회"><figcaption></figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_01c.jpg" alt="은혜교회"><figcaption></figcaption></figure>
</div>
<div class="intro-vision-box">
  <h3>은혜교회의 비전</h3>
  <h4>Ⅰ. 은혜교회 목회 텍스트 (마28:19-20, 엡4:12)</h4>
  <p>교회가 존재하는 목적은 첫째, 복음전파와 영혼구원입니다. 「너희는 가서 모든 족속으로 제자를 삼아…」(마28:19-20) 둘째, 교회의 구성원이 된 성도를 양육하여 다시 복음전도의 사역자로 만드는 일입니다. 「성도를 온전케 하며… 그리스도의 몸을 세우려 하심이라.」(엡4:12)</p>
  <h4>Ⅱ. 은혜교회가 추구하는 공동체상</h4>
  <p>① 훈련 공동체 / ② 제자 공동체 / ③ 비전 공동체 / ④ 가족 공동체 / ⑤ 전도 공동체</p>
  <h4>Ⅲ. 은혜교회가 지향하는 이상적 목회</h4>
  <ul>
    <li><strong>교육 목회</strong> — 사람을 변화시키는 일은 성령의 능력과 교회 교육을 통해서만 가능하다고 믿습니다.</li>
    <li><strong>균형 목회</strong> — 건강한 자아상, 건강한 가정관, 건강한 직업관을 세웁니다.</li>
    <li><strong>사람을 변화시키는 목회</strong> — 「그런즉 그리스도 안에 있으면 누구든지 새로운 피조물이라…」(고후5:17)</li>
  </ul>
  <h4>Ⅳ. 건강한 교회를 만들기 위한 전략</h4>
  <p>권한을 부여하는 리더십 · 은사 활용 사역 · 열정 있는 영성 · 기능적인 조직 · 영감 있는 예배 · 최선을 다하는 전도 · 영적인 소그룹 · 사랑이 넘치는 공동체</p>
  <h4>Ⅴ. 은혜교회 비전(Vision)</h4>
  <p>① 생활 속에서 믿음을 실천하는 교회(약2:17) · ② 해마다 선교 지역을 확대해 가는 교회(막16:15) · ③ 지역 사회를 봉사하는 교회(엡4:12) · ④ 교육을 통하여 주님의 제자를 양성하는 교회(마28:19)</p>
  <h4>Ⅵ. 비전을 이루기 위한 전략</h4>
  <p>전 교인 제자훈련 · 구역(셀) 사역 우선 · 중보기도 · 각종 전도 프로그램 · 청소년·청년을 미래 사역 자산으로 · 기도 프로그램 활성화 · 즐겁게 섬기는 교회 · 은혜가 충만한 찬양</p>
</div>', updated_at = CURRENT_TIMESTAMP WHERE slug = 'intro';
INSERT INTO page_contents (slug, title, body_html, updated_at) SELECT 'intro', '교회소개', '<h2>교회소개</h2>
<p><img class="intro-hero-img" src="https://img.rh2.kr/solution/soojoo/sub01/01_01a.jpg" alt="은혜교회"></p>
<dl class="intro-info-list">
  <dt>소속 교단</dt>
  <dd>은혜교회는 한국에 수많은 교단들 가운데 대한예수교장로회(백석) 교단에 소속되어 있으며, 백석 교단은 글로벌 대학의 리더인 백석대학교·백석문화대학·백석예술대학·백석신학교를 가지고 있는 한국 굴지의 교단입니다. 우리 교회는 부천노회에 소속되어 있습니다.</dd>
  <dt>교회 역사</dt>
  <dd>은혜교회는 1986년 6월 22일 부천시 오정구 고강본동 394번지 상가 2층에서 박인걸 목사님 가족에 의하여 설립되었으며, 처음에는 세상이 등불이 되라는 의미로 「등불교회」로 불려졌습니다. 1993년 예배당을 건축하고 수주로변에 위치하여 수주중앙교회로 개명하여 28년간 한 곳에서 부흥하였습니다. 하나님의 섭리와 뜻 안에서 2021년 1월 24일 부천시 도당동에 있는 참사랑교회를 매입하고 두 교회가 통합하였으며, 은혜교회로 명칭을 변경하게 되었습니다.</dd>
  <dt>은혜교회의 특징</dt>
  <dd>선교, 교육, 봉사, 성도의 교제, 예배를 교회 존재의 기본 이념으로 하지만 담임목사님의 목회 철학에 따라 교육 목회에 중점을 두는 교회입니다. G5시스템으로 운영되며 새가족이 등록하여 단계별로 제자훈련과 사역훈련을 통하여 「온전한 성도가 되게 하며」(엡4:12) 「그리스도의 몸을 세우는 교회」(엡4:12)입니다.<br><br>목회 중심은 <strong class="intro-em">「오직 주님(The only Lord)이며 하나님의 영광을 나타내고 영혼을 구원하는 일에 최선을 다하는 교회」</strong>입니다.</dd>
</dl>
<div class="intro-photo-grid">
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_01b.jpg" alt="은혜교회"><figcaption></figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_01c.jpg" alt="은혜교회"><figcaption></figcaption></figure>
</div>
<div class="intro-vision-box">
  <h3>은혜교회의 비전</h3>
  <h4>Ⅰ. 은혜교회 목회 텍스트 (마28:19-20, 엡4:12)</h4>
  <p>교회가 존재하는 목적은 첫째, 복음전파와 영혼구원입니다. 「너희는 가서 모든 족속으로 제자를 삼아…」(마28:19-20) 둘째, 교회의 구성원이 된 성도를 양육하여 다시 복음전도의 사역자로 만드는 일입니다. 「성도를 온전케 하며… 그리스도의 몸을 세우려 하심이라.」(엡4:12)</p>
  <h4>Ⅱ. 은혜교회가 추구하는 공동체상</h4>
  <p>① 훈련 공동체 / ② 제자 공동체 / ③ 비전 공동체 / ④ 가족 공동체 / ⑤ 전도 공동체</p>
  <h4>Ⅲ. 은혜교회가 지향하는 이상적 목회</h4>
  <ul>
    <li><strong>교육 목회</strong> — 사람을 변화시키는 일은 성령의 능력과 교회 교육을 통해서만 가능하다고 믿습니다.</li>
    <li><strong>균형 목회</strong> — 건강한 자아상, 건강한 가정관, 건강한 직업관을 세웁니다.</li>
    <li><strong>사람을 변화시키는 목회</strong> — 「그런즉 그리스도 안에 있으면 누구든지 새로운 피조물이라…」(고후5:17)</li>
  </ul>
  <h4>Ⅳ. 건강한 교회를 만들기 위한 전략</h4>
  <p>권한을 부여하는 리더십 · 은사 활용 사역 · 열정 있는 영성 · 기능적인 조직 · 영감 있는 예배 · 최선을 다하는 전도 · 영적인 소그룹 · 사랑이 넘치는 공동체</p>
  <h4>Ⅴ. 은혜교회 비전(Vision)</h4>
  <p>① 생활 속에서 믿음을 실천하는 교회(약2:17) · ② 해마다 선교 지역을 확대해 가는 교회(막16:15) · ③ 지역 사회를 봉사하는 교회(엡4:12) · ④ 교육을 통하여 주님의 제자를 양성하는 교회(마28:19)</p>
  <h4>Ⅵ. 비전을 이루기 위한 전략</h4>
  <p>전 교인 제자훈련 · 구역(셀) 사역 우선 · 중보기도 · 각종 전도 프로그램 · 청소년·청년을 미래 사역 자산으로 · 기도 프로그램 활성화 · 즐겁게 섬기는 교회 · 은혜가 충만한 찬양</p>
</div>', CURRENT_TIMESTAMP FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM page_contents WHERE slug = 'intro');
UPDATE page_contents SET title = '담임목사님', body_html = '<h2>담임목사님</h2>
<div class="intro-pastor-layout">
  <img class="intro-pastor-photo" src="https://img.rh2.kr/solution/soojoo/sub01/01_03a.jpg" alt="박대선 목사">
  <div>
    <p class="intro-quote">「<span>은혜</span>교회 홈페이지에 방문하심을 진심으로 환영합니다.」</p>
    <p class="intro-em">우리 주 예수 그리스도의 은혜와 하나님의 크신 사랑과 성령의 인도하심이 주님을 사랑하고 교회를 사랑하는 모든 분들 위에 충만하시기를 기원합니다.</p>
    <p>은혜교회는 부천시 도당동에 소재하여 있으며 1986년은 아직 농촌에 가깝던 마을이 도시로 탈바꿈하던 때에 작은 개척교회로 시작하여 오늘에 이르렀습니다. 1대 목사님인 박인걸 목사님은 하나님의 특별한 부르심이 있어 신학을 공부하고 이곳으로 인도를 받아 교회를 세우게 되었고, 영적인 목회·가르치는 목회·영혼을 구원하는 목회의 특별한 목회 철학을 가지고 수주중앙교회를 35년간 아름답게 목회해 오셨습니다. 목회 정년이 되어 2대 목사님 박대선 목사님을 세우시고, 이후 교회명을 은혜교회로 변경하여 사용하게 되었으며, 박대선 담임목사님은 새로운 리더십과 목회 철학으로 은혜교회 지체들을 열심히 섬기고 계십니다.</p>
    <p class="intro-em">은혜교회는 예배에 영감이 있고 찬양이 뜨거우며 성령이 충만한 기도가 있고, 교회를 찾아오는 성도들에게 영적인 만족을 주는 교회입니다.</p>
    <p>삶의 곤고한 문제들을 가지고 찾아오시는 분들은 영적 해결을 받으며 은혜와 진리가 충만한 경험을 하게 됩니다. 지역에 존재하는 교회는 그 지역사회를 섬기고 지역주민들을 첫 번째 구원의 대상으로 삼아 지역사회를 복음화하는 것이 우선이라고 생각하여 각종 프로그램으로 지역주민들을 섬기고 있으며, 더 나아가 민족 복음화·세계 선교에 이바지하는 교회로 성장해 가고 있습니다.</p>
    <p>우리 은혜교회를 위하여 많이 기도해 주시고 애정과 관심을 가져 주시기 바라며, 좋은 교회를 찾고 계신 분들이 계시다면 언제라도 방문해 주시면 감사하겠습니다.</p>
    <p class="intro-sign">은혜교회 <strong>박대선 목사</strong></p>
  </div>
</div>
<h3>박대선 목사님 약력</h3>
<div class="intro-pastor-profile">
  <img src="https://img.rh2.kr/solution/soojoo/sub01/01_03b.jpg" alt="박대선 목사">
  <ul>
    <li>한성대학교 영어영문학사(BA)</li>
    <li>광운대 경영대학원 경영학석사(MBA)</li>
    <li>백석대 신학대학원 목회학석사(M.Div)</li>
    <li>백석대 기독교전문대학원 신학석사(Th.M)</li>
    <li>백석대 기독교전문대학원 신학박사(Ph.D)</li>
    <li>백석예술대학교 교양학부 교수</li>
    <li>월드비전 임원</li>
    <li>은혜교회 담임목사</li>
  </ul>
</div>', updated_at = CURRENT_TIMESTAMP WHERE slug = 'intro-pastor';
INSERT INTO page_contents (slug, title, body_html, updated_at) SELECT 'intro-pastor', '담임목사님', '<h2>담임목사님</h2>
<div class="intro-pastor-layout">
  <img class="intro-pastor-photo" src="https://img.rh2.kr/solution/soojoo/sub01/01_03a.jpg" alt="박대선 목사">
  <div>
    <p class="intro-quote">「<span>은혜</span>교회 홈페이지에 방문하심을 진심으로 환영합니다.」</p>
    <p class="intro-em">우리 주 예수 그리스도의 은혜와 하나님의 크신 사랑과 성령의 인도하심이 주님을 사랑하고 교회를 사랑하는 모든 분들 위에 충만하시기를 기원합니다.</p>
    <p>은혜교회는 부천시 도당동에 소재하여 있으며 1986년은 아직 농촌에 가깝던 마을이 도시로 탈바꿈하던 때에 작은 개척교회로 시작하여 오늘에 이르렀습니다. 1대 목사님인 박인걸 목사님은 하나님의 특별한 부르심이 있어 신학을 공부하고 이곳으로 인도를 받아 교회를 세우게 되었고, 영적인 목회·가르치는 목회·영혼을 구원하는 목회의 특별한 목회 철학을 가지고 수주중앙교회를 35년간 아름답게 목회해 오셨습니다. 목회 정년이 되어 2대 목사님 박대선 목사님을 세우시고, 이후 교회명을 은혜교회로 변경하여 사용하게 되었으며, 박대선 담임목사님은 새로운 리더십과 목회 철학으로 은혜교회 지체들을 열심히 섬기고 계십니다.</p>
    <p class="intro-em">은혜교회는 예배에 영감이 있고 찬양이 뜨거우며 성령이 충만한 기도가 있고, 교회를 찾아오는 성도들에게 영적인 만족을 주는 교회입니다.</p>
    <p>삶의 곤고한 문제들을 가지고 찾아오시는 분들은 영적 해결을 받으며 은혜와 진리가 충만한 경험을 하게 됩니다. 지역에 존재하는 교회는 그 지역사회를 섬기고 지역주민들을 첫 번째 구원의 대상으로 삼아 지역사회를 복음화하는 것이 우선이라고 생각하여 각종 프로그램으로 지역주민들을 섬기고 있으며, 더 나아가 민족 복음화·세계 선교에 이바지하는 교회로 성장해 가고 있습니다.</p>
    <p>우리 은혜교회를 위하여 많이 기도해 주시고 애정과 관심을 가져 주시기 바라며, 좋은 교회를 찾고 계신 분들이 계시다면 언제라도 방문해 주시면 감사하겠습니다.</p>
    <p class="intro-sign">은혜교회 <strong>박대선 목사</strong></p>
  </div>
</div>
<h3>박대선 목사님 약력</h3>
<div class="intro-pastor-profile">
  <img src="https://img.rh2.kr/solution/soojoo/sub01/01_03b.jpg" alt="박대선 목사">
  <ul>
    <li>한성대학교 영어영문학사(BA)</li>
    <li>광운대 경영대학원 경영학석사(MBA)</li>
    <li>백석대 신학대학원 목회학석사(M.Div)</li>
    <li>백석대 기독교전문대학원 신학석사(Th.M)</li>
    <li>백석대 기독교전문대학원 신학박사(Ph.D)</li>
    <li>백석예술대학교 교양학부 교수</li>
    <li>월드비전 임원</li>
    <li>은혜교회 담임목사</li>
  </ul>
</div>', CURRENT_TIMESTAMP FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM page_contents WHERE slug = 'intro-pastor');
UPDATE page_contents SET title = '연혁', body_html = '<h2>연혁</h2>
<p class="lead">은혜교회는 1986년 작은 개척교회로 시작하여 오늘의 은혜교회에 이르기까지 하나님의 은혜 가운데 걸어왔습니다.</p>
<table class="worship-table history-table">
  <thead><tr><th>연도</th><th>주요 연혁</th></tr></thead>
  <tbody>
    <tr><td>1986. 6. 22</td><td>부천시 오정구 고강본동에서 박인걸 목사님 가족에 의해 「등불교회」로 설립</td></tr>
    <tr><td>1993</td><td>예배당 건축, 수주로변 이전 · 「수주중앙교회」로 개명</td></tr>
    <tr><td>2021. 1. 24</td><td>부천시 도당동 참사랑교회 매입 · 두 교회 통합 · 「은혜교회」로 명칭 변경</td></tr>
    <tr><td>현재</td><td>경기도 부천시 길주로391번길 56 · G5 양육시스템 운영 · 지역 복음화와 선교에 힘씀</td></tr>
  </tbody>
</table>
<p style="margin-top:16px;">1대 박인걸 원로목사님은 35년간 수주중앙교회를 목회하시며 교회의 기초를 세우셨고, 2대 박대선 담임목사님은 새로운 리더십으로 교육 목회와 영혼 구원·지역 복음화·세계 선교를 이어가고 있습니다.</p>', updated_at = CURRENT_TIMESTAMP WHERE slug = 'intro-history';
INSERT INTO page_contents (slug, title, body_html, updated_at) SELECT 'intro-history', '연혁', '<h2>연혁</h2>
<p class="lead">은혜교회는 1986년 작은 개척교회로 시작하여 오늘의 은혜교회에 이르기까지 하나님의 은혜 가운데 걸어왔습니다.</p>
<table class="worship-table history-table">
  <thead><tr><th>연도</th><th>주요 연혁</th></tr></thead>
  <tbody>
    <tr><td>1986. 6. 22</td><td>부천시 오정구 고강본동에서 박인걸 목사님 가족에 의해 「등불교회」로 설립</td></tr>
    <tr><td>1993</td><td>예배당 건축, 수주로변 이전 · 「수주중앙교회」로 개명</td></tr>
    <tr><td>2021. 1. 24</td><td>부천시 도당동 참사랑교회 매입 · 두 교회 통합 · 「은혜교회」로 명칭 변경</td></tr>
    <tr><td>현재</td><td>경기도 부천시 길주로391번길 56 · G5 양육시스템 운영 · 지역 복음화와 선교에 힘씀</td></tr>
  </tbody>
</table>
<p style="margin-top:16px;">1대 박인걸 원로목사님은 35년간 수주중앙교회를 목회하시며 교회의 기초를 세우셨고, 2대 박대선 담임목사님은 새로운 리더십으로 교육 목회와 영혼 구원·지역 복음화·세계 선교를 이어가고 있습니다.</p>', CURRENT_TIMESTAMP FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM page_contents WHERE slug = 'intro-history');
UPDATE page_contents SET title = '섬기는 분들', body_html = '<h2>섬기는 분들</h2>
<p class="lead">은혜교회를 섬기는 안수집사님들입니다.</p>
<h3 class="section-title">안수집사</h3>
<div class="staff-grid">
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0207.jpg" alt="김수연"><figcaption>김 수 연</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0201.jpg" alt="김자윤"><figcaption>김 자 윤</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0202.jpg" alt=""><figcaption></figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0203.jpg" alt="노경훈"><figcaption>노 경 훈</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0204.jpg" alt=""><figcaption></figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0208.jpg" alt="유성남"><figcaption>유 성 남</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0205.jpg" alt="이동철"><figcaption>이 동 철</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0209.jpg" alt=""><figcaption></figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0210.jpg" alt="정영석"><figcaption>정 영 석</figcaption></figure>
</div>', updated_at = CURRENT_TIMESTAMP WHERE slug = 'intro-staff';
INSERT INTO page_contents (slug, title, body_html, updated_at) SELECT 'intro-staff', '섬기는 분들', '<h2>섬기는 분들</h2>
<p class="lead">은혜교회를 섬기는 안수집사님들입니다.</p>
<h3 class="section-title">안수집사</h3>
<div class="staff-grid">
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0207.jpg" alt="김수연"><figcaption>김 수 연</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0201.jpg" alt="김자윤"><figcaption>김 자 윤</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0202.jpg" alt=""><figcaption></figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0203.jpg" alt="노경훈"><figcaption>노 경 훈</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0204.jpg" alt=""><figcaption></figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0208.jpg" alt="유성남"><figcaption>유 성 남</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0205.jpg" alt="이동철"><figcaption>이 동 철</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0209.jpg" alt=""><figcaption></figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/01_05img0210.jpg" alt="정영석"><figcaption>정 영 석</figcaption></figure>
</div>', CURRENT_TIMESTAMP FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM page_contents WHERE slug = 'intro-staff');
UPDATE page_contents SET title = '예배안내', body_html = '<h2>예배안내</h2>
<p><img class="intro-hero-img" src="https://img.rh2.kr/solution/soojoo/sub01/01_05a.jpg" alt="예배안내"></p>
<h3 class="section-title">예배안내</h3>
<table class="worship-table">
  <thead><tr><th colspan="2">구분</th><th>시간</th><th>장소</th></tr></thead>
  <tbody>
    <tr><td rowspan="4">주일예배</td><td>1부 주일</td><td>오전 7:00</td><td></td></tr>
    <tr><td>2부 주일</td><td>오전 9:00</td><td></td></tr>
    <tr><td>3부 주일</td><td>오전 11:00</td><td></td></tr>
    <tr><td>4부 주일</td><td>낮 12:30</td><td></td></tr>
    <tr><td>새벽예배</td><td>월 ~ 금</td><td>오전 5:30</td><td></td></tr>
    <tr><td>수요예배</td><td>수요일</td><td>오후 7:30</td><td></td></tr>
    <tr><td>금요기도회</td><td>금요일</td><td>오후 8:00</td><td></td></tr>
  </tbody>
</table>
<h3 class="section-title">교회학교 및 모임</h3>
<table class="worship-table">
  <thead><tr><th colspan="2">구분</th><th>시간</th><th>장소</th></tr></thead>
  <tbody>
    <tr><td>주일학교</td><td>주일</td><td>오전 11:00</td><td></td></tr>
    <tr><td>영아·유치부</td><td>주일</td><td>오전 11:00</td><td></td></tr>
    <tr><td>중고등부</td><td>주일</td><td>오전 11:00</td><td></td></tr>
    <tr><td>청년부</td><td>주일</td><td>낮 12:30</td><td></td></tr>
    <tr><td rowspan="2">제자훈련반</td><td>목요일</td><td>오전 10:00</td><td></td></tr>
    <tr><td>토요일</td><td>오후 7:00</td><td></td></tr>
    <tr><td>사역훈련반</td><td>주일</td><td>오후 4:00</td><td></td></tr>
    <tr><td>두란노성경대학</td><td>토요일</td><td>오전 7:00</td><td></td></tr>
  </tbody>
</table>', updated_at = CURRENT_TIMESTAMP WHERE slug = 'intro-worship';
INSERT INTO page_contents (slug, title, body_html, updated_at) SELECT 'intro-worship', '예배안내', '<h2>예배안내</h2>
<p><img class="intro-hero-img" src="https://img.rh2.kr/solution/soojoo/sub01/01_05a.jpg" alt="예배안내"></p>
<h3 class="section-title">예배안내</h3>
<table class="worship-table">
  <thead><tr><th colspan="2">구분</th><th>시간</th><th>장소</th></tr></thead>
  <tbody>
    <tr><td rowspan="4">주일예배</td><td>1부 주일</td><td>오전 7:00</td><td></td></tr>
    <tr><td>2부 주일</td><td>오전 9:00</td><td></td></tr>
    <tr><td>3부 주일</td><td>오전 11:00</td><td></td></tr>
    <tr><td>4부 주일</td><td>낮 12:30</td><td></td></tr>
    <tr><td>새벽예배</td><td>월 ~ 금</td><td>오전 5:30</td><td></td></tr>
    <tr><td>수요예배</td><td>수요일</td><td>오후 7:30</td><td></td></tr>
    <tr><td>금요기도회</td><td>금요일</td><td>오후 8:00</td><td></td></tr>
  </tbody>
</table>
<h3 class="section-title">교회학교 및 모임</h3>
<table class="worship-table">
  <thead><tr><th colspan="2">구분</th><th>시간</th><th>장소</th></tr></thead>
  <tbody>
    <tr><td>주일학교</td><td>주일</td><td>오전 11:00</td><td></td></tr>
    <tr><td>영아·유치부</td><td>주일</td><td>오전 11:00</td><td></td></tr>
    <tr><td>중고등부</td><td>주일</td><td>오전 11:00</td><td></td></tr>
    <tr><td>청년부</td><td>주일</td><td>낮 12:30</td><td></td></tr>
    <tr><td rowspan="2">제자훈련반</td><td>목요일</td><td>오전 10:00</td><td></td></tr>
    <tr><td>토요일</td><td>오후 7:00</td><td></td></tr>
    <tr><td>사역훈련반</td><td>주일</td><td>오후 4:00</td><td></td></tr>
    <tr><td>두란노성경대학</td><td>토요일</td><td>오전 7:00</td><td></td></tr>
  </tbody>
</table>', CURRENT_TIMESTAMP FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM page_contents WHERE slug = 'intro-worship');
UPDATE page_contents SET title = '시설안내', body_html = '<h2>시설안내</h2>
<div class="facility-grid">
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_2a.jpg" alt="본당 앞"><figcaption>본당(앞에서 본 모습)</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_1a.jpg" alt="본당 뒤"><figcaption>본당(뒤에서 본 모습)</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_3a.jpg" alt="본당 2층"><figcaption>본당 2층(뒤에서 본 모습)</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_4a.jpg" alt="본당 2층 측면"><figcaption>본당 2층(측면에서 본 모습)</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_5a.jpg" alt="유아실"><figcaption>2층 유아실</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_4b.jpg" alt="본당입구"><figcaption>2층 본당입구</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_7a.jpg" alt="쉼터"><figcaption>1층 쉼터</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_6a.jpg" alt="로비"><figcaption>1층 로비</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_9a.jpg" alt="식당"><figcaption>지하 1층 식당</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_8a.jpg" alt="소예배실"><figcaption>지하 1층 소예배실</figcaption></figure>
</div>', updated_at = CURRENT_TIMESTAMP WHERE slug = 'intro-facility';
INSERT INTO page_contents (slug, title, body_html, updated_at) SELECT 'intro-facility', '시설안내', '<h2>시설안내</h2>
<div class="facility-grid">
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_2a.jpg" alt="본당 앞"><figcaption>본당(앞에서 본 모습)</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_1a.jpg" alt="본당 뒤"><figcaption>본당(뒤에서 본 모습)</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_3a.jpg" alt="본당 2층"><figcaption>본당 2층(뒤에서 본 모습)</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_4a.jpg" alt="본당 2층 측면"><figcaption>본당 2층(측면에서 본 모습)</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_5a.jpg" alt="유아실"><figcaption>2층 유아실</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_4b.jpg" alt="본당입구"><figcaption>2층 본당입구</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_7a.jpg" alt="쉼터"><figcaption>1층 쉼터</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_6a.jpg" alt="로비"><figcaption>1층 로비</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_9a.jpg" alt="식당"><figcaption>지하 1층 식당</figcaption></figure>
  <figure><img src="https://img.rh2.kr/solution/soojoo/sub01/photo0106_8a.jpg" alt="소예배실"><figcaption>지하 1층 소예배실</figcaption></figure>
</div>', CURRENT_TIMESTAMP FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM page_contents WHERE slug = 'intro-facility');
UPDATE page_contents SET title = '오시는 길', body_html = '<h2>오시는 길</h2>
<h3 class="section-title">은혜교회 약도</h3>
<div class="map-embed">
  <iframe title="은혜교회 위치" src="https://api.webchon.com/daum/maps/map.asp?lat=37.50597&amp;lng=126.78574&amp;height=450" width="100%" height="450" style="border:0;border-radius:10px;" loading="lazy"></iframe>
</div>
<h3 class="section-title">은혜교회 오시는 길</h3>
<dl class="location-list">
  <dt>주소</dt>
  <dd>경기도 부천시 길주로391번길 56 (지번: 도당동 264-10)</dd>
  <dt>전화</dt>
  <dd>교회: 032-683-9035<br>담임목사님실: 032-671-9035<br>원로목사님실: 032-681-9035<br>FAX: 032-671-9035</dd>
  <dt>지하철로 오실 경우</dt>
  <dd><strong>7호선 춘의역 6번출구</strong>로 나오셔서 춘의우체국 방향 180M 직진 → 우체국 건물(현봉빌딩)을 끼고 들어오시면 전방에 은혜교회가 있습니다.</dd>
</dl>', updated_at = CURRENT_TIMESTAMP WHERE slug = 'intro-location';
INSERT INTO page_contents (slug, title, body_html, updated_at) SELECT 'intro-location', '오시는 길', '<h2>오시는 길</h2>
<h3 class="section-title">은혜교회 약도</h3>
<div class="map-embed">
  <iframe title="은혜교회 위치" src="https://api.webchon.com/daum/maps/map.asp?lat=37.50597&amp;lng=126.78574&amp;height=450" width="100%" height="450" style="border:0;border-radius:10px;" loading="lazy"></iframe>
</div>
<h3 class="section-title">은혜교회 오시는 길</h3>
<dl class="location-list">
  <dt>주소</dt>
  <dd>경기도 부천시 길주로391번길 56 (지번: 도당동 264-10)</dd>
  <dt>전화</dt>
  <dd>교회: 032-683-9035<br>담임목사님실: 032-671-9035<br>원로목사님실: 032-681-9035<br>FAX: 032-671-9035</dd>
  <dt>지하철로 오실 경우</dt>
  <dd><strong>7호선 춘의역 6번출구</strong>로 나오셔서 춘의우체국 방향 180M 직진 → 우체국 건물(현봉빌딩)을 끼고 들어오시면 전방에 은혜교회가 있습니다.</dd>
</dl>', CURRENT_TIMESTAMP FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM page_contents WHERE slug = 'intro-location');
