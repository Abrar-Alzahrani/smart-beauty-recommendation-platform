// =====================================================
// artists-ui.js — talks to backend artists.js
//   Part 1: HOME + FIND ARTISTS  -> GET /api/artists
//   Part 2: ARTIST PROFILE       -> GET /api/artists/:id
// Needs: common.js (load it first)
// =====================================================

// ----- Part 1: HOME + FIND ARTISTS (cards, search, filters, sort) -----
(() => {
  const cards = $('#artistCards');
  if (!cards) return;

  // Builds one artist card (image, name, category, price, view link)
  function artistCard(a) {
    const card = el('article', 'card');

    const imageBox = el('div', 'card-img');
    if (a.profile_image_url) {
      const img = el('img');
      img.src = a.profile_image_url;
      img.alt = `${a.full_name} portfolio`;
      img.loading = 'lazy';
      img.onerror = () => { imageBox.replaceChildren(el('span', 'image-fallback', 'Image unavailable')); };
      imageBox.append(img);
    } else {
      imageBox.append(el('span', 'image-fallback', 'No image available'));
    }

    const hasRegular = number(a.min_regular_price) !== null;
    const hasBridal = number(a.bridal_price_start) !== null;
    const priceText = hasRegular
      ? `From ${money(a.min_regular_price)}`
      : (hasBridal ? `Bridal from ${money(a.bridal_price_start)}` : `From ${money(null)}`);

    const info = el('div', 'artist-card-info');
    info.append(
      el('strong', '', a.full_name),
      el('span', '', categoryLabel[a.service_category] || a.service_category),
      el('span', '', priceText)
    );

    // Link to the artist profile page
    const body = el('div', 'card-body');
    const link = el('a', 'card-view', 'view');
    link.href = `artist-profile.html?id=${encodeURIComponent(a.artist_id)}`;
    body.append(link);

    card.append(imageBox, info, body);
    return card;
  }

  const isExplore = !!$('.explore'); // true on Find artists page
  let all = [];
  const search = $('#searchInput'), sort = $('.sort select'), panel = $('.panel'), noResults = $('#noResults');
  const catInputs = $$('input[name="cat"]');
  const minSlider = panel?.querySelector('input[name="min"]'), maxSlider = panel?.querySelector('input[name="max"]');
  const minBox = panel?.querySelector('input[name="min_price"]'), maxBox = panel?.querySelector('input[name="max_price"]');
  const params = new URLSearchParams(location.search);
  if (search) search.value = params.get('q') || '';
  const selectedCategory = () =>
    ({ 'cat-mh': 'both', 'cat-makeup': 'makeup', 'cat-hair': 'hair' }[catInputs.find(x => x.checked)?.id] || 'all');

  // Keeps the budget sliders and number boxes in sync
  // source: 'minSlider' | 'maxSlider' | 'slider' (read from sliders) or 'min' | 'max' (read from number boxes)
  function syncBudget(source) {
    if (!minSlider || !maxSlider || !minBox || !maxBox) return;
    const minBound = Number(minSlider.min);
    const maxBound = Number(maxSlider.max);
    const fromSlider = source === 'minSlider' || source === 'maxSlider' || source === 'slider';
    let minVal = number(fromSlider ? minSlider.value : minBox.value);
    let maxVal = number(fromSlider ? maxSlider.value : maxBox.value);
    if (minVal !== null) minVal = Math.max(minBound, Math.min(maxBound, minVal));
    if (maxVal !== null) maxVal = Math.max(minBound, Math.min(maxBound, maxVal));
    if (minVal !== null && maxVal !== null && minVal > maxVal) {
      if (source === 'min' || source === 'minSlider') maxVal = minVal;
      else minVal = maxVal;
    }
    if (minVal !== null) { minSlider.value = minVal; minBox.value = minVal; }
    if (maxVal !== null) { maxSlider.value = maxVal; maxBox.value = maxVal; }
  }

  // Sets the budget limits from the real artist prices
  function setBudgetBounds() {
    if (!minSlider || !maxSlider || !minBox || !maxBox) return;
    const prices = all.flatMap(a => [a.min_regular_price, a.max_regular_price, a.bridal_price_start])
      .map(number).filter(p => p !== null && Number.isFinite(p));
    if (!prices.length) return;
    const step = Number(minSlider.step) || 100;
    const low = Math.floor(Math.min(...prices) / step) * step;
    const high = Math.ceil(Math.max(...prices) / step) * step;
    [minSlider, maxSlider, minBox, maxBox].forEach(input => { input.min = low; input.max = high; });
    // Setting the "value" attribute makes "Clear all" return to these prices
    [minSlider, minBox].forEach(input => { input.setAttribute('value', low); input.value = low; });
    [maxSlider, maxBox].forEach(input => { input.setAttribute('value', high); input.value = high; });
  }

  // Applies search, category, area, location, budget and sort, then draws cards
  function render() {
    const term = (search?.value || '').trim().toLocaleLowerCase();
    const cat = selectedCategory();
    const areas = $$('input[name="loc"]:checked', panel || document).map(x => x.value.trim().toLowerCase());
    const locations = $$('input[name="service_loc"]:checked', panel || document)
      .map(x => Object.keys(locationLabel).find(k => locationLabel[k] === x.value)).filter(Boolean);
    const min = number(minBox?.value), max = number(maxBox?.value);

    const result = all.filter(a => {
      // Search by name
      if (term && !a.full_name.toLocaleLowerCase().includes(term)) return false;
      // Category
      if (cat === 'both' && a.service_category !== 'both') return false;
      if ((cat === 'makeup' || cat === 'hair') && a.service_category !== cat) return false;
      // Area and service location
      const artistLocs = Array.isArray(a.locations) ? a.locations : [];
      if (areas.length && !artistLocs.some(loc => areas.includes(String(loc.area_code || '').toLowerCase()))) return false;
      if (locations.length && !artistLocs.some(loc =>
        locations.includes(String(loc.location_type || '').toLowerCase()) &&
        (areas.length === 0 || areas.includes(String(loc.area_code || '').toLowerCase())))) return false;
      // Budget (Find artists page only)
      if (isExplore && (min !== null || max !== null)) {
        const regLo = number(a.min_regular_price);
        const regHi = number(a.max_regular_price) ?? regLo;
        const bridal = number(a.bridal_price_start);
        const regularMatches = (regLo !== null || regHi !== null) &&
          !((regLo !== null && max !== null && regLo > max) || (regHi !== null && min !== null && regHi < min));
        const bridalMatches = bridal !== null &&
          !((min !== null && bridal < min) || (max !== null && bridal > max));
        if (!regularMatches && !bridalMatches) return false;
      }
      return true;
    });

    // Sort by price
    if (sort) {
      const direction = sort.value === 'desc' ? -1 : 1;
      result.sort((a, b) => {
        const priceA = number(a.min_regular_price) ?? number(a.bridal_price_start) ?? Infinity;
        const priceB = number(b.min_regular_price) ?? number(b.bridal_price_start) ?? Infinity;
        return direction * (priceA - priceB);
      });
    }

    // Home shows the first 4 artists, Find artists shows all
    cards.replaceChildren(...(isExplore ? result : result.slice(0, 4)).map(artistCard));
    if (noResults) {
      noResults.hidden = result.length > 0;
      noResults.textContent = result.length ? '' : 'No artists match your search.';
    }
  }

  // Get all artists from the backend
  cards.append(el('p', 'integration-message', 'Loading artists...'));
  api('/api/artists')
    .then(data => { all = data.artists; setBudgetBounds(); render(); })
    .catch(err => { cards.replaceChildren(el('p', 'integration-message', `Could not load artists: ${err.message}`)); });

  // Events: category, sort, search, filters panel, budget
  catInputs.forEach(input => input.addEventListener('change', render));
  sort?.addEventListener('change', render);
  $('.search-row')?.addEventListener('submit', e => { e.preventDefault(); render(); });
  panel?.addEventListener('submit', e => { e.preventDefault(); render(); location.hash = 'artists'; });
  const show = panel?.querySelector('.btn-show');
  show?.addEventListener('click', e => { e.preventDefault(); render(); location.hash = 'artists'; });
  panel?.addEventListener('reset', () => setTimeout(() => { syncBudget('slider'); render(); }, 0));
  minSlider?.addEventListener('input', () => { syncBudget('minSlider'); render(); });
  maxSlider?.addEventListener('input', () => { syncBudget('maxSlider'); render(); });
  minBox?.addEventListener('change', () => { syncBudget('min'); render(); });
  maxBox?.addEventListener('change', () => { syncBudget('max'); render(); });
})();

// ----- Part 2: ARTIST PROFILE details (id comes from ?id= in the URL) -----
// Fills: name, category, tags, avatar, portfolio, prices, locations,
// WhatsApp and social media buttons. Reviews are in reviews-ui.js
(() => {
  const profile = $('.profile-header-card');
  if (!profile) return;

  const id = new URLSearchParams(location.search).get('id');
  const title = $('.artist-details h1'), subtitle = $('.artist-subtitle'), tags = $('.specialty-tags');
  const avatar = $('.avatar-placeholder'), portfolio = $('.portfolio-grid'), lists = $$('.info-card .pricing-list');
  const whatsapp = $('.btn-whatsapp'), social = $('.btn-social');

  // Clear the page before filling it
  if (tags) tags.replaceChildren();
  if (portfolio) portfolio.replaceChildren();
  if (lists[0]) lists[0].replaceChildren();
  if (lists[1]) lists[1].replaceChildren();
  if (whatsapp) whatsapp.hidden = true;
  if (social) social.hidden = true;

  // No valid id in the URL
  if (!id || !/^\d+$/.test(id)) { title.textContent = 'Choose an artist from Find Artists'; return; }

  // One row in the prices / locations lists
  function row(label, value) {
    const r = el('div', 'pricing-row');
    r.append(el('span', '', label), el('span', '', value));
    return r;
  }

  // Get the artist details and fill the page
  api(`/api/artists/${encodeURIComponent(id)}`).then(({ artist: a }) => {
    // Name and category
    title.textContent = a.full_name;
    document.title = `${a.full_name} - Smart Beauty`;
    subtitle.textContent = categoryLabel[a.service_category] || 'Beauty Artist';

    // Specialty tags (comma separated in the database)
    if (tags) {
      const serviceTags = String(a.service_tags || a.serviceTags || '')
        .split(',')
        .map(t => t.trim())
        .filter(Boolean);
      for (const tag of serviceTags) tags.append(el('span', 'tag-pill', tag));
    }

    // Avatar + portfolio images
    if (a.images?.length) {
      const avatarImage = a.images.find(i => Number(i.is_profile_avatar) === 1) || a.images[0];
      if (avatarImage?.image_url_full) {
        const img = el('img');
        img.src = avatarImage.image_url_full;
        img.alt = a.full_name;
        avatar.replaceChildren(img);
      }

      // Portfolio images (makeup and hair mixed one after the other)
      const rawPortfolio = a.images.filter(item => item !== avatarImage && Number(item.is_profile_avatar) !== 1);
      const makeup = rawPortfolio.filter(i => (i.image_url || i.image_url_full || '').toLowerCase().includes('/makeup/'));
      const hair = rawPortfolio.filter(i => (i.image_url || i.image_url_full || '').toLowerCase().includes('/hair/'));
      const rest = rawPortfolio.filter(i => !makeup.includes(i) && !hair.includes(i));
      const portfolioItems = [];
      const max = Math.max(makeup.length, hair.length);
      for (let i = 0; i < max; i++) {
        if (makeup[i]) portfolioItems.push(makeup[i]);
        if (hair[i]) portfolioItems.push(hair[i]);
      }
      portfolioItems.push(...rest);

      for (const item of portfolioItems) {
        if (!item.image_url_full) continue;
        const slot = el('div', 'portfolio-slot');
        const img = el('img');
        img.src = item.image_url_full;
        img.alt = `${a.full_name} portfolio`;
        img.loading = 'lazy';
        slot.append(img);
        portfolio.append(slot);
      }
    }

    // Prices section
    const minRegular = number(a.min_regular_price);
    const maxRegular = number(a.max_regular_price);
    if (minRegular !== null && maxRegular !== null) {
      lists[0].append(row('Regular occasions', `${money(minRegular)} – ${money(maxRegular)}`));
    } else if (minRegular !== null) {
      lists[0].append(row('Regular occasions', `From ${money(minRegular)}`));
    } else if (maxRegular !== null) {
      lists[0].append(row('Regular occasions', `Up to ${money(maxRegular)}`));
    }
    if (number(a.bridal_price_start) !== null) lists[0].append(row('Bridal package', `From ${money(a.bridal_price_start)}`));

    // Locations section (grouped by type)
    if (!a.locations?.length) {
      lists[1].append(row('Locations', 'Not listed'));
    } else {
      const grouped = new Map();
      const salonName = String(a.salon_name || '').trim();
      for (const loc of a.locations) {
        const typeLabel = locationLabel[loc.location_type] || loc.location_type;
        let areaText = `${areaLabel[loc.area_code] || loc.area_code} Jeddah`;
        if (loc.location_type === 'salon' && salonName) areaText = `${salonName} (${areaText})`;
        if (!grouped.has(typeLabel)) grouped.set(typeLabel, []);
        if (!grouped.get(typeLabel).includes(areaText)) grouped.get(typeLabel).push(areaText);
      }
      for (const [typeLabel, areas] of grouped) lists[1].append(row(typeLabel, areas.join('، ')));
    }

    // WhatsApp link from the phone number
    // Use only valid international phone digits; never guess a missing number.
    let phone = String(a.whatsapp_number || '').replace(/[^\d]/g, '');
    if (phone.startsWith('00')) phone = phone.slice(2);
    if (/^05\d{8}$/.test(phone)) phone = '966' + phone.slice(1);
    else if (/^5\d{8}$/.test(phone)) phone = '966' + phone;
    if (/^\d{10,15}$/.test(phone)) { whatsapp.href = `https://wa.me/${phone}`; whatsapp.hidden = false; }

    // Social media / portfolio link (only http/https)
    try {
      const u = new URL(a.portfolio_url);
      if (['https:', 'http:'].includes(u.protocol)) {
        social.href = u.href;
        social.target = '_blank';
        social.rel = 'noopener noreferrer';
        social.hidden = false;
      }
    } catch {}
  }).catch(err => { title.textContent = `Unable to load artist: ${err.message}`; });
})();
