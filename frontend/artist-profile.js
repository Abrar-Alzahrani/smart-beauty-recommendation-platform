// DOM Elements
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

let selectedRating = 0;
const reviews = [];

// Open & Close Modal Functions
function openModal() {
  reviewModal.classList.add('open');
}

function closeModal() {
  reviewModal.classList.remove('open');
  ratingError.style.display = 'none';
}

openReviewBtn.addEventListener('click', openModal);
openReviewBtnSecondary.addEventListener('click', openModal);
closeModalBtn.addEventListener('click', closeModal);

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
    ratingError.style.display = 'none';
    updateStars(selectedRating, false);
  });
});

// Submit Review
reviewForm.addEventListener('submit', (e) => {
  e.preventDefault();

  if (selectedRating === 0) {
    ratingError.style.display = 'block';
    return;
  }

  const name = document.getElementById('reviewerName').value.trim();
  const comment = document.getElementById('reviewerComment').value.trim();

  if (!name || !comment) return;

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

// Render Reviews List
function renderReviews() {
  if (reviews.length === 0) return;

  emptyState.style.display = 'none';
  reviewsList.style.display = 'flex';
  addMoreWrapper.style.display = 'block';

  // Calculate Average Rating
  const avg = (reviews.reduce((sum, r) => sum + r.rating, 0) / reviews.length).toFixed(1);
  ratingText.textContent = `${avg} (${reviews.length} ${reviews.length === 1 ? 'review' : 'reviews'})`;
  statusBadge.textContent = 'Verified Artist';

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

// Prevent XSS
function escapeHTML(str) {
  const div = document.createElement('div');
  div.textContent = str;
  return div.innerHTML;
}