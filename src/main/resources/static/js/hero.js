(() => {
  const hero = document.getElementById('hero');
  if (!hero) return;

  const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const slides = [...hero.querySelectorAll('.hero__slide')];
  const dotsRoot = document.getElementById('heroDots');
  const canvas = document.getElementById('heroParticles');
  let index = 0;
  let timer;

  function goTo(i) {
    slides.forEach((slide, n) => {
      const active = n === i;
      slide.classList.toggle('is-active', active);
      if (active) {
        slide.style.animation = 'none';
        // restart ken burns
        void slide.offsetWidth;
        slide.style.animation = '';
      }
    });
    dotsRoot?.querySelectorAll('.hero__dot').forEach((dot, n) => {
      dot.classList.toggle('is-active', n === i);
    });
    index = i;
  }

  function next() {
    goTo((index + 1) % slides.length);
  }

  if (dotsRoot) {
    dotsRoot.innerHTML = slides.map((_, i) =>
      `<button type="button" class="hero__dot${i === 0 ? ' is-active' : ''}" aria-label="이미지 ${i + 1}"></button>`
    ).join('');
    dotsRoot.querySelectorAll('.hero__dot').forEach((dot, i) => {
      dot.addEventListener('click', () => {
        goTo(i);
        restartTimer();
      });
    });
  }

  function restartTimer() {
    clearInterval(timer);
    if (!reduceMotion && slides.length > 1) {
      timer = setInterval(next, 7000);
    }
  }

  restartTimer();

  if (reduceMotion || !canvas) return;

  const ctx = canvas.getContext('2d');
  const particles = [];
  const COUNT = 42;

  function resize() {
    canvas.width = hero.clientWidth;
    canvas.height = hero.clientHeight;
  }

  function spawn() {
    particles.length = 0;
    for (let i = 0; i < COUNT; i++) {
      particles.push({
        x: Math.random() * canvas.width,
        y: Math.random() * canvas.height,
        r: 0.6 + Math.random() * 2.2,
        vx: -0.15 + Math.random() * 0.3,
        vy: -0.25 - Math.random() * 0.45,
        a: 0.15 + Math.random() * 0.45,
        tw: Math.random() * Math.PI * 2,
        ts: 0.01 + Math.random() * 0.02,
      });
    }
  }

  function tick() {
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    for (const p of particles) {
      p.x += p.vx;
      p.y += p.vy;
      p.tw += p.ts;
      if (p.y < -10 || p.x < -10 || p.x > canvas.width + 10) {
        p.x = Math.random() * canvas.width;
        p.y = canvas.height + 10;
      }
      const alpha = p.a * (0.55 + 0.45 * Math.sin(p.tw));
      const g = ctx.createRadialGradient(p.x, p.y, 0, p.x, p.y, p.r * 4);
      g.addColorStop(0, `rgba(255, 236, 180, ${alpha})`);
      g.addColorStop(1, 'rgba(255, 220, 140, 0)');
      ctx.fillStyle = g;
      ctx.beginPath();
      ctx.arc(p.x, p.y, p.r * 4, 0, Math.PI * 2);
      ctx.fill();
    }
    requestAnimationFrame(tick);
  }

  resize();
  spawn();
  tick();
  window.addEventListener('resize', () => {
    resize();
    spawn();
  });
})();
