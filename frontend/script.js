document.addEventListener('DOMContentLoaded', () => {

  const passwordInput = document.getElementById('password');
  const toggleBtn = document.getElementById('toggle-password');
  const eyeIcon = document.getElementById('eye-icon');

  if (passwordInput && toggleBtn && eyeIcon) {
    const eyeOff = eyeIcon.innerHTML;
    const eyeOn = '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>';

    toggleBtn.addEventListener('click', () => {
      const hidden = passwordInput.type === 'password';
      passwordInput.type = hidden ? 'text' : 'password';
      eyeIcon.innerHTML = hidden ? eyeOn : eyeOff;
      toggleBtn.setAttribute('aria-label', hidden ? 'Hide password' : 'Show password');
    });
  }

  const signinForm = document.getElementById('signin-form');
  if (signinForm) {
    signinForm.addEventListener('submit', (e) => {
      e.preventDefault();
      alert('Signed in (demo)');
    });
  }

  const signupForm = document.getElementById('signup-form');
  if (signupForm) {
    signupForm.addEventListener('submit', (e) => {
      e.preventDefault();
      alert('Account created (demo)');
    });
  }

  const reviewModal = document.getElementById('reviewModal');
  const openReviewBtn = document.getElementById('openReviewBtn');
  const openReviewBtnSecondary = document.getElementById('openReviewBtnSecondary');
  const closeModalBtn = document.getElementById('closeModalBtn');
  const starBtns = document.querySelectorAll('.star-btn');
  const reviewForm = document.getElementById('reviewForm');
  const ratingError = document.getElementById('ratingError');

  const emptyState = document.getElementById('emptyState');
  const reviewsList = document.getElementById('reviewsList');
  const addMoreWrapper = document.getElementById('addMoreWrapper');
  const ratingText = document.getElementById('ratingText');
  const statusBadge = document.getElementById('statusBadge');

  if (reviewModal) {
    let selectedRating = 0;
    const reviews = [];

    function openModal() {
      reviewModal.classList.add('open');
    }

    function closeModal() {
      reviewModal.classList.remove('open');
      if (ratingError) ratingError.style.display = 'none';
    }

    if (openReviewBtn) openReviewBtn.addEventListener('click', openModal);
    if (openReviewBtnSecondary) openReviewBtnSecondary.addEventListener('click', openModal);
    if (closeModalBtn) closeModalBtn.addEventListener('click', closeModal);

    reviewModal.addEventListener('click', (e) => {
      if (e.target === reviewModal) closeModal();
    });

    document.addEventListener('keydown', (e) => {
      if (e.key === 'Escape' && reviewModal.classList.contains('open')) {
        closeModal();
      }
    });

    function updateStars(rating, isHover = false) {
      starBtns.forEach((btn) => {
        const val = Number(btn.dataset.value);
        btn.classList.remove('active', 'hovered');
        if (val <= rating) {
          btn.classList.add(isHover ? 'hovered' : 'active');
        }
      });
    }

    starBtns.forEach((btn) => {
      btn.addEventListener('mouseenter', () => {
        updateStars(Number(btn.dataset.value), true);
      });

      btn.addEventListener('mouseleave', () => {
        updateStars(selectedRating, false);
      });

      btn.addEventListener('click', () => {
        selectedRating = Number(btn.dataset.value);
        if (ratingError) ratingError.style.display = 'none';
        updateStars(selectedRating, false);
      });
    });

    if (reviewForm) {
      reviewForm.addEventListener('submit', (e) => {
        e.preventDefault();

        if (selectedRating === 0) {
          if (ratingError) ratingError.style.display = 'block';
          return;
        }

        const nameInput = document.getElementById('reviewerName');
        const commentInput = document.getElementById('reviewerComment');
        
        if (!nameInput || !commentInput) return;

        const name = nameInput.value.trim();
        const comment = commentInput.value.trim();

        if (!name || !comment) return;

        reviews.unshift({
          name,
          rating: selectedRating,
          comment
        });

        renderReviews();

        reviewForm.reset();
        selectedRating = 0;
        updateStars(0);
        closeModal();
      });
    }

    function renderReviews() {
      if (reviews.length === 0) return;

      if (emptyState) emptyState.style.display = 'none';
      if (reviewsList) reviewsList.style.display = 'flex';
      if (addMoreWrapper) addMoreWrapper.style.display = 'block';

      const avg = (reviews.reduce((sum, r) => sum + r.rating, 0) / reviews.length).toFixed(1);
      if (ratingText) ratingText.textContent = `${avg} (${reviews.length} ${reviews.length === 1 ? 'review' : 'reviews'})`;
      if (statusBadge) statusBadge.textContent = 'Verified Artist';

      if (reviewsList) {
        reviewsList.innerHTML = reviews.map((r) => {
          const starsStr = '★'.repeat(r.rating) + '☆'.repeat(5 - r.rating);
          return `
            <div class="review-item">
              <div class="review-item-top">
                <span class="review-author">${escapeHTML(r.name)}</span>
                <span class="review-stars">${starsStr}</span>
              </div>
              <p class="review-text">${escapeHTML(r.comment)}</p>
            </div>
          `;
        }).join('');
      }
    }

    function escapeHTML(str) {
      const div = document.createElement('div');
      div.textContent = str;
      return div.innerHTML;
    }
  }

  const searchInput = document.getElementById('searchInput');
  const searchForm = document.querySelector('.search-row');
  const panelForm = document.querySelector('.panel');

  if (searchInput && searchForm && panelForm) {
    const cards = Array.from(document.querySelectorAll('.card'));
    const noResults = document.getElementById('noResults');
    const sortSelect = document.querySelector('.sort select');
    const minRange = document.querySelector('input[name="min"]');
    const maxRange = document.querySelector('input[name="max"]');
    const minNum = document.querySelector('input[name="min_price"]');
    const maxNum = document.querySelector('input[name="max_price"]');

    const uploadBox = document.getElementById('uploadBox');
    const photoUpload = document.getElementById('photoUpload');
    const uploadPlaceholder = document.getElementById('uploadPlaceholder');
    const uploadPreview = document.getElementById('uploadPreview');
    const previewImg = document.getElementById('previewImg');
    const uploadFileName = document.getElementById('uploadFileName');

    const CAT_BY_ID = {
      'cat-all': 'All',
      'cat-mh': 'Makeup & Hair',
      'cat-makeup': 'Makeup',
      'cat-hair': 'Hair'
    };
    let budgetTouched = false;

    cards.forEach((card) => {
      if (!card.dataset.price) {
        const priceEl = card.querySelector('.card-price');
        const match = priceEl ? priceEl.textContent.match(/\d+/) : null;
        card.dataset.price = match ? match[0] : '0';
      }
    });

    function applyFilters() {
      const catEl = document.querySelector('input[name="cat"]:checked');
      const cat = catEl ? CAT_BY_ID[catEl.id] : 'All';
      const locs = Array.from(document.querySelectorAll('input[name="loc"]:checked')).map(i => i.value);
      const serviceLocs = Array.from(document.querySelectorAll('input[name="service_loc"]:checked')).map(i => i.value);
      const query = searchInput.value.trim().toLowerCase();
      const a = minNum ? (Number(minNum.value) || 0) : 0;
      const b = maxNum ? (Number(maxNum.value) || 0) : 0;
      const lo = Math.min(a, b);
      const hi = Math.max(a, b);
      let shown = 0;

      cards.forEach((card) => {
        const d = card.dataset;
        const price = Number(d.price);
        let ok = true;

        if (cat !== 'All' && d.cat !== cat) ok = false;
        if (ok && locs.length && locs.indexOf(d.loc) === -1) ok = false;
        if (ok && serviceLocs.length) {
          const cardServiceLocs = (d.serviceLoc || '').split(',').map(s => s.trim());
          ok = serviceLocs.some(s => cardServiceLocs.indexOf(s) !== -1);
        }
        if (ok && budgetTouched && (price < lo || price > hi)) ok = false;
        if (ok && query) {
          const haystack = [d.cat, d.loc, d.serviceLoc, d.price].join(' ').toLowerCase();
          ok = haystack.indexOf(query) !== -1;
        }

        card.classList.toggle('is-hidden', !ok);
        if (ok) shown++;
      });

      if (noResults) noResults.hidden = shown !== 0;
    }

    function applySort() {
      if (!sortSelect) return;
      const desc = sortSelect.value === 'desc';
      cards.forEach((card) => {
        const price = Number(card.dataset.price);
        card.style.order = String(desc ? 1000 - price : price);
      });
    }

    document.addEventListener('change', (e) => {
      if (e.target.matches('input[name="cat"], input[name="loc"], input[name="service_loc"]')) {
        applyFilters();
      }
    });

    searchForm.addEventListener('submit', (e) => { e.preventDefault(); applyFilters(); });
    searchInput.addEventListener('input', applyFilters);

    if (sortSelect) sortSelect.addEventListener('change', applySort);

    function fromSliders(changed) {
      if (!minRange || !maxRange || !minNum || !maxNum) return;
      let lo = Number(minRange.value);
      let hi = Number(maxRange.value);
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
      if (!minRange || !maxRange || !minNum || !maxNum) return;
      if (minNum.value !== '') minRange.value = minNum.value;
      if (maxNum.value !== '') maxRange.value = maxNum.value;
      budgetTouched = true;
      applyFilters();
    }

    if (minRange) minRange.addEventListener('input', () => fromSliders(minRange));
    if (maxRange) maxRange.addEventListener('input', () => fromSliders(maxRange));
    if (minNum) minNum.addEventListener('input', fromNumbers);
    if (maxNum) maxNum.addEventListener('input', fromNumbers);

    function showUploadedFile(file) {
      if (!file || !file.type.startsWith('image/')) return;
      const reader = new FileReader();
      reader.onload = (e) => {
        if (previewImg) previewImg.src = e.target.result;
        if (uploadFileName) uploadFileName.textContent = file.name;
        if (uploadPlaceholder) uploadPlaceholder.hidden = true;
        if (uploadPreview) uploadPreview.hidden = false;
      };
      reader.readAsDataURL(file);
    }

    function resetUpload() {
      if (previewImg) previewImg.src = '';
      if (uploadFileName) uploadFileName.textContent = '';
      if (uploadPreview) uploadPreview.hidden = true;
      if (uploadPlaceholder) uploadPlaceholder.hidden = false;
    }

    if (photoUpload) {
      photoUpload.addEventListener('change', () => {
        if (photoUpload.files && photoUpload.files[0]) {
          showUploadedFile(photoUpload.files[0]);
        }
      });
    }

    if (uploadBox) {
      uploadBox.addEventListener('dragover', (e) => {
        e.preventDefault();
        uploadBox.classList.add('is-dragover');
      });
      uploadBox.addEventListener('dragleave', () => {
        uploadBox.classList.remove('is-dragover');
      });
      uploadBox.addEventListener('drop', (e) => {
        e.preventDefault();
        uploadBox.classList.remove('is-dragover');
        const file = e.dataTransfer && e.dataTransfer.files[0];
        if (file) {
          showUploadedFile(file);
        }
      });
    }

    panelForm.addEventListener('submit', (e) => { e.preventDefault(); });

    panelForm.addEventListener('reset', () => {
      budgetTouched = false;
      resetUpload();
      setTimeout(applyFilters, 0);
    });

    document.addEventListener('keydown', (e) => {
      if (e.key === 'Escape' && window.location.hash === '#filters') {
        window.location.hash = '#artists';
      }
    });

    applySort();
    applyFilters();
  }

});
