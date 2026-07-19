const GraceSite = (() => {
  const MENUS = [
    {
      id: 'intro',
      label: '교회소개',
      href: '/pages/intro.html',
      children: [
        { label: '교회소개', href: '/pages/intro.html' },
        { label: '원로목사님', href: '/pages/intro-emeritus.html' },
        { label: '담임목사님', href: '/pages/intro-pastor.html' },
        { label: '연혁', href: '/pages/intro-history.html' },
        { label: '섬기는 분들', href: '/pages/intro-staff.html' },
        { label: '예배안내', href: '/pages/intro-worship.html' },
        { label: '시설안내', href: '/pages/intro-facility.html' },
        { label: '오시는 길', href: '/pages/intro-location.html' },
      ],
    },
    {
      id: 'media',
      label: '방송',
      href: '/pages/board.html?board=sermon',
      children: [
        { label: '설교방송', href: '/pages/board.html?board=sermon' },
        { label: '행사/집회', href: '/pages/board.html?board=event' },
        { label: '성경쓰기', href: '/pages/board.html?board=bible-write' },
      ],
    },
    {
      id: 'nurture',
      label: '양육/훈련',
      href: '/pages/nurture.html',
      children: [
        { label: 'G5양육시스템', href: '/pages/nurture.html' },
        { label: '새가족반', href: '/pages/nurture-new.html' },
        { label: '제자훈련', href: '/pages/nurture-disciple.html' },
        { label: '사역훈련', href: '/pages/nurture-ministry.html' },
        { label: '파노라마성경공부', href: '/pages/nurture-panorama.html' },
      ],
    },
    {
      id: 'org',
      label: '기관소개',
      href: '/pages/org.html',
      children: [
        { label: '교회조직', href: '/pages/org.html' },
        { label: '남합전도회', href: '/pages/org-men.html' },
        { label: '여합선교회', href: '/pages/org-women.html' },
        { label: '은혜축구', href: '/pages/org-soccer.html' },
        { label: '찬양단', href: '/pages/org-praise.html' },
      ],
    },
    {
      id: 'edu',
      label: '교육',
      href: '/pages/edu.html',
      children: [
        { label: '영아유치부', href: '/pages/edu-kids.html' },
        { label: '유초등부', href: '/pages/edu-elementary.html' },
        { label: '중고등부', href: '/pages/edu-youth.html' },
        { label: '청년부', href: '/pages/edu-young.html' },
        { label: '교육게시판', href: '/pages/board.html?board=edu' },
      ],
    },
    {
      id: 'gallery',
      label: '포토갤러리',
      href: '/pages/gallery.html?cat=church',
      children: [
        { label: '교회갤러리', href: '/pages/gallery.html?cat=church' },
        { label: '목회자갤러리', href: '/pages/gallery.html?cat=pastor' },
        { label: '교육갤러리', href: '/pages/gallery.html?cat=edu' },
        { label: '새가족갤러리', href: '/pages/gallery.html?cat=new' },
      ],
    },
    {
      id: 'community',
      label: '커뮤니티',
      href: '/pages/board.html?board=news',
      children: [
        { label: '교회소식', href: '/pages/board.html?board=news' },
        { label: '나눔게시판', href: '/pages/board.html?board=share' },
        { label: '자료실', href: '/pages/board.html?board=files' },
        { label: '성경쓰기', href: '/pages/board.html?board=bible-write' },
        { label: '주보스케줄러', href: '/pages/bulletin.html' },
      ],
    },
  ];

  const BOARDS = {
    sermon: {
      title: '설교방송',
      parent: '방송',
      menuId: 'media',
      posts: [
        { id: 1, title: '위기를 기적으로 만들라', author: '담임목사', date: '2026-07-12', views: 312 },
        { id: 2, title: '추수감사주일 기관별 찬양 - 주일학교편', author: '방송팀', date: '2026-07-05', views: 198 },
        { id: 3, title: '하나님의 선한 손의 도우심을 간구하라', author: '담임목사', date: '2026-06-28', views: 256 },
        { id: 4, title: '결핍의 역설', author: '담임목사', date: '2026-06-21', views: 221 },
        { id: 5, title: '복의 정석', author: '담임목사', date: '2026-06-14', views: 189 },
      ],
    },
    event: {
      title: '행사/집회',
      parent: '방송',
      menuId: 'media',
      posts: [
        { id: 1, title: '40주년 기념 감사예배 하이라이트', author: '미디어팀', date: '2026-05-18', views: 420 },
        { id: 2, title: '금요기도회 안내', author: '교역자', date: '2026-05-10', views: 155 },
        { id: 3, title: '부활절 특별새벽기도회', author: '교역자', date: '2026-04-20', views: 267 },
      ],
    },
    'bible-write': {
      title: '성경쓰기',
      parent: '커뮤니티',
      menuId: 'community',
      posts: [
        { id: 1, title: '창세기 11장', author: '성도', date: '2026-07-17', views: 88 },
        { id: 2, title: '창세기 10장', author: '성도', date: '2026-07-16', views: 76 },
        { id: 3, title: '창세기 9장', author: '성도', date: '2026-07-15', views: 91 },
        { id: 4, title: '창세기 8장', author: '성도', date: '2026-07-14', views: 64 },
        { id: 5, title: '창세기 7장', author: '성도', date: '2026-07-13', views: 70 },
      ],
    },
    news: {
      title: '교회소식',
      parent: '커뮤니티',
      menuId: 'community',
      posts: [
        { id: 1, title: '2026년 7월 12일 교회소식', author: '교무실', date: '2026-07-11', views: 501 },
        { id: 2, title: '2026년 6월 28일 교회소식', author: '교무실', date: '2026-06-28', views: 433 },
        { id: 3, title: '2026년 6월 21일 교회소식', author: '교무실', date: '2026-06-21', views: 412 },
        { id: 4, title: '2026년 6월 14일 교회소식', author: '교무실', date: '2026-06-14', views: 398 },
        { id: 5, title: '2026년 6월 7일 교회소식', author: '교무실', date: '2026-06-07', views: 375 },
      ],
    },
    share: {
      title: '나눔게시판',
      parent: '커뮤니티',
      menuId: 'community',
      posts: [
        { id: 1, title: '은혜교회 주보', author: '교무실', date: '2026-07-12', views: 280 },
        { id: 2, title: '금요기도회 유튜브 주소 안내', author: '미디어팀', date: '2026-07-10', views: 190 },
        { id: 3, title: '새가족 환영합니다', author: '새가족부', date: '2026-07-05', views: 165 },
      ],
    },
    files: {
      title: '자료실',
      parent: '커뮤니티',
      menuId: 'community',
      posts: [
        { id: 1, title: '2026년 하반기 사역계획서', author: '교무실', date: '2026-07-01', views: 120 },
        { id: 2, title: '양육교재 PDF', author: '양육부', date: '2026-06-15', views: 210 },
      ],
    },
    edu: {
      title: '교육게시판',
      parent: '교육',
      menuId: 'edu',
      posts: [
        { id: 1, title: '2026년 4월 26일 주일학교 봄소풍 안내', author: '교육부', date: '2026-04-20', views: 340 },
        { id: 2, title: '여름성경학교 교사모집', author: '교육부', date: '2026-05-30', views: 278 },
      ],
    },
  };

  function renderHeader(activeId) {
    const gnb = MENUS.map(menu => `
      <li class="${menu.id === activeId ? 'is-active' : ''}" data-menu="${menu.id}">
        <a href="${menu.href}">${menu.label}</a>
        <ul class="submenu">
          ${menu.children.map(c => `<li><a href="${c.href}">${c.label}</a></li>`).join('')}
        </ul>
      </li>
    `).join('');

    return `
      <div class="top-util">
        <div class="wrap">
          <a href="/">홈</a>
          <a href="/pages/login.html">로그인</a>
        </div>
      </div>
      <header class="site-header">
        <div class="wrap">
          <a class="brand" href="/">
            <div class="brand__mark">은</div>
            <div>
              <div class="brand__name">은혜교회</div>
              <div class="brand__sub">THE GRACE CHURCH</div>
            </div>
          </a>
          <button type="button" class="menu-toggle" id="menuToggle">메뉴</button>
          <ul class="gnb" id="gnb">${gnb}</ul>
        </div>
      </header>
    `;
  }

  function renderFooter() {
    return `
      <footer class="site-footer">
        <div class="wrap">
          <strong>은혜교회 (The Grace Church)</strong>
          <p>주소 : 경기도 부천시 길주로391번길 56 · TEL : 032-683-9035 · FAX : 032-671-9035</p>
          <p class="copy">Copyright © 은혜교회 Demo. 원본 사이트 구조 참고 클론 (학습/데모용)</p>
        </div>
      </footer>
    `;
  }

  function mountShell(activeId) {
    const header = document.getElementById('site-header-root');
    const footer = document.getElementById('site-footer-root');
    if (header) header.innerHTML = renderHeader(activeId);
    if (footer) footer.innerHTML = renderFooter();

    const toggle = document.getElementById('menuToggle');
    const gnb = document.getElementById('gnb');
    if (toggle && gnb) {
      toggle.addEventListener('click', () => gnb.classList.toggle('is-open'));
      gnb.querySelectorAll(':scope > li').forEach(li => {
        li.querySelector(':scope > a')?.addEventListener('click', e => {
          if (window.innerWidth <= 960 && li.querySelector('.submenu')) {
            e.preventDefault();
            li.classList.toggle('is-open');
          }
        });
      });
    }
  }

  function renderSideNav(menuId, currentHref) {
    const menu = MENUS.find(m => m.id === menuId);
    if (!menu) return '';
    return `
      <aside class="side-nav">
        <h3>${menu.label}</h3>
        ${menu.children.map(c => `
          <a href="${c.href}" class="${currentHref.includes(c.href.split('?')[0]) && (!c.href.includes('?') || location.search.includes(c.href.split('?')[1] || '')) ? 'is-active' : ''}">${c.label}</a>
        `).join('')}
      </aside>
    `;
  }

  function getBoard(key) {
    return BOARDS[key] || BOARDS.news;
  }

  return { MENUS, BOARDS, mountShell, renderSideNav, getBoard };
})();
