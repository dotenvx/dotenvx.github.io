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
}());
