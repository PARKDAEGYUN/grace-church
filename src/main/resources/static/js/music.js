(() => {
  const STORAGE_KEY = 'graceMusicOn';
  const TRACK_URL = '/audio/eunhye-roda.mp3';
  const TRACK_TITLE = '은혜';

  class HymnPlayer {
    constructor() {
      this.audio = new Audio(TRACK_URL);
      this.audio.loop = true;
      this.audio.preload = 'auto';
      this.audio.volume = 0.55;
    }

    async play() {
      try {
        await this.audio.play();
        return true;
      } catch {
        return false;
      }
    }

    pause() {
      this.audio.pause();
    }

    get playing() {
      return !this.audio.paused;
    }
  }

  const player = new HymnPlayer();
  let enabled = localStorage.getItem(STORAGE_KEY) !== '0';

  function mountUi() {
    if (document.getElementById('musicFab')) return;
    const btn = document.createElement('button');
    btn.id = 'musicFab';
    btn.type = 'button';
    btn.className = 'music-fab';
    btn.setAttribute('aria-label', `${TRACK_TITLE} 배경음악`);
    btn.innerHTML = `<span class="music-fab__icon">♪</span><span class="music-fab__text">${TRACK_TITLE}</span>`;
    document.body.appendChild(btn);

    const setState = (on) => {
      enabled = on;
      localStorage.setItem(STORAGE_KEY, on ? '1' : '0');
      btn.classList.toggle('is-on', on);
      btn.classList.toggle('is-off', !on);
      btn.querySelector('.music-fab__text').textContent = on ? `${TRACK_TITLE} 켜짐` : `${TRACK_TITLE} 꺼짐`;
    };

    btn.addEventListener('click', async () => {
      if (enabled && player.playing) {
        player.pause();
        setState(false);
      } else {
        const ok = await player.play();
        if (ok) setState(true);
      }
    });

    setState(enabled);
    return btn;
  }

  function bindUnlock() {
    const unlock = async () => {
      if (!enabled) return;
      await player.play();
      document.getElementById('musicFab')?.classList.add('is-on');
      document.removeEventListener('pointerdown', unlock);
      document.removeEventListener('touchstart', unlock);
    };
    document.addEventListener('pointerdown', unlock, { once: true });
    document.addEventListener('touchstart', unlock, { once: true });
  }

  async function tryAutoplay() {
    mountUi();
    if (!enabled) return;
    const ok = await player.play();
    if (ok) {
      document.getElementById('musicFab')?.classList.add('is-on');
    } else {
      // Mobile/PC browsers often block autoplay until a user gesture
      bindUnlock();
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', tryAutoplay);
  } else {
    tryAutoplay();
  }
})();
