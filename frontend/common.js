// =====================================================
// common.js — shared by ALL pages
// Helpers, text labels, signed-in user, header Login/Logout button
// Must be loaded BEFORE any other js file on the page.
// =====================================================

// Short selectors
const $ = (selector, root = document) => root.querySelector(selector);
const $$ = (selector, root = document) => [...root.querySelectorAll(selector)];

// Text labels shown for database values
const categoryLabel = { makeup: 'Makeup Artist', hair: 'Hair Artist', both: 'Makeup & Hair Artist' };
const locationLabel = { client_home: "Client's Home", salon: 'Salon', studio: 'Studio', artist_home: "Artist's Home" };
const areaLabel = { north: 'North', central: 'Central', south: 'South' };

// Turns a value into a number (or null if empty)
const number = value => value === null || value === undefined || value === '' ? null : Number(value);

// Formats a price like "1,500 SAR"
const money = value => {
  const n = number(value);
  return n === null || !Number.isFinite(n) ? 'Not listed' : `${n.toLocaleString('en-US')} SAR`;
};

// Calls the backend API and throws an error if it fails
async function api(url, options) {
  const res = await fetch(url, options);
  const json = await res.json();
  if (!res.ok || !json.success) throw new Error(json.message || 'Request failed');
  return json;
}

// Creates an HTML element with a class and text
function el(tag, className, content) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (content !== undefined) node.textContent = content;
  return node;
}

// Signed-in user (saved in the browser as smart_beauty_user)
let currentUser = null;
try { currentUser = JSON.parse(localStorage.getItem('smart_beauty_user') || 'null'); } catch {}

// Header button: show user name and Logout when signed in
(() => {
  const authBtn = $('.auth-btn');
  if (!authBtn || !currentUser?.full_name) return;
  authBtn.textContent = `${currentUser.full_name} (Logout)`;
  authBtn.href = '#';
  authBtn.addEventListener('click', e => {
    e.preventDefault();
    localStorage.removeItem('smart_beauty_user');
    location.reload();
  });
})();
