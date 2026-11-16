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

  var uploadBox = $("#uploadBox");
  var photoUpload = $("#photoUpload");
  var uploadPlaceholder = $("#uploadPlaceholder");
  var uploadPreview = $("#uploadPreview");
  var previewImg = $("#previewImg");
  var uploadFileName = $("#uploadFileName");

  var CAT_BY_ID = {
    "cat-all": "All",
    "cat-mh": "Makeup & Hair",
    "cat-makeup": "Makeup",
    "cat-hair": "Hair"
  };
  var budgetTouched = false;

  cards.forEach(function (card) {
    if (!card.dataset.price) {
      var priceEl = $(".card-price", card);
      var match = priceEl ? priceEl.textContent.match(/\d+/) : null;
      card.dataset.price = match ? match[0] : "0";
    }
  });

  function applyFilters() {
    var catEl = $('input[name="cat"]:checked');
    var cat = catEl ? CAT_BY_ID[catEl.id] : "All";
    var locs = $$('input[name="loc"]:checked').map(function (i) { return i.value; });
    var serviceLocs = $$('input[name="service_loc"]:checked').map(function (i) { return i.value; });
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
      if (ok && locs.length && locs.indexOf(d.loc) === -1) ok = false;
      if (ok && serviceLocs.length) {
        var cardServiceLocs = (d.serviceLoc || "").split(",").map(function (s) { return s.trim(); });
        ok = serviceLocs.some(function (s) { return cardServiceLocs.indexOf(s) !== -1; });
      }
      if (ok && budgetTouched && (price < lo || price > hi)) ok = false;
      if (ok && query) {
        var haystack = [d.cat, d.loc, d.serviceLoc, d.price].join(" ").toLowerCase();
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

  document.addEventListener("change", function (e) {
    if (e.target.matches('input[name="cat"], input[name="loc"], input[name="service_loc"]')) {
      applyFilters();
    }
  });

  searchForm.addEventListener("submit", function (e) { e.preventDefault(); applyFilters(); });
  searchInput.addEventListener("input", applyFilters);

  sortSelect.addEventListener("change", applySort);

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

  function showUploadedFile(file) {
    if (!file || !file.type.startsWith("image/")) return;
    var reader = new FileReader();
    reader.onload = function (e) {
      previewImg.src = e.target.result;
      uploadFileName.textContent = file.name;
      uploadPlaceholder.hidden = true;
      uploadPreview.hidden = false;
    };
    reader.readAsDataURL(file);
  }

  function resetUpload() {
    previewImg.src = "";
    uploadFileName.textContent = "";
    uploadPreview.hidden = true;
    uploadPlaceholder.hidden = false;
  }

  if (photoUpload) {
    photoUpload.addEventListener("change", function () {
      if (photoUpload.files && photoUpload.files[0]) {
        showUploadedFile(photoUpload.files[0]);
      }
    });
  }

  if (uploadBox) {
    uploadBox.addEventListener("dragover", function (e) {
      e.preventDefault();
      uploadBox.classList.add("is-dragover");
    });
    uploadBox.addEventListener("dragleave", function () {
      uploadBox.classList.remove("is-dragover");
    });
    uploadBox.addEventListener("drop", function (e) {
      e.preventDefault();
      uploadBox.classList.remove("is-dragover");
      var file = e.dataTransfer && e.dataTransfer.files[0];
      if (file) {
        showUploadedFile(file);
      }
    });
  }

  panelForm.addEventListener("submit", function (e) { e.preventDefault(); });

  panelForm.addEventListener("reset", function () {
    budgetTouched = false;
    resetUpload();
    setTimeout(applyFilters, 0);
  });

  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape" && window.location.hash === "#filters") {
      window.location.hash = "#artists";
    }
  });

  applySort();
  applyFilters();
})();