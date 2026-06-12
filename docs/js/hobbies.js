// ─── SCROLL REVEAL ───────────────────────────────────────────────────
const revealObserver = new IntersectionObserver((entries) => {
  entries.forEach((entry, i) => {
    if (entry.isIntersecting) {
      setTimeout(() => entry.target.classList.add('visible'), i * 80);
      revealObserver.unobserve(entry.target);
    }
  });
}, { threshold: 0.1, rootMargin: '0px 0px -40px 0px' });

document.querySelectorAll(
  '.article-card, .travel-card, .painting-frame, .recipe-card, .fun-facts-box, .pub-card'
).forEach(el => {
  el.classList.add('reveal');
  revealObserver.observe(el);
});

// ─── NAV ACTIVE SECTIONS ─────────────────────────────────────────────
const sections = document.querySelectorAll('.hobby-section[id]');
const navLinks = document.querySelectorAll('.nav-dots a');

const sectionObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      navLinks.forEach(a => a.style.color = '');
      const activeLink = document.querySelector(`.nav-dots a[href="#${entry.target.id}"]`);
      if (activeLink) activeLink.style.color = 'var(--terracotta)';
    }
  });
}, { threshold: 0.4 });

sections.forEach(s => sectionObserver.observe(s));

// ─── TRAVEL STRIP DRAG SCROLL ────────────────────────────────────────
const strip = document.querySelector('.travel-strip');
if (strip) {
  let isDown = false, startX, scrollLeft;
  strip.addEventListener('mousedown', e => {
    isDown = true;
    startX = e.pageX - strip.offsetLeft;
    scrollLeft = strip.scrollLeft;
    strip.style.cursor = 'grabbing';
  });
  strip.addEventListener('mouseleave', () => { isDown = false; strip.style.cursor = ''; });
  strip.addEventListener('mouseup', () => { isDown = false; strip.style.cursor = 'grab'; });
  strip.addEventListener('mousemove', e => {
    if (!isDown) return;
    e.preventDefault();
    strip.scrollLeft = scrollLeft - (e.pageX - strip.offsetLeft - startX);
  });
  strip.style.cursor = 'grab';
}
