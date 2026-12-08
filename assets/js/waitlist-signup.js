(function () {
  document.querySelectorAll('[data-waitlist-form]').forEach(function (form) {
    if (form.dataset.waitlistReady) return;
    form.dataset.waitlistReady = 'true';
    form.addEventListener('submit', async function (event) {
      event.preventDefault();
      var button = form.querySelector('button[type="submit"]');
      var status = form.querySelector('[data-waitlist-status]');
      if (button.disabled) return;
      button.disabled = true;
      button.textContent = 'Saving…';
      status.textContent = '';
      var controller = new AbortController();
      var timeout = setTimeout(function () { controller.abort(); }, 15000);
      try {
        var response = await fetch(form.action, {
          method: 'POST',
          credentials: 'omit',
          headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
          body: JSON.stringify(Object.fromEntries(new FormData(form))),
          signal: controller.signal
        });
        if (!response.ok) {
          if (response.status === 429) throw new Error('Please wait a few minutes before trying again.');
          throw new Error('We couldn’t add you. Please check your email address and try again.');
        }
        status.textContent = 'You’re on the list. We’ll email you when it launches.';
        form.reset();
        button.textContent = 'You’re on the list';
      } catch (error) {
        status.textContent = error.name === 'AbortError' || error instanceof TypeError
          ? 'Unable to connect. Please try again in a moment.' : error.message;
        button.disabled = false;
        button.textContent = 'Notify me';
      } finally {
        clearTimeout(timeout);
      }
    });
  });

  var modal = document.querySelector('[data-waitlist-modal]');
  if (!modal) return;
  if (modal.parentElement !== document.body) document.body.appendChild(modal);
  var lastFocus = null;

  function open(event) {
    if (event) event.preventDefault();
    lastFocus = document.activeElement;
    modal.hidden = false;
    modal.classList.add('is-open');
    modal.setAttribute('aria-hidden', 'false');
    if (modal.showModal) modal.showModal();
    document.body.classList.add('overflow-hidden');
    var input = modal.querySelector('input[type="email"]');
    function focusInput() { if (input && document.activeElement !== input) input.focus(); }
    focusInput();
    window.requestAnimationFrame(focusInput);
    window.setTimeout(focusInput, 50);
  }

  function cleanup() {
    modal.classList.remove('is-open');
    modal.hidden = true;
    modal.setAttribute('aria-hidden', 'true');
    document.body.classList.remove('overflow-hidden');
    if (lastFocus && typeof lastFocus.focus === 'function') {
      try { lastFocus.focus(); } catch (_) {}
    }
  }

  modal.addEventListener('close', cleanup);
  modal.addEventListener('click', function (event) {
    if (event.target === modal) modal.close ? modal.close() : cleanup();
  });
  document.querySelectorAll('[data-waitlist-open]').forEach(function (link) {
    link.addEventListener('click', open);
  });
  // The dialog carries no id, so a hash change to #early-access (Umami
  // re-navigates tracked links) never moves focus off the email field.
  if (window.location.hash === '#early-access') open();
  window.addEventListener('hashchange', function () {
    if (window.location.hash === '#early-access' && !modal.open) open();
  });
}());
