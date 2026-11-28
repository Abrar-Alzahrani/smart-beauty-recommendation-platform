// =====================================================
// reviews-ui.js — talks to backend reviews.js
//   GET  /api/artists/:id/reviews  -> list + average rating
//   POST /api/artists/:id/reviews  -> add / update a review
// Used on the ARTIST PROFILE page (reviews card + review popup)
// Needs: common.js (load it first)
// =====================================================
(() => {
  if (!$('.profile-header-card')) return;

  const id = new URLSearchParams(location.search).get('id');
  const reviewButtons = $$('#openReviewBtn, #openReviewBtnSecondary');
  const ratingText = $('#ratingText');
  const emptyState = $('#emptyState');
  const reviewPromptText = $('#reviewPromptText');
  const reviewsList = $('#reviewsList');
  const addMoreWrapper = $('#addMoreWrapper');
  const modal = $('#reviewModal');
  const closeModalBtn = $('#closeModalBtn');
  const reviewForm = $('#reviewForm');
  const starButtons = $$('#starRatingContainer .star-btn');
  const ratingError = $('#ratingError');
  const reviewerNameInput = $('#reviewerName');
  const reviewerCommentInput = $('#reviewerComment');
  let selectedRating = 0;

  // Highlights the selected stars in the review popup
  function setStars(val) {
    selectedRating = val;
    if (ratingError) ratingError.style.display = 'none';
    starButtons.forEach(btn => {
      const active = Number(btn.dataset.value) <= val;
      btn.classList.toggle('active', active);
      const poly = btn.querySelector('polygon');
      if (poly) poly.setAttribute('fill', active ? 'currentColor' : 'none');
    });
  }

  starButtons.forEach(btn => {
    btn.addEventListener('click', () => setStars(Number(btn.dataset.value)));
  });

  // Open review popup (redirects to login if not signed in)
  function openModal() {
    if (!currentUser?.user_id) {
      alert('Please sign in first to write a review.');
      location.href = 'login.html';
      return;
    }
    if (reviewerNameInput) {
      reviewerNameInput.value = currentUser.full_name || '';
      reviewerNameInput.readOnly = true;
    }
    if (reviewerCommentInput) reviewerCommentInput.value = '';
    if (ratingError) ratingError.style.display = 'none';
    setStars(0);
    if (modal) modal.style.display = 'flex';
  }

  function closeModal() {
    if (modal) modal.style.display = 'none';
  }

  closeModalBtn?.addEventListener('click', closeModal);
  modal?.addEventListener('click', e => { if (e.target === modal) closeModal(); });

  // Load reviews and average rating from the backend
  async function loadReviews(artistId) {
    try {
      const data = await api(`/api/artists/${encodeURIComponent(artistId)}/reviews`);
      if (ratingText) {
        ratingText.textContent = data.count
          ? `${data.averageRating} / 5 (${data.count} ${data.count === 1 ? 'review' : 'reviews'})`
          : 'No reviews yet';
      }
      if (reviewsList && emptyState && addMoreWrapper) {
        if (data.reviews?.length) {
          emptyState.style.display = 'none';
          reviewsList.style.display = '';
          addMoreWrapper.style.display = '';
          reviewsList.replaceChildren(...data.reviews.map(r => {
            const item = el('div', 'review-item');
            const top = el('div', 'review-top');
            const starsCount = Math.max(1, Math.min(5, Number(r.rating) || 0));
            const starsText = '★'.repeat(starsCount) + '☆'.repeat(5 - starsCount);
            top.append(
              el('span', 'review-author', r.full_name),
              el('span', 'review-stars', starsText)
            );
            item.append(top);
            if (r.comment) item.append(el('p', 'review-comment', r.comment));
            return item;
          }));
        } else {
          reviewsList.style.display = 'none';
          addMoreWrapper.style.display = 'none';
          emptyState.style.display = '';
        }
      }
    } catch {}
  }

  // Send a new review to the backend
  reviewForm?.addEventListener('submit', async e => {
    e.preventDefault();
    if (!currentUser?.user_id) return openModal();
    if (!selectedRating) {
      if (ratingError) ratingError.style.display = 'block';
      else alert('Please select a star rating.');
      return;
    }
    try {
      await api(`/api/artists/${encodeURIComponent(id)}/reviews`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          user_id: currentUser.user_id,
          rating: selectedRating,
          comment: reviewerCommentInput?.value.trim() || '',
        }),
      });
      closeModal();
      await loadReviews(id);
    } catch (err) {
      alert(err.message);
    }
  });

  // Text above the Write a Review button
  if (reviewPromptText) {
    reviewPromptText.textContent = currentUser?.user_id
      ? 'Share your experience with this artist.'
      : 'Sign in to share your experience with this artist.';
  }

  // Write a Review buttons
  reviewButtons.forEach(btn => {
    btn.style.display = '';
    btn.disabled = false;
    btn.title = currentUser?.user_id ? 'Write a review' : 'Sign in to review';
    btn.addEventListener('click', openModal);
  });

  $('#statusBadge').textContent = 'Artist profile';

  // Load reviews only when the URL has a valid artist id
  if (!id || !/^\d+$/.test(id)) return;
  loadReviews(id);
})();
