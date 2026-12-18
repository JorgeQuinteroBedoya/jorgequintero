document.addEventListener('DOMContentLoaded', () => {
  const header = document.querySelector('.main-header');
  const onScroll = () => header.classList.toggle('is-scrolled', window.scrollY > 20);
  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();

  document.querySelectorAll('#proyectos .case-copy p').forEach((copy) => {
    copy.textContent = copy.textContent.replace(/^Copy sugerido:\s*/i, '');
  });
});
