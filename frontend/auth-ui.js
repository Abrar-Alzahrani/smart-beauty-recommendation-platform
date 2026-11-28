// =====================================================
// auth-ui.js — talks to backend auth.js
//   POST /api/auth/login     (login.html)
//   POST /api/auth/register  (signup.html)
// Also: show/hide password button
// Needs: common.js (load it first)
// =====================================================
(() => {
  // Show/hide password
  const password = $('#password'), toggle = $('#toggle-password'), eye = $('#eye-icon');
  if (password && toggle && eye) {
    const initial = eye.innerHTML;
    const visible = '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>';
    toggle.addEventListener('click', () => {
      const show = password.type === 'password';
      password.type = show ? 'text' : 'password';
      eye.innerHTML = show ? visible : initial;
      toggle.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
    });
  }

  // Submit login or sign up form, save user, go to Home
  for (const selector of ['#signin-form', '#signup-form']) {
    const form = $(selector);
    form?.addEventListener('submit', async e => {
      e.preventDefault();
      const isSignup = form.id === 'signup-form';
      const body = Object.fromEntries(new FormData(form));
      try {
        const data = await api(isSignup ? '/api/auth/register' : '/api/auth/login', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(body),
        });
        localStorage.setItem('smart_beauty_user', JSON.stringify(data.user));
        location.href = 'home.html';
      } catch (err) {
        alert(err.message);
      }
    });
  }
})();
