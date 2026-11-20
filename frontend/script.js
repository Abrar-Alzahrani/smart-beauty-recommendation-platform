document.addEventListener('DOMContentLoaded', () => {

  // --- 1. Show / Hide Password (Used in Sign In and Sign Up pages) ---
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

  // --- 2. Sign In Form Submission ---
  const signinForm = document.getElementById('signin-form');
  if (signinForm) {
    signinForm.addEventListener('submit', (e) => {
      e.preventDefault();
      // TODO: connect to your backend login here
      alert('Signed in (demo)');
    });
  }

  // --- 3. Sign Up Form Submission ---
  const signupForm = document.getElementById('signup-form');
  if (signupForm) {
    signupForm.addEventListener('submit', (e) => {
      e.preventDefault();
      // TODO: send fullname, email and password to your backend here
      alert('Account created (demo)');
    });
  }

  // --- 4. Artist Profile Page (Modal & Reviews Functionality) ---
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

    // Open & Close Modal Functions
    async function openModal() {
      const nameInput = document.getElementById('reviewerName');

      if (nameInput) {
        nameInput.readOnly = true;
        try {
          const res = await fetch('/api/auth/me');
          if (res.ok) {
            const user = await res.json();
            if (user.full_name) {
              nameInput.value = user.full_name;
            }
          }
        } catch (err) {
          console.error('Error loading current user:', err);
        }
      }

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

    // Star Rating Hover & Selection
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

    // Submit Review Form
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

        if (!name) return;

        reviews.unshift({
          name,
          rating: selectedRating,
          comment
        });

        renderReviews();

        // Reset form & close modal
        reviewForm.reset();
        selectedRating = 0;
        updateStars(0);
        closeModal();
      });
    }

    // Render Reviews List
    function renderReviews() {
      if (reviews.length === 0) return;

      if (emptyState) emptyState.style.display = 'none';
      if (reviewsList) reviewsList.style.display = 'flex';
      if (addMoreWrapper) addMoreWrapper.style.display = 'block';

      // Calculate Average Rating
      const avg = (reviews.reduce((sum, r) => sum + r.rating, 0) / reviews.length).toFixed(1);
      if (ratingText) ratingText.textContent = `${avg} (${reviews.length} ${reviews.length === 1 ? 'review' : 'reviews'})`;
      if (statusBadge) statusBadge.textContent = 'Verified Artist';

    if (reviewsList) {
        reviewsList.innerHTML = reviews.map((r) => {
          const starsStr = '★'.repeat(r.rating) + '☆'.repeat(5 - r.rating);
          const commentHTML = r.comment
            ? `<p class="review-text">${escapeHTML(r.comment)}</p>`
            : '';
          return `
            <div class="review-item">
              <div class="review-item-top">
                <span class="review-author">${escapeHTML(r.name)}</span>
                <span class="review-stars">${starsStr}</span>
              </div>
              ${commentHTML}
            </div>
          `;
        }).join('');
      }
    }
    // Prevent XSS
    function escapeHTML(str) {
      const div = document.createElement('div');
      div.textContent = str;
      return div.innerHTML;
    }
  }

});
