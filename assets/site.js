(()=>{
const reduce=matchMedia('(prefers-reduced-motion: reduce)').matches;
requestAnimationFrame(()=>document.body.classList.add('loaded'));

/* Header + mobile menu */
const hdr=document.getElementById('hdr'),burger=document.getElementById('burger'),sheet=document.getElementById('sheet');
const onScroll=()=>{const s=scrollY>innerHeight*.82;hdr.classList.toggle('solid',s);hdr.classList.toggle('glass',!s&&scrollY>20)};
addEventListener('scroll',onScroll,{passive:true});onScroll();
const setMenu=open=>{document.body.classList.toggle('menu-open',open);burger.setAttribute('aria-expanded',open);burger.setAttribute('aria-label',open?'Close menu':'Open menu');sheet.setAttribute('aria-hidden',!open);document.body.style.overflow=open?'hidden':''};
burger.onclick=()=>setMenu(!document.body.classList.contains('menu-open'));
sheet.querySelectorAll('a').forEach(a=>a.onclick=()=>setMenu(false));
addEventListener('keydown',e=>{if(e.key==='Escape')setMenu(false)});

/* Active nav link */
const navLinks=[...document.querySelectorAll('.links a')];
const secObs=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting)navLinks.forEach(a=>a.classList.toggle('on',a.getAttribute('href')==='#'+e.target.id))}),{rootMargin:'-45% 0px -50% 0px'});
navLinks.forEach(a=>{const h=a.getAttribute('href');if(!h.startsWith('#'))return;const s=document.querySelector(h);s&&secObs.observe(s)});

/* Service pages: highlight the current section in the On this page menu */
const tocLinks=[...document.querySelectorAll(".toc a")];
if(tocLinks.length){const tocObs=new IntersectionObserver(es=>es.forEach(e=>{if(e.isIntersecting)tocLinks.forEach(a=>a.classList.toggle("on",a.getAttribute("href")==="#"+e.target.id))}),{rootMargin:"-40% 0px -55% 0px"});tocLinks.forEach(a=>{const t=document.querySelector(a.getAttribute("href"));t&&tocObs.observe(t)})}

/* YouTube: load the player only when someone presses play (faster, and no YouTube cookies before that) */
document.querySelectorAll("[data-yt]").forEach(el=>{el.setAttribute("role","button");el.tabIndex=0;el.setAttribute("aria-label","Play video");const go=()=>{if(el.querySelector("iframe"))return;const f=document.createElement("iframe");f.src="https://www.youtube-nocookie.com/embed/"+el.dataset.yt+"?autoplay=1&rel=0";f.title="Jack Edlow on the Nuclear Cast";f.allow="autoplay; encrypted-media; picture-in-picture; fullscreen";f.allowFullscreen=true;el.append(f)};el.addEventListener("click",go);el.addEventListener("keydown",e=>{if(e.key==="Enter"||e.key===" "){e.preventDefault();go()}})});

/* Reading progress bar on long pages */
const prog=document.querySelector(".read-progress i");
if(prog){const upd=()=>{const h=document.documentElement.scrollHeight-innerHeight;prog.style.transform="scaleX("+(h>0?Math.min(1,scrollY/h):0)+")"};addEventListener("scroll",upd,{passive:true});upd()}

/* Reveal + counters + timeline */
const count=el=>{const to=+el.dataset.count;if(reduce){el.textContent=to;return}const t0=performance.now(),dur=1600;const step=t=>{const p=Math.min(1,(t-t0)/dur),e=1-Math.pow(1-p,4);el.textContent=Math.round(to*e);if(p<1)requestAnimationFrame(step)};requestAnimationFrame(step)};
const io=new IntersectionObserver(es=>es.forEach(e=>{if(!e.isIntersecting)return;e.target.classList.add('in');e.target.querySelectorAll('[data-count]').forEach(count);io.unobserve(e.target)}),{threshold:.15,rootMargin:'0px 0px -8% 0px'});
document.querySelectorAll('.rv,#tl').forEach(el=>io.observe(el));

/* Style switcher: updates the page, the address bar (so the link can be shared) and the globe */
const styler=document.getElementById('styler'),html=document.documentElement,themeMeta=document.querySelector('meta[name=theme-color]');
const tColor={midnight:'#060d1a',edlow:'#06183a',daylight:'#f4f7fb'};
if(styler){
const markStyle=()=>{styler.querySelectorAll('[data-t]').forEach(b=>b.setAttribute('aria-pressed',b.dataset.t===html.dataset.theme));themeMeta.content=tColor[html.dataset.theme]};
markStyle();
styler.querySelectorAll('[data-t]').forEach(b=>b.onclick=()=>{
  const t=b.dataset.t;if(t===html.dataset.theme)return;
  html.classList.add('theming');html.dataset.theme=t;markStyle();
  try{localStorage.setItem('edlow-style',t)}catch(e){}
  const u=new URL(location.href);u.searchParams.set('style',t);history.replaceState(null,'',u);
  window.edlowRetheme&&window.edlowRetheme();
  setTimeout(()=>html.classList.remove('theming'),700);
});
styler.querySelector('.x').onclick=()=>styler.classList.add('hide');
}

/* Jack Edlow video */
const film=document.getElementById('film'),vid=document.getElementById('jackVideo');
if(film&&vid){
document.getElementById('play').onclick=()=>{film.classList.add('playing');vid.controls=true;vid.currentTime=0;vid.muted=false;vid.play().catch(()=>{})};
vid.addEventListener('ended',()=>{film.classList.remove('playing');vid.controls=false;vid.currentTime=12});
}

/* Contact form: a link like ?service=back-end#contact preselects that service */
const svSel=document.getElementById('sv');
if(svSel){const svMap={'front-end':1,'back-end':2,'licensing':3,'equipment':4,'isotopes':5,'spent-fuel':2,'russia':6};const want=new URLSearchParams(location.search).get('service');if(want in svMap)svSel.selectedIndex=svMap[want]}

/* Card spotlight */
document.querySelectorAll('.card').forEach(c=>c.addEventListener('pointermove',e=>{const r=c.getBoundingClientRect();c.style.setProperty('--mx',e.clientX-r.left+'px');c.style.setProperty('--my',e.clientY-r.top+'px')}));

/* Fuel cycle explorer */
const ic={
 mine:'<path d="M3 20l6-9 4 5 3-4 5 8z"/><circle cx="17" cy="6" r="2"/>',
 conv:'<path d="M9 3v6l-5 9a2 2 0 002 3h12a2 2 0 002-3l-5-9V3"/><path d="M8 3h8M7 15h10"/>',
 enr:'<circle cx="12" cy="12" r="8.5"/><circle cx="12" cy="12" r="4.5"/><circle cx="12" cy="12" r="1"/>',
 fab:'<rect x="5" y="3" width="3" height="18" rx="1.5"/><rect x="10.5" y="3" width="3" height="18" rx="1.5"/><rect x="16" y="3" width="3" height="18" rx="1.5"/>',
 rx:'<path d="M6 21V10a6 6 0 0112 0v11"/><path d="M4 21h16M12 4V2"/><circle cx="12" cy="13" r="2.5"/>',
 spent:'<rect x="6.5" y="2.5" width="11" height="19" rx="3.5"/><path d="M6.5 8h11M6.5 16h11"/>'
};
const stages=[
 {k:'mine',name:'Mining & milling',sub:'Ore concentrate',title:'Uranium ore concentrate, from every producing nation',text:'We transport natural uranium from all of the world\'s producing nations, choosing the most direct, secure and cost-effective modes and carriers for each route.',chips:['Front-end transportation','Carrier selection','Import & export licensing','Insurance'],fact:'Clients on six continents',meta:'Uranium ore concentrate to conversion facilities worldwide'},
 {k:'conv',name:'Conversion',sub:'UF₆',title:'Proper packaging and lower rental costs',text:'Every uranium product needs a specific type of package. We provide and maintain the cylinders, valve protection devices and overpacks, and get packages back quickly so clients pay less in rental.',chips:['Specialized equipment','Packaging compliance','Shipping documentation'],fact:'Cylinders, casks & overpacks',meta:'Owned or sourced for virtually any nuclear material'},
 {k:'enr',name:'Enrichment',sub:'LEU & HEU',title:'Shipments that opened new enrichment routes',text:'We arrange import and export licenses and transit approvals, and oversee each shipment from start to finish so it meets critical deadlines.',chips:['Front-end transportation','Transit approvals','Emergency response planning'],fact:'A first, twice',meta:'First export of U.S. natural uranium to Russia, and to France, for enrichment'},
 {k:'fab',name:'Fuel fabrication',sub:'Fuel assemblies',title:'Moving fuel safely to the reactor',text:'We transport all forms of uranium, from concentrate to highly enriched material, and manage the documentation, tracing and logistics along the way.',chips:['Front-end transportation','Tracing & logistics','Nuclear liability insurance'],fact:'Since 1957',meta:'Transport management for buyers and suppliers of uranium products'},
 {k:'rx',name:'Reactors & research',sub:'Power & isotopes',title:'Licensing, compliance and isotope supply',text:'We procure licenses worldwide and keep shipments compliant with U.S. and international regulators. For research and industry, we source time-critical isotopes and deliver them door to door.',chips:['Licensing & regulatory','Research isotopes','Regulatory monitoring'],fact:'First bulk export license',meta:'For special nuclear material'},
 {k:'spent',name:'Spent fuel',sub:'Back end',title:'Handling spent fuel, technically and politically',text:'We have managed hundreds of spent fuel shipments, including the return of U.S.-origin research reactor fuel under the RERTR nonproliferation program.',chips:['Back-end transportation','Foreign spent fuel returns','Cask licensing'],fact:'1963',meta:'First shipment of spent fuel to the U.S. under Atoms for Peace'}
];
const sEl=document.getElementById('stages'),pEl=document.getElementById('panel');
if(sEl&&pEl){
stages.forEach((s,i)=>{const b=document.createElement('button');b.className='stage';b.setAttribute('role','tab');b.id='st'+i;b.setAttribute('aria-controls','panel');b.innerHTML=`<span class="orb"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">${ic[s.k]}</svg></span><span>${s.name}<small>${s.sub}</small></span>`;b.onclick=()=>select(i);sEl.appendChild(b)});
sEl.addEventListener('keydown',e=>{const btns=[...sEl.children],i=btns.indexOf(document.activeElement);if(i<0)return;let n=e.key==='ArrowRight'?i+1:e.key==='ArrowLeft'?i-1:null;if(n===null)return;n=(n+btns.length)%btns.length;btns[n].focus();select(n)});
function select(i){const s=stages[i];[...sEl.children].forEach((b,j)=>{b.setAttribute('aria-selected',i===j);b.tabIndex=i===j?0:-1});pEl.setAttribute('aria-labelledby','st'+i);
 pEl.innerHTML=`<div class="panel-main swap"><span class="k">Stage ${String(i+1).padStart(2,'0')} · ${s.name}</span><h3>${s.title}</h3><p>${s.text}</p><div class="chips">${s.chips.map(c=>`<span>${c}</span>`).join('')}</div></div><div class="panel-side swap"><span class="k">Edlow at this stage</span><blockquote>${s.fact}</blockquote><span class="meta">${s.meta}</span></div>`}
select(0);
}

/* Form */
const form=document.getElementById('form');
if(form)form.addEventListener('submit',e=>{e.preventDefault();const bad=[...form.querySelectorAll('[required]')].find(f=>!f.checkValidity());if(bad){bad.focus();bad.style.boxShadow='inset 0 0 0 1.5px #ff8a7a';setTimeout(()=>bad.style.boxShadow='',1600);return}form.classList.add('done')});

/* Globe */
const cv=document.getElementById('globe');
if(cv){const ctx=cv.getContext('2d');
const T={};const readT=()=>{const st=getComputedStyle(document.documentElement),v=k=>st.getPropertyValue(k).trim();T.acc=v('--accent-rgb');T.glow=v('--glow-rgb');T.dot=v('--dot-rgb');T.route=v('--route-rgb');T.head=v('--head')};readT();window.edlowRetheme=readT;
let W,R,dpr;const size=()=>{dpr=Math.min(devicePixelRatio||1,2);const r=cv.getBoundingClientRect();W=r.width;cv.width=W*dpr;cv.height=W*dpr;R=W*.4};size();addEventListener('resize',size);
const rad=Math.PI/180,ll=(la,lo)=>[Math.cos(la*rad)*Math.sin(lo*rad),Math.sin(la*rad),Math.cos(la*rad)*Math.cos(lo*rad)];
const N=1700,pts=[];for(let i=0;i<N;i++){const y=1-2*(i+.5)/N,r=Math.sqrt(1-y*y),t=i*2.39996;pts.push([r*Math.sin(t),y,r*Math.cos(t)])}
const C={dc:[38.9,-77],vie:[48.2,16.4],sto:[59.3,18.1],par:[48.9,2.3],mos:[55.8,37.6],bom:[19.1,72.9],bue:[-34.6,-58.4],scl:[-33.4,-70.6],pek:[39.9,116.4],ath:[37.98,23.7],bog:[4.7,-74.1],jnb:[-26.2,28],syd:[-33.9,151.2],tyo:[35.7,139.7]};
const routes=[['dc','vie'],['dc','sto'],['dc','par'],['dc','mos'],['dc','bue'],['dc','scl'],['dc','bog'],['dc','pek'],['dc','bom'],['ath','dc'],['par','jnb'],['vie','bom'],['dc','tyo'],['syd','tyo']].map(([a,b],i)=>{const A=ll(...C[a]),B=ll(...C[b]);const d=Math.acos(Math.max(-1,Math.min(1,A[0]*B[0]+A[1]*B[1]+A[2]*B[2])));const arc=[];for(let s=0;s<=60;s++){const t=s/60,sa=Math.sin((1-t)*d)/Math.sin(d),sb=Math.sin(t*d)/Math.sin(d),h=1+.18*d/Math.PI*2*Math.sin(Math.PI*t);arc.push([(sa*A[0]+sb*B[0])*h,(sa*A[1]+sb*B[1])*h,(sa*A[2]+sb*B[2])*h])}return{arc,off:i*.37%1,sp:.00011+(i%4)*.00002}});
let rot=45*rad,tilt=.38,tx=.38,ty=0,mx=0,my=0,vis=true,last=0;
addEventListener('pointermove',e=>{mx=(e.clientX/innerWidth-.5);my=(e.clientY/innerHeight-.5)},{passive:true});
new IntersectionObserver(([e])=>vis=e.isIntersecting).observe(cv);
const P=([x,y,z])=>{const ca=Math.cos(rot),sa=Math.sin(rot);let X=x*ca+z*sa,Z=-x*sa+z*ca;const ct=Math.cos(tilt),st=Math.sin(tilt);const Y=y*ct-Z*st;Z=y*st+Z*ct;return[W/2+X*R,W/2-Y*R,Z]};
function draw(t){
 if(vis){
 if(!reduce)rot+=.0009;tilt+=((tx+my*.15)-tilt)*.04;const rOff=mx*.25;rot+=(rOff-ty)*.04;ty+=(rOff-ty)*.04;
 ctx.setTransform(dpr,0,0,dpr,0,0);ctx.clearRect(0,0,W,W);
 const g=ctx.createRadialGradient(W/2,W/2,R*.2,W/2,W/2,R*1.25);g.addColorStop(0,`rgba(${T.glow},.10)`);g.addColorStop(.8,`rgba(${T.glow},.04)`);g.addColorStop(1,`rgba(${T.glow},0)`);ctx.fillStyle=g;ctx.beginPath();ctx.arc(W/2,W/2,R*1.25,0,7);ctx.fill();
 ctx.strokeStyle=`rgba(${T.dot},.18)`;ctx.lineWidth=1;ctx.beginPath();ctx.arc(W/2,W/2,R,0,7);ctx.stroke();
 for(const p of pts){const[x,y,z]=P(p);if(z<-.1)continue;const a=z<0?.05:.14+.62*z*z;ctx.fillStyle=`rgba(${T.dot},${a})`;const s=z<0?.9:1.1+z*1.1;ctx.fillRect(x-s/2,y-s/2,s,s)}
 for(const r of routes){const pr=r.arc.map(P);ctx.lineWidth=1;ctx.strokeStyle=`rgba(${T.acc},.16)`;ctx.beginPath();let pen=false;for(const q of pr){if(q[2]>-.05){pen?ctx.lineTo(q[0],q[1]):ctx.moveTo(q[0],q[1]);pen=true}else pen=false}ctx.stroke();
  const head=((reduce?.6:t*r.sp)+r.off)%1.5;if(head<=1.2){const a0=Math.max(0,head-.28),a1=Math.min(1,head),n=pr.length-1;for(let i=Math.floor(a0*n);i<Math.floor(a1*n);i++){const q=pr[i],q2=pr[i+1];if(q[2]<-.05||q2[2]<-.05)continue;const f=(i/n-a0)/(a1-a0||1);ctx.strokeStyle=`rgba(${T.route},${.9*f})`;ctx.lineWidth=.6+1.6*f;ctx.beginPath();ctx.moveTo(q[0],q[1]);ctx.lineTo(q2[0],q2[1]);ctx.stroke()}
   if(head<1){const q=pr[Math.floor(a1*n)];if(q[2]>0){ctx.fillStyle=T.head;ctx.beginPath();ctx.arc(q[0],q[1],1.8,0,7);ctx.fill()}}}}
 for(const[key,c]of Object.entries(C)){const[x,y,z]=P(ll(...c));if(z<0)continue;const hq=key==='dc',pulse=hq?(t/1400)%1:0;
  if(hq){ctx.strokeStyle=`rgba(${T.acc},${.7*(1-pulse)})`;ctx.lineWidth=1.2;ctx.beginPath();ctx.arc(x,y,4+pulse*18,0,7);ctx.stroke()}
  const gl=ctx.createRadialGradient(x,y,0,x,y,hq?16:9);gl.addColorStop(0,`rgba(${T.acc},${.55*z})`);gl.addColorStop(1,`rgba(${T.acc},0)`);ctx.fillStyle=gl;ctx.beginPath();ctx.arc(x,y,hq?16:9,0,7);ctx.fill();
  ctx.fillStyle=hq?T.head:`rgb(${T.route})`;ctx.beginPath();ctx.arc(x,y,hq?3.2:2,0,7);ctx.fill()}
 }
 requestAnimationFrame(draw)}
requestAnimationFrame(draw);
}
/* Footprint globe (from Concept C): places from Edlow's own history; select one to turn the globe to it */
const fcv=document.getElementById('fp-globe');
if(fcv){
const N=JSON.parse(fcv.dataset.nodes),ul=document.getElementById('fp-nodes'),gname=document.getElementById('fp-name'),sec=fcv.closest('section');
N.forEach((n,i)=>{const li=document.createElement('li');li.innerHTML=`<button type="button" aria-pressed="${i===0}"><span class="fp-dot"></span><span><b>${n[0]}</b><span>${n[1]}</span></span></button>`;li.firstChild.onclick=()=>focusNode(i,true);ul.appendChild(li)});
const F={};const readF=()=>{const st=getComputedStyle(sec),v=k=>st.getPropertyValue(k).trim();F.acc=v('--accent-rgb')||'227,171,76';F.fg=v('--on-ink-rgb')||'255,255,255'};readF();
const prevRetheme=window.edlowRetheme;window.edlowRetheme=()=>{prevRetheme&&prevRetheme();readF()};
const ctx=fcv.getContext('2d');let W,R,dpr;
const size=()=>{dpr=Math.min(devicePixelRatio||1,2);const r=fcv.getBoundingClientRect();W=r.width;fcv.width=W*dpr;fcv.height=W*dpr;R=W*.44};size();addEventListener('resize',size);
const rad=Math.PI/180,ll=(la,lo)=>[Math.cos(la*rad)*Math.sin(lo*rad),Math.sin(la*rad),Math.cos(la*rad)*Math.cos(lo*rad)];
const pts=[];for(let i=0;i<2200;i++){const y=1-2*(i+.5)/2200,r=Math.sqrt(1-y*y),t=i*2.39996;pts.push([r*Math.sin(t),y,r*Math.cos(t)])}
const arcs=N.slice(1).map((n,k)=>{const A=ll(N[0][2],N[0][3]),B=ll(n[2],n[3]);const d=Math.acos(Math.max(-1,Math.min(1,A[0]*B[0]+A[1]*B[1]+A[2]*B[2])));const a=[];for(let s=0;s<=64;s++){const t=s/64,sa=Math.sin((1-t)*d)/Math.sin(d),sb=Math.sin(t*d)/Math.sin(d),h=1+.2*d/Math.PI*2*Math.sin(Math.PI*t);a.push([(sa*A[0]+sb*B[0])*h,(sa*A[1]+sb*B[1])*h,(sa*A[2]+sb*B[2])*h])}return{a,i:k+1,off:k*.29%1}});
let rot=77*rad,tilt=.5,tRot=rot,tTilt=tilt,active=0,auto=true,vis=false,lastAuto=performance.now();
const P=([x,y,z])=>{const ca=Math.cos(rot),sa=Math.sin(rot);let X=x*ca+z*sa,Z=-x*sa+z*ca;const ct=Math.cos(tilt),st=Math.sin(tilt);const Y=y*ct-Z*st;Z=y*st+Z*ct;return[W/2+X*R,W/2-Y*R,Z]};
function focusNode(i,user){active=i;if(user)auto=false;const n=N[i];tRot=-n[3]*rad;tTilt=Math.max(-1.1,Math.min(1.1,n[2]*rad*.85));[...ul.children].forEach((li,j)=>li.firstChild.setAttribute('aria-pressed',j===i));gname.textContent=n[0]}
focusNode(0);
new IntersectionObserver(([e])=>{vis=e.isIntersecting;if(vis)size()}).observe(fcv);
function draw(t){requestAnimationFrame(draw);if(!vis)return;
 if(auto&&!reduce&&t-lastAuto>3800){lastAuto=t;focusNode((active+1)%N.length)}
 const dr=((tRot-rot+Math.PI)%(2*Math.PI)+2*Math.PI)%(2*Math.PI)-Math.PI;rot+=dr*.05;tilt+=(tTilt-tilt)*.05;
 const fg=F.fg,ac=F.acc;
 ctx.setTransform(dpr,0,0,dpr,0,0);ctx.clearRect(0,0,W,W);
 ctx.strokeStyle=`rgba(${fg},.14)`;ctx.lineWidth=1;ctx.beginPath();ctx.arc(W/2,W/2,R,0,7);ctx.stroke();
 ctx.strokeStyle=`rgba(${fg},.05)`;for(const k of [.55,.8]){ctx.beginPath();ctx.arc(W/2,W/2,R*k,0,7);ctx.stroke()}
 for(const p of pts){const[x,y,z]=P(p);if(z<0)continue;ctx.fillStyle=`rgba(${fg},${.06+.5*z*z})`;const s=.8+z*1.1;ctx.fillRect(x-s/2,y-s/2,s,s)}
 for(const r of arcs){const pr=r.a.map(P),on=r.i===active;ctx.lineWidth=on?1.6:1;ctx.strokeStyle=on?`rgba(${ac},.95)`:`rgba(${fg},.13)`;ctx.beginPath();let pen=false;for(const q of pr){if(q[2]>-.02){pen?ctx.lineTo(q[0],q[1]):ctx.moveTo(q[0],q[1]);pen=true}else pen=false}ctx.stroke();
  if(!reduce){const q=pr[Math.floor((((t*.00012)+r.off)%1)*64)];if(q&&q[2]>0){ctx.fillStyle=on?`rgb(${ac})`:`rgba(${fg},.75)`;ctx.fillRect(q[0]-1.2,q[1]-1.2,2.4,2.4)}}}
 N.forEach((n,i)=>{const[x,y,z]=P(ll(n[2],n[3]));if(z<0)return;const on=i===active;
  ctx.fillStyle=on?`rgb(${ac})`:`rgb(${fg})`;ctx.fillRect(x-(on?3:2),y-(on?3:2),on?6:4,on?6:4);
  if(on){const s=14+6*Math.sin(t/300);ctx.strokeStyle=`rgba(${ac},.85)`;ctx.lineWidth=1;ctx.beginPath();
   ctx.moveTo(x-s,y-s+5);ctx.lineTo(x-s,y-s);ctx.lineTo(x-s+5,y-s);ctx.moveTo(x+s-5,y-s);ctx.lineTo(x+s,y-s);ctx.lineTo(x+s,y-s+5);
   ctx.moveTo(x+s,y+s-5);ctx.lineTo(x+s,y+s);ctx.lineTo(x+s-5,y+s);ctx.moveTo(x-s+5,y+s);ctx.lineTo(x-s,y+s);ctx.lineTo(x-s,y+s-5);ctx.stroke();
   ctx.font='500 11px "Geist Mono",monospace';ctx.fillStyle=`rgb(${ac})`;ctx.fillText(n[0].toUpperCase(),x+s+8,y+4)}});
}
requestAnimationFrame(draw);
}
})();
