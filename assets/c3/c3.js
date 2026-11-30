/* Edlow International — Concept C3 behaviour. Each block only runs if its element is on the page. */
(()=>{
const $=(s,r=document)=>r.querySelector(s), $$=(s,r=document)=>[...r.querySelectorAll(s)];
const reduce=matchMedia('(prefers-reduced-motion: reduce)').matches;
const fine=matchMedia('(hover:hover) and (pointer:fine)').matches;

/* Header: solid once scrolled; steps aside while reading down, returns on the way up */
const top=$('#top');
let lastY=scrollY;
const onScroll=()=>{
  if(!top)return;const y=scrollY;
  top.classList.toggle('scrolled',y>30);
  if(!top.classList.contains('open')&&!top.contains(document.activeElement)){
    if(y>520&&y>lastY+6)top.classList.add('hide');else if(y<lastY-6||y<520)top.classList.remove('hide');
  }
  lastY=y;
};
addEventListener('scroll',onScroll,{passive:true});onScroll();
top&&top.addEventListener('focusin',()=>top.classList.remove('hide'));

/* Menu: the logo's three arrows open a full-screen menu */
const drop=$('#drop'),openers=$$('[data-menu]');
if(drop&&openers.length){
  let last=null,closeT=0;
  const wide=matchMedia('(min-width:901px)');
  const items=$$('.mi',drop),home=items.find(li=>li.classList.contains('cur'))||items[0];
  const activate=li=>items.forEach(x=>x.classList.toggle('on',x===li));
  const set=open=>{
    top.classList.remove('hide');
    top.classList.toggle('open',open);drop.classList.toggle('on',open);
    document.documentElement.classList.toggle('menu-open',open);
    drop.setAttribute('aria-hidden',!open);
    openers.forEach(b=>{b.setAttribute('aria-expanded',open);b.setAttribute('aria-label',open?'Close menu':'Menu');const l=b.querySelector('.cue');if(l)l.textContent=open?'Close':'Menu'});
    document.documentElement.style.overflow=open?'hidden':'';
    clearTimeout(closeT);
    if(open){top.classList.remove('closing');activate(home);last=document.activeElement;setTimeout(()=>{const f=$('.ml',drop);f&&f.focus({preventScroll:true})},420)}
    else{top.classList.add('closing');closeT=setTimeout(()=>top.classList.remove('closing'),900);if(last)last.focus({preventScroll:true})}
  };
  openers.forEach(b=>b.addEventListener('click',()=>set(!top.classList.contains('open'))));
  items.forEach(li=>{
    li.addEventListener('pointerenter',e=>{if(wide.matches&&e.pointerType!=='touch')activate(li)});
    li.addEventListener('focusin',()=>{if(wide.matches)activate(li)});
    const t=$('.tog',li);
    t&&t.addEventListener('click',()=>{const on=!li.classList.contains('exp');li.classList.toggle('exp',on);t.setAttribute('aria-expanded',on)});
  });
  $$('a',drop).forEach(a=>a.addEventListener('click',()=>{if(a.pathname===location.pathname)set(false)}));
  addEventListener('keydown',e=>{if(e.key==='Escape'&&top.classList.contains('open'))set(false)});
  /* Keep keyboard focus inside the open menu */
  document.addEventListener('focusin',e=>{if(top.classList.contains('open')&&!drop.contains(e.target)&&!top.contains(e.target)){const f=$('.ml',drop);f&&f.focus()}});
  /* A one-time nudge of the arrows, so visitors see the logo is the menu */
  if(!reduce&&!sessionStorage.getItem('edlow-hint')){setTimeout(()=>{top.classList.add('hint');sessionStorage.setItem('edlow-hint','1');setTimeout(()=>top.classList.remove('hint'),1600)},1600)}
}

/* Local time in Washington, D.C. */
const clocks=$$('[data-clock] time');
if(clocks.length){
  const fmt=new Intl.DateTimeFormat('en-US',{timeZone:'America/New_York',hour:'numeric',minute:'2-digit',timeZoneName:'short'});
  const tick=()=>{const t=fmt.format(new Date());clocks.forEach(c=>c.textContent=t)};tick();setInterval(tick,20000);
}

/* On this page: highlight the section being read */
const route=$('.route');
if(route){
  const links=$$('a',route),map=new Map(links.map(a=>[a.getAttribute('href').slice(1),a]));
  const ro=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting){links.forEach(a=>a.classList.remove('on'));const a=map.get(e.target.id);a&&a.classList.add('on')}}),{rootMargin:'-45% 0px -50% 0px'});
  map.forEach((a,id)=>{const t=document.getElementById(id);t&&ro.observe(t)});
  const foot=$('.foot');
  foot&&new IntersectionObserver(([e])=>route.classList.toggle('away',e.isIntersecting),{rootMargin:'0px 0px -30% 0px'}).observe(foot);
}

/* Reveal on scroll */
const io=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting){e.target.classList.add('in');io.unobserve(e.target)}}),{threshold:.05,rootMargin:'0px 0px -4% 0px'});
$$('.rv,.rv-line').forEach(el=>io.observe(el));

/* Jack's film: silent loop of him speaking, full film with sound in the viewer */
$$('video[data-loop]').forEach(v=>{
  const [a,b]=v.dataset.loop.split(',').map(Number);
  v.muted=true;v.playsInline=true;
  const start=()=>{if(v.currentTime<a||v.currentTime>b)v.currentTime=a;if(!reduce)v.play().catch(()=>{})};
  v.addEventListener('loadedmetadata',start);if(v.readyState>=1)start();
  v.addEventListener('timeupdate',()=>{if(v.currentTime>=b)v.currentTime=a});
  new IntersectionObserver(([e])=>{if(reduce)return;e.isIntersecting?v.play().catch(()=>{}):v.pause()}).observe(v);
});
const film=$('#film');
if(film){
  const fv=$('video',film);
  $$('[data-film]').forEach(t=>t.addEventListener('click',()=>{film.showModal();fv.currentTime=0;fv.play().catch(()=>{})}));
  const close=()=>{fv.pause();film.close()};
  $('.film-close',film).addEventListener('click',close);
  film.addEventListener('click',e=>{if(e.target===film)close()});
  film.addEventListener('close',()=>fv.pause());
}

/* Photo preview that follows the pointer over index lists */
const peek=$('#peek');
if(peek&&fine){
  let x=0,y=0,px=0,py=0,on=false,raf=0;
  const loop=()=>{px+=(x-px)*.18;py+=(y-py)*.18;peek.style.left=px+'px';peek.style.top=py+'px';if(on||Math.abs(x-px)>.5)raf=requestAnimationFrame(loop);else raf=0};
  $$('[data-peek]').forEach(a=>{
    a.addEventListener('pointerenter',e=>{
      const d=a.dataset;peek.innerHTML=d.nw?`<div class="crop" style="--nw:${d.nw};--x:${d.x};--y:${d.y};--w:${d.w};--h:${d.h}"><img src="${d.peek}" alt=""></div>`:`<img src="${d.peek}" alt="">`;
      x=px=e.clientX+180;y=py=e.clientY;on=true;peek.classList.add('on');if(!raf)raf=requestAnimationFrame(loop)});
    a.addEventListener('pointermove',e=>{x=e.clientX+180;y=e.clientY});
    a.addEventListener('pointerleave',()=>{on=false;peek.classList.remove('on')});
  });
}

/* Footprint globe: places from Edlow's own history */
const cv=$('#globe');
if(cv){
  const N=JSON.parse(cv.dataset.nodes);
  const ul=$('#nodes'),cap=$('#gname');
  N.forEach((n,i)=>{const li=document.createElement('li');li.className='node';li.innerHTML=`<button type="button" aria-pressed="${i===0}"><span class="dot"></span><span><b>${n[0]}</b><span>${n[1]}</span></span></button>`;li.firstChild.onclick=()=>focusNode(i,true);ul.appendChild(li)});
  const ctx=cv.getContext('2d');let W,R,dpr;
  const size=()=>{dpr=Math.min(devicePixelRatio||1,2);const r=cv.getBoundingClientRect();W=r.width;cv.width=W*dpr;cv.height=W*dpr;R=W*.44};size();addEventListener('resize',size);
  const rad=Math.PI/180,ll=(la,lo)=>[Math.cos(la*rad)*Math.sin(lo*rad),Math.sin(la*rad),Math.cos(la*rad)*Math.cos(lo*rad)];
  const pts=[];for(let i=0;i<2200;i++){const y=1-2*(i+.5)/2200,r=Math.sqrt(1-y*y),t=i*2.39996;pts.push([r*Math.sin(t),y,r*Math.cos(t)])}
  const arcs=N.slice(1).map((n,k)=>{const A=ll(N[0][2],N[0][3]),B=ll(n[2],n[3]);const d=Math.acos(Math.max(-1,Math.min(1,A[0]*B[0]+A[1]*B[1]+A[2]*B[2])));const a=[];for(let s=0;s<=64;s++){const t=s/64,sa=Math.sin((1-t)*d)/Math.sin(d),sb=Math.sin(t*d)/Math.sin(d),h=1+.2*d/Math.PI*2*Math.sin(Math.PI*t);a.push([(sa*A[0]+sb*B[0])*h,(sa*A[1]+sb*B[1])*h,(sa*A[2]+sb*B[2])*h])}return{a,i:k+1,off:k*.29%1}});
  let rot=77*rad,tilt=.5,tRot=rot,tTilt=tilt,active=0,auto=true,vis=true,lastAuto=performance.now();
  const P=([x,y,z])=>{const ca=Math.cos(rot),sa=Math.sin(rot);let X=x*ca+z*sa,Z=-x*sa+z*ca;const ct=Math.cos(tilt),st=Math.sin(tilt);const Y=y*ct-Z*st;Z=y*st+Z*ct;return[W/2+X*R,W/2-Y*R,Z]};
  function focusNode(i,user){active=i;if(user)auto=false;const n=N[i];tRot=-n[3]*rad;tTilt=Math.max(-1.1,Math.min(1.1,n[2]*rad*.85));$$('.node button',ul).forEach((b,j)=>b.setAttribute('aria-pressed',j===i));cap.textContent=n[0]}
  focusNode(0);
  new IntersectionObserver(([e])=>vis=e.isIntersecting).observe(cv);
  const draw=t=>{requestAnimationFrame(draw);if(!vis)return;
    if(auto&&!reduce&&t-lastAuto>4200){lastAuto=t;focusNode((active+1)%N.length)}
    const dr=((tRot-rot+Math.PI)%(2*Math.PI)+2*Math.PI)%(2*Math.PI)-Math.PI;rot+=dr*.05;tilt+=(tTilt-tilt)*.05;
    ctx.setTransform(dpr,0,0,dpr,0,0);ctx.clearRect(0,0,W,W);
    ctx.strokeStyle='rgba(255,255,255,.16)';ctx.lineWidth=1;ctx.beginPath();ctx.arc(W/2,W/2,R,0,7);ctx.stroke();
    for(const p of pts){const[x,y,z]=P(p);if(z<0)continue;ctx.fillStyle=`rgba(255,255,255,${.07+.5*z*z})`;const s=.8+z*1.1;ctx.fillRect(x-s/2,y-s/2,s,s)}
    for(const r of arcs){const pr=r.a.map(P),on=r.i===active;ctx.lineWidth=on?1.6:1;ctx.strokeStyle=on?'rgba(142,201,244,.95)':'rgba(255,255,255,.14)';ctx.beginPath();let pen=false;for(const q of pr){if(q[2]>-.02){pen?ctx.lineTo(q[0],q[1]):ctx.moveTo(q[0],q[1]);pen=true}else pen=false}ctx.stroke();
      if(!reduce){const q=pr[Math.floor((((t*.00012)+r.off)%1)*64)];if(q&&q[2]>0){ctx.fillStyle=on?'#8ec9f4':'rgba(255,255,255,.7)';ctx.fillRect(q[0]-1.2,q[1]-1.2,2.4,2.4)}}}
    N.forEach((n,i)=>{const[x,y,z]=P(ll(n[2],n[3]));if(z<0)return;const on=i===active;ctx.fillStyle=on?'#8ec9f4':'#fff';const s=on?6:4;ctx.fillRect(x-s/2,y-s/2,s,s);
      if(on){const k=14+5*Math.sin(t/320);ctx.strokeStyle='rgba(142,201,244,.85)';ctx.lineWidth=1;ctx.beginPath();
        [[-1,-1],[1,-1],[1,1],[-1,1]].forEach(([sx,sy])=>{ctx.moveTo(x+sx*k,y+sy*k-sy*5);ctx.lineTo(x+sx*k,y+sy*k);ctx.lineTo(x+sx*k-sx*5,y+sy*k)});ctx.stroke()}});
  };
  requestAnimationFrame(draw);
}

/* Contact form: ?service=key preselects a service; checks required fields (no sending service connected yet) */
const form=$('#form');
if(form){
  const sel=$('#sv'),want=new URLSearchParams(location.search).get('service');
  if(sel&&want){const o=[...sel.options].find(o=>o.dataset.k===want);if(o)sel.value=o.value}
  form.addEventListener('submit',e=>{e.preventDefault();const bad=$$('[required]',form).find(f=>!f.checkValidity());
    if(bad){bad.focus();bad.setAttribute('aria-invalid','true');setTimeout(()=>bad.removeAttribute('aria-invalid'),1800);return}
    form.classList.add('done');form.scrollIntoView({behavior:reduce?'auto':'smooth',block:'center'})});
}

/* YouTube: the player loads only when someone presses play */
$$('[data-yt]').forEach(el=>{el.setAttribute('role','button');el.tabIndex=0;el.setAttribute('aria-label','Play the interview');
  const go=()=>{if($('iframe',el))return;const f=document.createElement('iframe');f.src='https://www.youtube-nocookie.com/embed/'+el.dataset.yt+'?autoplay=1&rel=0';f.title='Jack Edlow on the Nuclear Cast';f.allow='autoplay; encrypted-media; picture-in-picture; fullscreen';f.allowFullscreen=true;el.append(f);el.classList.add('playing')};
  el.addEventListener('click',go);el.addEventListener('keydown',e=>{if(e.key==='Enter'||e.key===' '){e.preventDefault();go()}})});

/* On-this-page highlighting and reading progress */
const toc=$$('.toc a');
if(toc.length){const to=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting)toc.forEach(a=>a.classList.toggle('on',a.getAttribute('href')==='#'+e.target.id))}),{rootMargin:'-35% 0px -60% 0px'});toc.forEach(a=>{const t=$(a.getAttribute('href'));t&&to.observe(t)})}
const prog=$('.progress i');
if(prog){const upd=()=>{const h=document.documentElement.scrollHeight-innerHeight;prog.style.transform='scaleX('+(h>0?Math.min(1,scrollY/h):0)+')'};addEventListener('scroll',upd,{passive:true});upd()}
/* Section bar: keep the current page in view on narrow screens; highlight the part being read */
const sb=$('.sb-links');
if(sb){
  const centre=a=>{sb.scrollLeft=Math.max(0,a.offsetLeft-sb.clientWidth/2+a.offsetWidth/2)};
  const cur=$('a[aria-current]',sb);if(cur)centre(cur);
  const hl=$$('a[href^="#"]',sb);
  if(hl.length){
    const so=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting){hl.forEach(a=>a.classList.toggle('on',a.getAttribute('href')==='#'+e.target.id));const a=hl.find(a=>a.classList.contains('on'));a&&centre(a)}}),{rootMargin:'-40% 0px -55% 0px'});
    hl.forEach(a=>{const t=document.getElementById(a.getAttribute('href').slice(1));t&&so.observe(t)});
  }
}
})();
