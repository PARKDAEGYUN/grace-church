(() => {
  const EDITABLE_SLUGS = new Set([
    'intro', 'intro-emeritus', 'intro-pastor', 'intro-history', 'intro-staff',
    'intro-worship', 'intro-facility', 'intro-location',
    'nurture', 'nurture-new', 'nurture-disciple', 'nurture-ministry', 'nurture-panorama',
    'org', 'org-men', 'org-women', 'org-soccer', 'org-praise',
    'edu', 'edu-kids', 'edu-elementary', 'edu-youth', 'edu-young',
    'bulletin',
  ]);

  function slugFromPath() {
    const name = location.pathname.split('/').pop() || '';
    return name.replace(/\.html$/i, '');
  }

  async function loadPageContent(slug) {
    const card = document.querySelector('.content-card');
    if (!card) return;
    const key = slug || slugFromPath();
    if (!EDITABLE_SLUGS.has(key)) return;

    try {
      const data = await GraceSite.api(`/api/pages/${encodeURIComponent(key)}`);
      if (data?.bodyHtml) {
        const html = data.bodyHtml.trim();
        // Plain text without tags → wrap so layout still shows a normal card body
        card.innerHTML = /<[a-z][\s\S]*>/i.test(html) ? html : `<p>${html}</p>`;
      }
      if (data?.title) {
        const h1 = document.querySelector('.page-hero h1');
        if (h1) h1.textContent = data.title;
        document.title = `${data.title} | 은혜교회`;
      }
    } catch (_) {
      // keep static HTML fallback
    }

    await mountAdminEditButton(key, card);
  }

  async function mountAdminEditButton(slug, card) {
    await GraceSite.refreshUser();
    if (!GraceSite.currentUser || GraceSite.currentUser.role !== 'ADMIN') return;
    if (document.getElementById('adminEditBtn')) return;

    const bar = document.createElement('div');
    bar.className = 'admin-edit-bar';
    bar.innerHTML = `<a id="adminEditBtn" class="btn" href="/pages/admin-edit.html?slug=${encodeURIComponent(slug)}">내용 수정</a>`;
    // Must stay inside .content-card so 2-column layout (sideNav | card) is not broken
    card.prepend(bar);
  }

  window.GracePageContent = { loadPageContent, slugFromPath, EDITABLE_SLUGS };
})();
