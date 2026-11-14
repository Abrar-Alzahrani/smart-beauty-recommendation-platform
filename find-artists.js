(function () {
  "use strict";

  function $(selector, root) { return (root || document).querySelector(selector); }
  function $$(selector, root) { return Array.prototype.slice.call((root || document).querySelectorAll(selector)); }

  var cards = $$(".card");
  var noResults = $("#noResults");
  var searchInput = $("#searchInput");
  var searchForm = $(".search-row");
  var panelForm = $(".panel");
  var sortSelect = $(".sort select");
  var minRange = $('input[name="min"]');
  var maxRange = $('input[name="max"]');
  var minNum = $('input[name="min_price"]');
  var maxNum = $('input[name="max_price"]');

  var CAT_BY_ID = {
    "cat-all": "All",
    "cat-mh": "Makeup & Hair",
    "cat-makeup": "Makeup",
    "cat-hair": "Hair"
  };
  var budgetTouched = false;

  // Read each card's price from its text ("Starts from 200 SAR")
  cards.forEach(function (card) {
    var match = $(".card-price", card).textContent.match(/\d+/);
    card.dataset.price = match ? match[0] : "0";
  });

  function checkedValue(name) {
    var el = $('input[name="' + name + '"]:checked');
    return el ? el.value : null;
  }

  function applyFilters() {
    var catEl = $('input[name="cat"]:checked');
    var cat = catEl ? CAT_BY_ID[catEl.id] : "All";
    var loc = checkedValue("loc");
    var home = checkedValue("home");
    var styles = $$('input[name="style"]:checked').map(function (i) { return i.value; });
    var query = searchInput.value.trim().toLowerCase();
    var a = Number(minNum.value) || 0;
    var b = Number(maxNum.value) || 0;
    var lo = Math.min(a, b);
    var hi = Math.max(a, b);
    var shown = 0;

    cards.forEach(function (card) {
      var d = card.dataset;
      var price = Number(d.price);
      var ok = true;

      if (cat !== "All" && d.cat !== cat) ok = false;
      if (ok && loc && d.loc !== loc) ok = false;
      if (ok && home && d.home !== home) ok = false;
      if (ok && styles.length) {
        var cardStyles = d.style.split(" ");
        ok = styles.some(function (s) { return cardStyles.indexOf(s) !== -1; });
      }
      if (ok && budgetTouched && (price < lo || price > hi)) ok = false;
      if (ok && query) {
        var haystack = [
          $(".card-name", card).textContent,
          $(".card-role", card).textContent,
          $(".card-price", card).textContent,
          d.cat, d.loc, d.style
        ].join(" ").toLowerCase();
        ok = haystack.indexOf(query) !== -1;
      }

      card.classList.toggle("is-hidden", !ok);
      if (ok) shown++;
    });

    noResults.hidden = shown !== 0;
  }

  function applySort() {
    var desc = sortSelect.value === "desc";
    cards.forEach(function (card) {
      var price = Number(card.dataset.price);
      card.style.order = String(desc ? 1000 - price : price);
    });
  }

  /* Category pills and panel filters */
  document.addEventListener("change", function (e) {
    if (e.target.matches('input[name="cat"], input[name="loc"], input[name="home"], input[name="style"]')) {
      applyFilters();
    }
  });

  /* Search */
  searchForm.addEventListener("submit", function (e) { e.preventDefault(); applyFilters(); });
  searchInput.addEventListener("input", applyFilters);

  /* Sort */
  sortSelect.addEventListener("change", applySort);

  /* Budget: sliders and number boxes stay in sync */
  function fromSliders(changed) {
    var lo = Number(minRange.value);
    var hi = Number(maxRange.value);
    if (lo > hi) {
      if (changed === minRange) { lo = hi; minRange.value = String(lo); }
      else { hi = lo; maxRange.value = String(hi); }
    }
    minNum.value = String(lo);
    maxNum.value = String(hi);
    budgetTouched = true;
    applyFilters();
  }
  function fromNumbers() {
    if (minNum.value !== "") minRange.value = minNum.value;
    if (maxNum.value !== "") maxRange.value = maxNum.value;
    budgetTouched = true;
    applyFilters();
  }
  minRange.addEventListener("input", function () { fromSliders(minRange); });
  maxRange.addEventListener("input", function () { fromSliders(maxRange); });
  minNum.addEventListener("input", fromNumbers);
  maxNum.addEventListener("input", fromNumbers);

  /* The panel is a form: never reload the page */
  panelForm.addEventListener("submit", function (e) { e.preventDefault(); });

  /* Clear all */
  panelForm.addEventListener("reset", function () {
    budgetTouched = false;
    setTimeout(applyFilters, 0);
  });

  /* Close the filters panel with Escape */
  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape" && window.location.hash === "#filters") {
      window.location.hash = "#artists";
    }
  });

  applySort();
  applyFilters();
})();