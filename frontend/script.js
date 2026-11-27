document.addEventListener('DOMContentLoaded', () => {
  const $ = (selector, root=document) => root.querySelector(selector);
  const $$ = (selector, root=document) => [...root.querySelectorAll(selector)];
  // Text labels shown for database values
  const categoryLabel = {makeup:'Makeup Artist',hair:'Hair Artist',both:'Makeup & Hair Artist'};
  const locationLabel = {client_home:"Client's Home",salon:'Salon',studio:'Studio',artist_home:"Artist's Home"};
  const areaLabel = {north:'North',central:'Central',south:'South'};
  // Helpers: number, money format, API call, create element
  const number = value => value === null || value === undefined || value === '' ? null : Number(value);
  const money = value => {const n=number(value);return n === null || !Number.isFinite(n)?'Not listed':`${n.toLocaleString('en-US')} SAR`;};
  async function api(url, options){const res=await fetch(url,options);const json=await res.json();if(!res.ok||!json.success)throw new Error(json.message||'Request failed');return json;}
  function el(tag, className, content){const node=document.createElement(tag);if(className)node.className=className;if(content!==undefined)node.textContent=content;return node;}

  // Signed-in user (saved in the browser as smart_beauty_user)
  let currentUser = null;
  try { currentUser = JSON.parse(localStorage.getItem('smart_beauty_user') || 'null'); } catch {}

  // Header button: show user name and Logout when signed in
  const authBtn = $('.auth-btn');
  if (authBtn && currentUser?.full_name) {
    authBtn.textContent = `${currentUser.full_name} (Logout)`;
    authBtn.href = '#';
    authBtn.addEventListener('click', (e) => {
      e.preventDefault();
      localStorage.removeItem('smart_beauty_user');
      location.reload();
    });
  }

  // Builds one artist card (image, name, category, price, view link)
  function artistCard(a){
    const card=el('article','card');
    const imageBox=el('div','card-img');
    if(a.profile_image_url){const img=el('img');img.src=a.profile_image_url;img.alt=`${a.full_name} portfolio`;img.loading='lazy';img.onerror=()=>{imageBox.replaceChildren(el('span','image-fallback','Image unavailable'));};imageBox.append(img);}
    else imageBox.append(el('span','image-fallback','No image available'));
    const hasRegular = number(a.min_regular_price) !== null;
    const hasBridal = number(a.bridal_price_start) !== null;
    const priceText = hasRegular
      ? `From ${money(a.min_regular_price)}`
      : (hasBridal ? `Bridal from ${money(a.bridal_price_start)}` : `From ${money(null)}`);
    const info=el('div','artist-card-info');info.append(el('strong','',a.full_name),el('span','',categoryLabel[a.service_category]||a.service_category),el('span','',priceText));
    // Link to the artist profile page
    const body=el('div','card-body');const link=el('a','card-view','view');link.href=`artist-profile.html?id=${encodeURIComponent(a.artist_id)}`;body.append(link);
    card.append(imageBox,info,body);return card;
  }
  // HOME + FIND ARTISTS: load and show artist cards
  const cards=$('#artistCards');
  if(cards){
    const isExplore=!!$('.explore');let all=[];
    const search=$('#searchInput'), sort=$('.sort select'), panel=$('.panel'), noResults=$('#noResults');
    const catInputs=$$('input[name="cat"]');
    const minSlider=panel?.querySelector('input[name="min"]'),maxSlider=panel?.querySelector('input[name="max"]');
    const minBox=panel?.querySelector('input[name="min_price"]'),maxBox=panel?.querySelector('input[name="max_price"]');
    const params=new URLSearchParams(location.search);if(search)search.value=params.get('q')||'';
    const selectedCategory=()=>({'cat-mh':'both','cat-makeup':'makeup','cat-hair':'hair'}[catInputs.find(x=>x.checked)?.id]||'all');

    // source: 'minSlider' | 'maxSlider' | 'slider' (read from sliders) or 'min' | 'max' (read from number boxes)
    // Keeps the budget sliders and number boxes in sync
    function syncBudget(source){
      if(!minSlider||!maxSlider||!minBox||!maxBox)return;
      const minBound=Number(minSlider.min);
      const maxBound=Number(maxSlider.max);
      const fromSlider=source==='minSlider'||source==='maxSlider'||source==='slider';
      let minVal=number(fromSlider?minSlider.value:minBox.value);
      let maxVal=number(fromSlider?maxSlider.value:maxBox.value);
      if(minVal!==null)minVal=Math.max(minBound,Math.min(maxBound,minVal));
      if(maxVal!==null)maxVal=Math.max(minBound,Math.min(maxBound,maxVal));
      if(minVal!==null&&maxVal!==null&&minVal>maxVal){
        if(source==='min'||source==='minSlider')maxVal=minVal;
        else minVal=maxVal;
      }
      if(minVal!==null){minSlider.value=minVal;minBox.value=minVal;}
      if(maxVal!==null){maxSlider.value=maxVal;maxBox.value=maxVal;}
    }

    // Sets the budget limits from the real artist prices
    function setBudgetBounds(){
      if(!minSlider||!maxSlider||!minBox||!maxBox)return;
      const prices=all.flatMap(a=>[a.min_regular_price,a.max_regular_price,a.bridal_price_start])
        .map(number).filter(p=>p!==null&&Number.isFinite(p));
      if(!prices.length)return;
      const step=Number(minSlider.step)||100;
      const low=Math.floor(Math.min(...prices)/step)*step;
      const high=Math.ceil(Math.max(...prices)/step)*step;
      [minSlider,maxSlider,minBox,maxBox].forEach(input=>{input.min=low;input.max=high;});
      // Setting the "value" attribute makes "Clear all" return to these prices
      [minSlider,minBox].forEach(input=>{input.setAttribute('value',low);input.value=low;});
      [maxSlider,maxBox].forEach(input=>{input.setAttribute('value',high);input.value=high;});
    }

    // Applies search, category, area, location, budget and sort, then draws cards
    function render(){
      const term=(search?.value||'').trim().toLocaleLowerCase();const cat=selectedCategory();
      const areas=$$('input[name="loc"]:checked',panel||document).map(x=>x.value.trim().toLowerCase());
      const locations=$$('input[name="service_loc"]:checked',panel||document).map(x=>Object.keys(locationLabel).find(k=>locationLabel[k]===x.value)).filter(Boolean);
      const min=number(minBox?.value),max=number(maxBox?.value);
      const result=all.filter(a=>{
        if(term&&!a.full_name.toLocaleLowerCase().includes(term))return false;
        if(cat==='both'&&a.service_category!=='both')return false;
        if((cat==='makeup'||cat==='hair')&&a.service_category!==cat)return false;
        const artistLocs=Array.isArray(a.locations)?a.locations:[];
        if(areas.length&&!artistLocs.some(loc=>areas.includes(String(loc.area_code||'').toLowerCase())))return false;
        if(locations.length&&!artistLocs.some(loc=>locations.includes(String(loc.location_type||'').toLowerCase())&&(areas.length===0||areas.includes(String(loc.area_code||'').toLowerCase()))))return false;
        if(isExplore&&(min!==null||max!==null)){
          const regLo=number(a.min_regular_price);
          const regHi=number(a.max_regular_price)??regLo;
          const bridal=number(a.bridal_price_start);
          const regularMatches=(regLo!==null||regHi!==null)&&
            !((regLo!==null&&max!==null&&regLo>max)||(regHi!==null&&min!==null&&regHi<min));
          const bridalMatches=bridal!==null&&
            !((min!==null&&bridal<min)||(max!==null&&bridal>max));
          if(!regularMatches&&!bridalMatches)return false;
        }
        return true;
      });
      if(sort){
        const direction=sort.value==='desc'?-1:1;
        result.sort((a,b)=>{
          const priceA=number(a.min_regular_price)??number(a.bridal_price_start)??Infinity;
          const priceB=number(b.min_regular_price)??number(b.bridal_price_start)??Infinity;
          return direction*(priceA-priceB);
        });
      }
      // Home shows the first 4 artists, Find artists shows all
      cards.replaceChildren(...(isExplore?result:result.slice(0,4)).map(artistCard));
      if(noResults){noResults.hidden=result.length>0;noResults.textContent=result.length?'':'No artists match your search.';}
    }
    cards.append(el('p','integration-message','Loading artists...'));
    // Get all artists from the backend
    api('/api/artists').then(data=>{all=data.artists;setBudgetBounds();render();}).catch(err=>{cards.replaceChildren(el('p','integration-message',`Could not load artists: ${err.message}`));});
    catInputs.forEach(input=>input.addEventListener('change',render));
    sort?.addEventListener('change',render);
    $('.search-row')?.addEventListener('submit',e=>{e.preventDefault();render();});
    panel?.addEventListener('submit',e=>{e.preventDefault();render();location.hash='artists';});
    const show=panel?.querySelector('.btn-show');show?.addEventListener('click',e=>{e.preventDefault();render();location.hash='artists';});
    panel?.addEventListener('reset',()=>setTimeout(()=>{syncBudget('slider');render();},0));
    minSlider?.addEventListener('input',()=>{syncBudget('minSlider');render();});
    maxSlider?.addEventListener('input',()=>{syncBudget('maxSlider');render();});
    minBox?.addEventListener('change',()=>{syncBudget('min');render();});
    maxBox?.addEventListener('change',()=>{syncBudget('max');render();});
  }
  // ARTIST PROFILE PAGE
  const profile=$('.profile-header-card');
  if(profile){
    const id=new URLSearchParams(location.search).get('id');
    const title=$('.artist-details h1'),subtitle=$('.artist-subtitle'),tags=$('.specialty-tags');
    const avatar=$('.avatar-placeholder'),portfolio=$('.portfolio-grid'),lists=$$('.info-card .pricing-list');
    const whatsapp=$('.btn-whatsapp'),social=$('.btn-social');
    const reviewButtons=$$('#openReviewBtn, #openReviewBtnSecondary');
    const ratingText=$('#ratingText');
    const emptyState=$('#emptyState');
    const reviewPromptText=$('#reviewPromptText');
    const reviewsList=$('#reviewsList');
    const addMoreWrapper=$('#addMoreWrapper');
    const modal=$('#reviewModal');
    const closeModalBtn=$('#closeModalBtn');
    const reviewForm=$('#reviewForm');
    const starButtons=$$('#starRatingContainer .star-btn');
    const ratingError=$('#ratingError');
    const reviewerNameInput=$('#reviewerName');
    const reviewerCommentInput=$('#reviewerComment');
    let selectedRating=0;

    // Highlights the selected stars in the review popup
    function setStars(val){
      selectedRating=val;
      if(ratingError)ratingError.style.display='none';
      starButtons.forEach(btn=>{
        const active=Number(btn.dataset.value)<=val;
        btn.classList.toggle('active',active);
        const poly=btn.querySelector('polygon');
        if(poly){
          poly.setAttribute('fill',active?'currentColor':'none');
        }
      });
    }

    starButtons.forEach(btn=>{
      btn.addEventListener('click',()=>setStars(Number(btn.dataset.value)));
    });

    // Open review popup (redirects to login if not signed in)
    function openModal(){
      if(!currentUser?.user_id){
        alert('Please sign in first to write a review.');
        location.href='login.html';
        return;
      }
      if(reviewerNameInput){
        reviewerNameInput.value=currentUser.full_name||'';
        reviewerNameInput.readOnly=true;
      }
      if(reviewerCommentInput)reviewerCommentInput.value='';
      if(ratingError)ratingError.style.display='none';
      setStars(0);
      if(modal)modal.style.display='flex';
    }

    function closeModal(){
      if(modal)modal.style.display='none';
    }

    closeModalBtn?.addEventListener('click',closeModal);
    modal?.addEventListener('click',e=>{if(e.target===modal)closeModal();});

    // Load reviews and average rating from the backend
    async function loadReviews(artistId){
      try{
        const data=await api(`/api/artists/${encodeURIComponent(artistId)}/reviews`);
        if(ratingText){
          ratingText.textContent=data.count
            ? `${data.averageRating} / 5 (${data.count} ${data.count===1?'review':'reviews'})`
            : 'No reviews yet';
        }
        if(reviewsList&&emptyState&&addMoreWrapper){
          if(data.reviews?.length){
            emptyState.style.display='none';
            reviewsList.style.display='';
            addMoreWrapper.style.display='';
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

              if (r.comment) {
                item.append(el('p', 'review-comment', r.comment));
              }
              return item;
            }));
          }else{
            reviewsList.style.display='none';
            addMoreWrapper.style.display='none';
            emptyState.style.display='';
          }
        }
      }catch{}
    }

    // Send a new review to the backend
    reviewForm?.addEventListener('submit',async e=>{
      e.preventDefault();
      if(!currentUser?.user_id)return openModal();
      if(!selectedRating){
        if(ratingError)ratingError.style.display='block';
        else alert('Please select a star rating.');
        return;
      }
      try{
        await api(`/api/artists/${encodeURIComponent(id)}/reviews`,{
          method:'POST',
          headers:{'Content-Type':'application/json'},
          body:JSON.stringify({
            user_id:currentUser.user_id,
            rating:selectedRating,
            comment:reviewerCommentInput?.value.trim()||'',
          }),
        });
        closeModal();
        await loadReviews(id);
      }catch(err){
        alert(err.message);
      }
    });

    if(reviewPromptText){
      reviewPromptText.textContent=currentUser?.user_id
        ? 'Share your experience with this artist.'
        : 'Sign in to share your experience with this artist.';
    }

    // Write a Review buttons
    reviewButtons.forEach(btn=>{
      btn.style.display='';
      btn.disabled=false;
      btn.title=currentUser?.user_id?'Write a review':'Sign in to review';
      btn.addEventListener('click',openModal);
    });

    $('#statusBadge').textContent='Artist profile';
    if(tags)tags.replaceChildren();
    if(portfolio)portfolio.replaceChildren();
    if(lists[0])lists[0].replaceChildren();if(lists[1])lists[1].replaceChildren();
    if(whatsapp)whatsapp.hidden=true;if(social)social.hidden=true;
    if(!id||!/^\d+$/.test(id)){title.textContent='Choose an artist from Find Artists';return;}
    loadReviews(id);
    function row(label,value){const r=el('div','pricing-row');r.append(el('span','',label),el('span','',value));return r;}
    // Get the artist details and fill the page
    api(`/api/artists/${encodeURIComponent(id)}`).then(({artist:a})=>{
      title.textContent=a.full_name;document.title=`${a.full_name} - Smart Beauty`;
      subtitle.textContent=categoryLabel[a.service_category]||'Beauty Artist';
      if(tags){
        const serviceTags=String(a.service_tags||a.serviceTags||'')
          .split(',')
          .map(t=>t.trim())
          .filter(Boolean);
        for(const tag of serviceTags)tags.append(el('span','tag-pill',tag));
      }
      if(a.images?.length){
        const avatarImage=a.images.find(i=>Number(i.is_profile_avatar)===1)||a.images[0];
        if(avatarImage?.image_url_full){const img=el('img');img.src=avatarImage.image_url_full;img.alt=a.full_name;avatar.replaceChildren(img);}
        // Portfolio images (makeup and hair mixed)
        const rawPortfolio=a.images.filter(item=>item!==avatarImage&&Number(item.is_profile_avatar)!==1);
        const makeup=rawPortfolio.filter(i=>(i.image_url||i.image_url_full||'').toLowerCase().includes('/makeup/'));
        const hair=rawPortfolio.filter(i=>(i.image_url||i.image_url_full||'').toLowerCase().includes('/hair/'));
        const rest=rawPortfolio.filter(i=>!makeup.includes(i)&&!hair.includes(i));
        const portfolioItems=[];
        const max=Math.max(makeup.length,hair.length);
        for(let i=0;i<max;i++){
          if(makeup[i])portfolioItems.push(makeup[i]);
          if(hair[i])portfolioItems.push(hair[i]);
        }
        portfolioItems.push(...rest);
        for(const item of portfolioItems){if(!item.image_url_full)continue;const slot=el('div','portfolio-slot');const img=el('img');img.src=item.image_url_full;img.alt=`${a.full_name} portfolio`;img.loading='lazy';slot.append(img);portfolio.append(slot);}
      }
      const minRegular=number(a.min_regular_price);
      const maxRegular=number(a.max_regular_price);
      // Prices section
      if(minRegular!==null&&maxRegular!==null){
        lists[0].append(row('Regular occasions',`${money(minRegular)} – ${money(maxRegular)}`));
      }else if(minRegular!==null){
        lists[0].append(row('Regular occasions',`From ${money(minRegular)}`));
      }else if(maxRegular!==null){
        lists[0].append(row('Regular occasions',`Up to ${money(maxRegular)}`));
      }
      if(number(a.bridal_price_start)!==null)lists[0].append(row('Bridal package',`From ${money(a.bridal_price_start)}`));
      // Locations section
      if(!a.locations?.length){
        lists[1].append(row('Locations','Not listed'));
      }else{
        const grouped=new Map();
        const salonName=String(a.salon_name||'').trim();
        for(const loc of a.locations){
          const typeLabel=locationLabel[loc.location_type]||loc.location_type;
          let areaText=`${areaLabel[loc.area_code]||loc.area_code} Jeddah`;
          if(loc.location_type==='salon'&&salonName){
            areaText=`${salonName} (${areaText})`;
          }
          if(!grouped.has(typeLabel))grouped.set(typeLabel,[]);
          if(!grouped.get(typeLabel).includes(areaText))grouped.get(typeLabel).push(areaText);
        }
        for(const [typeLabel,areas] of grouped){
          lists[1].append(row(typeLabel,areas.join('، ')));
        }
      }
      // WhatsApp link from the phone number
      // Use only valid international phone digits; never guess a missing number.
      let phone=String(a.whatsapp_number||'').replace(/[^\d]/g,'');
      if(phone.startsWith('00'))phone=phone.slice(2);
      if(/^05\d{8}$/.test(phone))phone='966'+phone.slice(1);
      else if(/^5\d{8}$/.test(phone))phone='966'+phone;
      if(/^\d{10,15}$/.test(phone)){whatsapp.href=`https://wa.me/${phone}`;whatsapp.hidden=false;}
      try{const u=new URL(a.portfolio_url);if(['https:','http:'].includes(u.protocol)){social.href=u.href;social.target='_blank';social.rel='noopener noreferrer';social.hidden=false;}}catch{}
    }).catch(err=>{title.textContent=`Unable to load artist: ${err.message}`;});
  }
  // LOGIN + SIGN UP: show/hide password
  const password=$('#password'),toggle=$('#toggle-password'),eye=$('#eye-icon');
  if(password&&toggle&&eye){const initial=eye.innerHTML;const visible='<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>';toggle.addEventListener('click',()=>{const show=password.type==='password';password.type=show?'text':'password';eye.innerHTML=show?visible:initial;toggle.setAttribute('aria-label',show?'Hide password':'Show password');});}
  // Submit login or sign up form, save user, go to Home
  for(const selector of ['#signin-form','#signup-form']){
    const form=$(selector);
    form?.addEventListener('submit',async e=>{
      e.preventDefault();
      const isSignup=form.id==='signup-form';
      const body=Object.fromEntries(new FormData(form));
      try{
        const data=await api(isSignup?'/api/auth/register':'/api/auth/login',{
          method:'POST',
          headers:{'Content-Type':'application/json'},
          body:JSON.stringify(body),
        });
        localStorage.setItem('smart_beauty_user',JSON.stringify(data.user));
        location.href='home.html';
      }catch(err){
        alert(err.message);
      }
    });
  }
});