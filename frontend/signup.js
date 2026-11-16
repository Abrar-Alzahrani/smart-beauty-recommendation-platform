// Show / hide password
const passwordInput = document.getElementById('password');
const toggleBtn = document.getElementById('toggle-password');
const eyeIcon = document.getElementById('eye-icon');

const eyeOff = eyeIcon.innerHTML;
const eyeOn = '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>';

toggleBtn.addEventListener('click', () => {
  const hidden = passwordInput.type === 'password';
  passwordInput.type = hidden ? 'text' : 'password';
  eyeIcon.innerHTML = hidden ? eyeOn : eyeOff;
  toggleBtn.setAttribute('aria-label', hidden ? 'Hide password' : 'Show password');
});

// Sign up form
document.getElementById('signup-form').addEventListener('submit', (e) => {
  e.preventDefault();
  // TODO: send fullname, email and password to your backend here
  alert('Account created (demo)');
});