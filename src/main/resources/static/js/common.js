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

  const BOARD_META = {
    sermon: { title: '설교방송', parent: '방송', menuId: 'media' },
    event: { title: '행사/집회', parent: '방송', menuId: 'media' },
    'bible-write': { title: '성경쓰기', parent: '커뮤니티', menuId: 'community' },
    news: { title: '교회소식', parent: '커뮤니티', menuId: 'community' },
    share: { title: '나눔게시판', parent: '커뮤니티', menuId: 'community' },
    files: { title: '자료실', parent: '커뮤니티', menuId: 'community' },
    edu: { title: '교육게시판', parent: '교육', menuId: 'edu' },
    'gallery-church': { title: '교회갤러리', parent: '포토갤러리', menuId: 'gallery' },
    'gallery-pastor': { title: '목회자갤러리', parent: '포토갤러리', menuId: 'gallery' },
    'gallery-edu': { title: '교육갤러리', parent: '포토갤러리', menuId: 'gallery' },
    'gallery-new': { title: '새가족갤러리', parent: '포토갤러리', menuId: 'gallery' },
  };

  let currentUser = null;

  async function api(url, options = {}) {
    const res = await fetch(url, {
      credentials: 'include',
      headers: options.body instanceof FormData
        ? options.headers
        : { 'Content-Type': 'application/json', ...(options.headers || {}) },
      ...options,
    });
    const json = await res.json().catch(() => ({}));
    if (!res.ok || json.success === false) {
      throw new Error(json.message || '요청에 실패했습니다.');
    }
    return json.data;
  }

  async function refreshUser() {
    try {
      currentUser = await api('/api/auth/me');
    } catch {
      currentUser = null;
    }
    return currentUser;
  }

  function formatDate(iso) {
    if (!iso) return '-';
    const d = new Date(iso);
    const pad = n => String(n).padStart(2, '0');
    return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}`;
  }

  function renderHeader(activeId) {
    const authLinks = currentUser
      ? `${currentUser.role === 'ADMIN' ? '<a href="/pages/admin-pages.html">콘텐츠 관리</a>' : ''}
         <span style="opacity:.85">${currentUser.displayName}님</span>
         <a href="#" id="logoutLink">로그아웃</a>`
      : `<a href="/pages/login.html">로그인</a>
         <a href="/pages/register.html">회원가입</a>`;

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
          ${authLinks}
        </div>
      </div>
      <header class="site-header">
        <div class="wrap">
          <a class="brand" href="/" aria-label="대한예수교장로회 은혜교회">
            <img class="brand__logo" src="/img/logo-ci.png" alt="대한예수교장로회 은혜교회" width="360" height="90" />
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
          <p class="copy">Copyright © 은혜교회 Demo</p>
        </div>
      </footer>
    `;
  }

  async function mountShell(activeId) {
    await refreshUser();
    const header = document.getElementById('site-header-root');
    const footer = document.getElementById('site-footer-root');
    if (header) header.innerHTML = renderHeader(activeId);
    if (footer) footer.innerHTML = renderFooter();

    document.getElementById('logoutLink')?.addEventListener('click', async e => {
      e.preventDefault();
      await api('/api/auth/logout', { method: 'POST', body: '{}' });
      location.href = '/';
    });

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

  function renderSideNav(menuId) {
    const menu = MENUS.find(m => m.id === menuId);
    if (!menu) return '';
    const current = location.pathname + location.search;
    return `
      <aside class="side-nav">
        <h3>${menu.label}</h3>
        ${menu.children.map(c => `
          <a href="${c.href}" class="${current === c.href || current.startsWith(c.href) ? 'is-active' : ''}">${c.label}</a>
        `).join('')}
      </aside>
    `;
  }

  function getBoardMeta(key) {
    return BOARD_META[key] || BOARD_META.news;
  }

  function galleryBoard(cat) {
    const map = { church: 'gallery-church', pastor: 'gallery-pastor', edu: 'gallery-edu', new: 'gallery-new' };
    return map[cat] || 'gallery-church';
  }

  return {
    MENUS,
    BOARD_META,
    get currentUser() { return currentUser; },
    api,
    refreshUser,
    formatDate,
    mountShell,
    renderSideNav,
    getBoardMeta,
    galleryBoard,
  };
})();
