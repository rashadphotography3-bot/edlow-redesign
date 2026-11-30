(()=>{
const reduce=matchMedia('(prefers-reduced-motion: reduce)').matches;

/* Header */
const hdr=document.getElementById('hdr');
const onScroll=()=>hdr.classList.toggle('solid',scrollY>40);addEventListener('scroll',onScroll,{passive:true});onScroll();

/* Phone menu */
const mb=document.getElementById('menuBtn'),sh=document.getElementById('sheet');
const setM=o=>{sh.hidden=!o;mb.setAttribute('aria-expanded',o);mb.textContent=o?'Close':'Menu';document.body.style.overflow=o?'hidden':'';if(o)hdr.classList.add('solid');else onScroll()};
mb.onclick=()=>setM(sh.hidden);sh.querySelectorAll('a').forEach(a=>a.onclick=()=>setM(false));addEventListener('keydown',e=>{if(e.key==='Escape')setM(false)});

/* Washington, D.C. time */
const clock=document.getElementById('clock');
const fmt=new Intl.DateTimeFormat('en-US',{timeZone:'America/New_York',hour:'2-digit',minute:'2-digit',second:'2-digit',hour12:false});
const tick=()=>{clock.textContent='DC '+fmt.format(new Date())};tick();setInterval(tick,1000);

/* Active nav */
const navLinks=[...document.querySelectorAll('.links a')];
const so=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting)navLinks.forEach(a=>a.classList.toggle('on',a.getAttribute('href')==='#'+e.target.id))}),{rootMargin:'-45% 0px -50% 0px'});
navLinks.forEach(a=>{const h=a.getAttribute('href');if(!h.startsWith('#'))return;const s=document.querySelector(h);s&&so.observe(s)});

/* Text decode on labels */
const glyphs='ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789/·';
const decode=el=>{const final=el.dataset.final||(el.dataset.final=el.textContent);if(reduce)return;const t0=performance.now(),dur=650;clearTimeout(el._t);el._t=setTimeout(()=>{el.textContent=final},dur+120);const step=now=>{const p=Math.min(1,(now-t0)/dur);el.textContent=[...final].map((c,i)=>c===' '||i<final.length*p?c:glyphs[Math.random()*glyphs.length|0]).join('');if(p<1)requestAnimationFrame(step);else el.textContent=final};requestAnimationFrame(step)};

/* Reveal */
const io=new IntersectionObserver(es=>es.forEach(e=>{if(!e.isIntersecting)return;e.target.classList.add('in');if(e.target.hasAttribute('data-scramble'))decode(e.target);io.unobserve(e.target)}),{threshold:.15,rootMargin:'0px 0px -6% 0px'});
document.querySelectorAll('.rv,[data-scramble],#strip').forEach(el=>io.observe(el));

/* Video */
const mon=document.getElementById('monitor'),vid=document.getElementById('vid');
if(mon&&vid){
document.getElementById('play').onclick=()=>{mon.classList.add('playing');vid.controls=true;vid.currentTime=0;vid.play().catch(()=>{})};
vid.addEventListener('ended',()=>{mon.classList.remove('playing');vid.controls=false;vid.currentTime=12});
}

/* Footprint: places from Edlow's own history and services (homepage only) */
if(document.getElementById('globe')){
const N=[
 ['Washington, D.C.','Headquarters, 1828 L Street NW. Edlow International was founded here in 1969.',38.90,-77.04],
 ['Sweden','The first spent-fuel cask built by private industry, for AB Atomenergi. The 2025 NEA keynote, Stockholm.',59.33,18.07],
 ['Geneva','The 1958 Atoms for Peace conference, where the first spent-fuel cask order took shape.',46.20,6.14],
 ['France','The first export of U.S. natural uranium to France for enrichment.',48.86,2.35],
 ['Russia','The first export of U.S. natural uranium to Russia for enrichment, and transport services from Russia.',59.94,30.31],
 ['Europe','Director of European Activities.',48.21,16.37],
 ['Tarapur, India','The first nuclear sale and shipment that required a U.S. presidential executive order.',19.83,72.68],
 ['China','The first U.S. sale and export of nuclear transport packages to the People’s Republic of China.',39.90,116.40],
 ['Greece','Critical return of U.S.-origin research reactor fuel.',37.98,23.73],
 ['Colombia','Critical return of U.S.-origin research reactor fuel.',4.71,-74.07],
 ['Chile','Critical return of U.S.-origin research reactor fuel.',-33.45,-70.67],
 ['South America','Representative for South American activities, Buenos Aires.',-34.60,-58.38],
 ['South Africa','Spent-fuel casks designed, built and delivered.',-26.20,28.05],
 ['Antarctica','Spent-fuel casks delivered, even to Antarctica.',-77.85,166.67]
];
const fmtC=(la,lo)=>`${Math.abs(la).toFixed(2)}° ${la>=0?'N':'S'} · ${Math.abs(lo).toFixed(2)}° ${lo>=0?'E':'W'}`;
const ul=document.getElementById('nodes');
N.forEach((n,i)=>{const li=document.createElement('li');li.className='node';li.innerHTML=`<button type="button" aria-pressed="${i===0}"><span class="dot"></span><span><b>${n[0]}</b><span>${n[1]}</span></span><em>${fmtC(n[2],n[3])}</em></button>`;li.firstChild.onclick=()=>focusNode(i,true);ul.appendChild(li)});
let active=0,auto=true;

const cv=document.getElementById('globe'),ctx=cv.getContext('2d');
let W,R,dpr;const size=()=>{dpr=Math.min(devicePixelRatio||1,2);const r=cv.getBoundingClientRect();W=r.width;cv.width=W*dpr;cv.height=W*dpr;R=W*.44};size();addEventListener('resize',size);
const rad=Math.PI/180,ll=(la,lo)=>[Math.cos(la*rad)*Math.sin(lo*rad),Math.sin(la*rad),Math.cos(la*rad)*Math.cos(lo*rad)];
const pts=[];for(let i=0;i<2200;i++){const y=1-2*(i+.5)/2200,r=Math.sqrt(1-y*y),t=i*2.39996;pts.push([r*Math.sin(t),y,r*Math.cos(t)])}
const arcs=N.slice(1).map((n,k)=>{const A=ll(N[0][2],N[0][3]),B=ll(n[2],n[3]);const d=Math.acos(Math.max(-1,Math.min(1,A[0]*B[0]+A[1]*B[1]+A[2]*B[2])));const a=[];for(let s=0;s<=64;s++){const t=s/64,sa=Math.sin((1-t)*d)/Math.sin(d),sb=Math.sin(t*d)/Math.sin(d),h=1+.2*d/Math.PI*2*Math.sin(Math.PI*t);a.push([(sa*A[0]+sb*B[0])*h,(sa*A[1]+sb*B[1])*h,(sa*A[2]+sb*B[2])*h])}return{a,i:k+1,off:k*.29%1}});
let rot=77*rad,tilt=.5,tRot=rot,tTilt=tilt;
const P=([x,y,z])=>{const ca=Math.cos(rot),sa=Math.sin(rot);let X=x*ca+z*sa,Z=-x*sa+z*ca;const ct=Math.cos(tilt),st=Math.sin(tilt);const Y=y*ct-Z*st;Z=y*st+Z*ct;return[W/2+X*R,W/2-Y*R,Z]};
function focusNode(i,user){active=i;if(user)auto=false;const n=N[i];tRot=-n[3]*rad;tTilt=Math.max(-1.1,Math.min(1.1,n[2]*rad*.85));
 [...ul.children].forEach((li,j)=>li.firstChild.setAttribute('aria-pressed',j===i));document.getElementById('gname').textContent=n[0];document.getElementById('gcoord').textContent=fmtC(n[2],n[3])}
focusNode(0);
let vis=true;new IntersectionObserver(([e])=>vis=e.isIntersecting).observe(cv);
let lastAuto=performance.now();
function draw(t){requestAnimationFrame(draw);if(!vis)return;
 if(auto&&!reduce&&t-lastAuto>3800){lastAuto=t;focusNode((active+1)%N.length)}
 let dr=((tRot-rot+Math.PI)%(2*Math.PI)+2*Math.PI)%(2*Math.PI)-Math.PI;rot+=dr*.05;tilt+=(tTilt-tilt)*.05;
 ctx.setTransform(dpr,0,0,dpr,0,0);ctx.clearRect(0,0,W,W);
 ctx.strokeStyle='rgba(255,255,255,.14)';ctx.lineWidth=1;ctx.beginPath();ctx.arc(W/2,W/2,R,0,7);ctx.stroke();
 ctx.strokeStyle='rgba(255,255,255,.05)';for(const k of [.55,.8]){ctx.beginPath();ctx.arc(W/2,W/2,R*k,0,7);ctx.stroke()}
 for(const p of pts){const[x,y,z]=P(p);if(z<0)continue;ctx.fillStyle=`rgba(255,255,255,${.06+.5*z*z})`;const s=.8+z*1.1;ctx.fillRect(x-s/2,y-s/2,s,s)}
 for(const r of arcs){const pr=r.a.map(P),on=r.i===active;ctx.lineWidth=on?1.6:1;ctx.strokeStyle=on?'rgba(98,180,238,.95)':'rgba(255,255,255,.13)';ctx.beginPath();let pen=false;for(const q of pr){if(q[2]>-.02){pen?ctx.lineTo(q[0],q[1]):ctx.moveTo(q[0],q[1]);pen=true}else pen=false}ctx.stroke();
  if(!reduce){const head=((t*.00012)+r.off)%1,q=pr[Math.floor(head*64)];if(q&&q[2]>0){ctx.fillStyle=on?'#62b4ee':'rgba(255,255,255,.75)';ctx.fillRect(q[0]-1.2,q[1]-1.2,2.4,2.4)}}}
 N.forEach((n,i)=>{const[x,y,z]=P(ll(n[2],n[3]));if(z<0)return;const on=i===active;
  ctx.fillStyle=on?'#62b4ee':'#ffffff';ctx.fillRect(x-(on?3:2),y-(on?3:2),on?6:4,on?6:4);
  if(on){const s=14+6*Math.sin(t/300);ctx.strokeStyle='rgba(98,180,238,.85)';ctx.lineWidth=1;ctx.beginPath();
   ctx.moveTo(x-s,y-s+5);ctx.lineTo(x-s,y-s);ctx.lineTo(x-s+5,y-s);ctx.moveTo(x+s-5,y-s);ctx.lineTo(x+s,y-s);ctx.lineTo(x+s,y-s+5);
   ctx.moveTo(x+s,y+s-5);ctx.lineTo(x+s,y+s);ctx.lineTo(x+s-5,y+s);ctx.moveTo(x-s+5,y+s);ctx.lineTo(x-s,y+s);ctx.lineTo(x-s,y+s-5);ctx.stroke();
   ctx.font='500 11px "Geist Mono",monospace';ctx.fillStyle='#62b4ee';ctx.fillText(n[0].toUpperCase(),x+s+8,y+4)}})
}
requestAnimationFrame(draw);
}

/* Contact form: ?service=key preselects; validation only until a form service is connected */
const form=document.getElementById('form');
if(form){
  const sel=document.getElementById('sv'),want=new URLSearchParams(location.search).get('service');
  if(want){const o=[...sel.options].find(o=>o.dataset.k===want);if(o)sel.value=o.value}
  form.addEventListener('submit',e=>{e.preventDefault();const bad=[...form.querySelectorAll('[required]')].find(f=>!f.checkValidity());if(bad){bad.focus();bad.setAttribute('aria-invalid','true');setTimeout(()=>bad.removeAttribute('aria-invalid'),1800);return}form.classList.add('done')});
}

/* YouTube: load the player only when someone presses play */
document.querySelectorAll('[data-yt]').forEach(el=>{el.setAttribute('role','button');el.tabIndex=0;el.setAttribute('aria-label','Play video');const go=()=>{if(el.querySelector('iframe'))return;const f=document.createElement('iframe');f.src='https://www.youtube-nocookie.com/embed/'+el.dataset.yt+'?autoplay=1&rel=0';f.title='Jack Edlow on the Nuclear Cast';f.allow='autoplay; encrypted-media; picture-in-picture; fullscreen';f.allowFullscreen=true;el.append(f);el.classList.add('playing')};el.addEventListener('click',go);el.addEventListener('keydown',e=>{if(e.key==='Enter'||e.key===' '){e.preventDefault();go()}})});

/* On-this-page menu highlighting */
const toc=[...document.querySelectorAll('.toc a')];
if(toc.length){const to=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting)toc.forEach(a=>a.classList.toggle('on',a.getAttribute('href')==='#'+e.target.id))}),{rootMargin:'-35% 0px -60% 0px'});toc.forEach(a=>{const t=document.querySelector(a.getAttribute('href'));t&&to.observe(t)})}

/* Reading progress */
const prog=document.querySelector('.progress i');
if(prog){const upd=()=>{const h=document.documentElement.scrollHeight-innerHeight;prog.style.transform='scaleX('+(h>0?Math.min(1,scrollY/h):0)+')'};addEventListener('scroll',upd,{passive:true});upd()}
})();
