# encoding: utf-8
# Concept C (Edlow navy) inner pages: concept-edlow/services/*, news/*, history/.
# Loaded and run by tools/build.rb, which provides the content (SERVICES, NEWS, CHAPTERS, PULLS,
# MILESTONES) and the helpers (h, crop, news_blocks, meta_line, yt_thumb, write).

C_ROOT = File.join(ROOT, 'concept-edlow')
C_LOGO = '<svg viewBox="0 0 38 36" fill="currentColor" aria-hidden="true"><path d="M0 2.5h27V0l11 6-11 6V9.5H0z"/><path d="M0 14.5h27V12l11 6-11 6v-2.5H0z"/><path d="M0 26.5h27V24l11 6-11 6v-2.5H0z"/></svg>'

def c_layout(up:, title:, desc:, image:, active:, body:, contact: nil)
  q = contact ? "?service=#{contact}" : ''
  nav = [['Capabilities', '#capabilities', 'capabilities'], ['Footprint', '#footprint', 'footprint'], ['Record', '#record', 'record'],
         ['Leadership', '#leadership', 'leadership'], ['News', 'news/', 'news'], ['Our story', 'history/', 'story'], ['Contact', "#{q}#contact", 'contact']]
  top = %w[capabilities leadership news story contact]
  links = nav.select { |_, _, k| top.include?(k) }.map { |l, href, k| %Q{<li><a href="#{up}#{href}"#{k == active ? ' class="on" aria-current="page"' : ''}>#{l}</a></li>} }.join("\n      ")
  sheet = nav.each_with_index.map { |(l, href, _), i| %Q{  <a href="#{up}#{href}"><span class="mono">#{format('%02d', i + 1)}</span>#{l}</a>} }.join("\n")
  svc_links = SERVICES.map { |o| %Q{<a href="#{up}services/#{o[:slug]}/">#{o[:name].sub('Transport services from Russia', 'Transport from Russia')}</a>} }.join
  <<~HTML
  <!DOCTYPE html>
  <html lang="en">
  <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
  <title>#{h(title)} | Edlow International</title>
  <meta name="description" content="#{h(desc)}">
  <meta name="robots" content="noindex, nofollow">
  <meta name="theme-color" content="#011d47">
  <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 38 36' fill='%23012c6f'%3E%3Cpath d='M0 2.5h27V0l11 6-11 6V9.5H0z'/%3E%3Cpath d='M0 14.5h27V12l11 6-11 6v-2.5H0z'/%3E%3Cpath d='M0 26.5h27V24l11 6-11 6v-2.5H0z'/%3E%3C/svg%3E">
  <meta property="og:title" content="#{h(title)} | Edlow International">
  <meta property="og:description" content="#{h(desc)}">
  <meta property="og:image" content="#{image}">
  <!--FONTS-->
  <link rel="stylesheet" href="#{up}c.css">
  <script>document.documentElement.classList.add('js')</script>
  </head>
  <body>
  <a class="skip" href="#main">Skip to content</a>
  <div class="guides" aria-hidden="true"><div><span></span><span></span><span></span><span></span></div></div>

  <header id="hdr">
    <div class="wrap nav">
      <a class="brand" href="#{up}" aria-label="Edlow International, home">
        #{C_LOGO}
        <span>EDLOW INTERNATIONAL</span>
      </a>
      <nav aria-label="Primary"><ul class="links">
        #{links}
      </ul></nav>
      <div class="nav-r">
        <span class="clock" id="clock" aria-label="Current time in Washington, D.C."></span>
        <a class="btn solid" href="#{up}#{q}#contact">Start a shipment <span class="arr">→</span></a>
        <button class="menu" id="menuBtn" aria-expanded="false" aria-controls="sheet">Menu</button>
      </div>
    </div>
  </header>

  <nav class="sheet" id="sheet" aria-label="Menu" hidden>
  #{sheet}
    <p class="mono">+1 202-483-4959 · Washington, D.C.</p>
  </nav>

  <main id="main">
  #{body}
  </main>

  <footer class="c-foot">
    <div class="wrap">
      <div class="foot-cols">
        <div><a class="brand" href="#{up}" aria-label="Edlow International, home">#{C_LOGO}<span>EDLOW INTERNATIONAL</span></a><p class="dim">Nuclear transportation, licensing and fuel cycle consulting since 1957.</p></div>
        <div><span class="mono">Company</span><a href="#{up}history/">Our story</a><a href="#{up}news/">News</a><a href="#{up}#leadership">Leadership</a><a href="#{up}#contact">Contact</a></div>
        <div><span class="mono">Capabilities</span>#{svc_links}</div>
        <div><span class="mono">Washington, D.C.</span><p>1828 L Street NW, Suite 404<br>Washington, DC 20036</p><a href="tel:+12024834959">+1 202-483-4959</a><a href="mailto:mconde@edlow.com">mconde@edlow.com</a></div>
      </div>
      <div class="foot-base"><span class="mono">© 2026 Edlow International Company</span><span class="mono">38.9036° N · 77.0425° W</span></div>
    </div>
  </footer>

  <div class="concept" role="note"><span>Concept <b>C · Edlow navy</b></span><a href="#{up}../">Current design</a><a href="#{up}../concept-defense/">Concept B</a></div>

  <script src="#{up}c.js"></script>
  </body>
  </html>
  HTML
end

def c_cta(up, idx, heading, key = nil)
  q = key ? "?service=#{key}" : ''
  <<~HTML
  <section class="p-cta" id="talk">
    <div class="wrap">
      <span class="mono idx" data-scramble>#{idx}</span>
      <h2 class="rv">#{heading}</h2>
      <div class="p-cta-grid">
        <p class="rv">Tell us what needs to move, and where. Our Washington, D.C. team will come back to you with a plan.</p>
        <div class="rv" style="--d:.08s">
          <div class="who"><span class="mono">Your contact</span><b>Marilena Conde</b><span>Vice President, Business Logistics &amp; Air Transport</span><a href="tel:+12024834959">+1 202-483-4959</a><a href="mailto:mconde@edlow.com">mconde@edlow.com</a></div>
          <div class="btns"><a class="btn solid" href="#{up}#{q}#contact">Send a message <span class="arr">→</span></a><a class="btn" href="tel:+12024834959">Call Washington</a></div>
        </div>
      </div>
    </div>
  </section>
  HTML
end

def c_cap_rows(up, except = nil)
  SERVICES.reject { |o| o[:key] == except }.map do |o|
    %Q{<li class="cap rv"><a href="#{up}services/#{o[:slug]}/"><span class="n">#{o[:num]}</span><h3>#{o[:name]}</h3><p>#{o[:card]}</p><span class="go" aria-hidden="true">→</span></a></li>}
  end.join("\n      ")
end

# ---------------------------------------------------------------- services
def c_service_body(s, up)
  media = if s[:photo]
    p = s[:photo]
    %Q{<figure class="frame rv" style="--d:.2s">#{crop(p)}<figcaption><span>#{p[:cap]}</span><span>Fig. #{s[:num]}</span></figcaption></figure>}
  else
    regs = s[:regs].map { |a, b| "<li><b>#{a}</b>#{b}</li>" }.join
    %Q{<div class="rv" style="--d:.2s"><span class="mono regs-cap">Rules we keep shipments compliant with</span><ul class="regs">#{regs}</ul></div>}
  end
  facts = s[:facts].each_with_index.map { |(b, t), i| %Q{<div class="cell rv" style="--d:#{format('%.2f', i * 0.06)}s"><span class="mono">Fact 0#{i + 1}</span><b>#{b}</b><small>#{t}</small></div>} }.join
  rows = s[:do].map { |d| "<li class=\"rv\">#{d}</li>" }.join("\n            ")
  issues = s[:issues].map { |hh, p| %Q{<li class="rv"><div><h3>#{hh}</h3><p>#{p}</p></div></li>} }.join("\n            ")
  proof_small = s[:proof][2] ? "<small>#{s[:proof][2]}</small>" : ''
  <<~HTML
  <section class="p-hero">
    <div class="wrap">
      <nav class="crumbs" aria-label="Breadcrumb"><a href="#{up}">Edlow</a><span>/</span><a href="#{up}#capabilities">Capabilities</a><span>/</span><span aria-current="page">#{s[:num]} · #{s[:name]}</span></nav>
      <div class="p-hero-grid">
        <div>
          <span class="mono idx" data-scramble>[ #{s[:num]} ] Capability</span>
          <h1 class="rv">#{s[:title]}</h1>
          <p class="lede rv" style="--d:.08s">#{s[:lede]}</p>
          <div class="ctas rv" style="--d:.14s"><a class="btn solid" href="#{up}?service=#{s[:key]}#contact">Plan a shipment <span class="arr">→</span></a><a class="btn" href="tel:+12024834959">Call +1 202-483-4959</a></div>
        </div>
        #{media}
      </div>
      <div class="data three">#{facts}</div>
    </div>
  </section>

  <section class="p-body">
    <div class="wrap p-layout">
      <aside class="toc" aria-label="On this page">
        <span class="mono">On this page</span>
        <a href="#experience">Experience</a>
        <a href="#what-we-do">What we handle</a>
        <a href="#specialized">Specialized issues</a>
        <a href="#talk">Talk to us</a>
      </aside>
      <div>
        <section class="p-block" id="experience">
          <span class="mono idx" data-scramble>[ 01 ] Experience</span>
          <h2 class="rv">#{s[:exp_h]}</h2>
          <p class="big rv">#{s[:exp_big]}</p>
          <p class="rv">#{s[:exp_p]}</p>
        </section>
        <section class="p-block" id="what-we-do">
          <span class="mono idx" data-scramble>[ 02 ] What we handle</span>
          <h2 class="rv">#{s[:do_h]}</h2>
          <ol class="rows">
            #{rows}
          </ol>
        </section>
        <section class="p-block" id="specialized">
          <span class="mono idx" data-scramble>[ 03 ] Specialized issues</span>
          <h2 class="rv">The details that matter.</h2>
          <ol class="issues">
            #{issues}
          </ol>
          <div class="proof rv"><span class="mono">#{s[:proof][0]}</span><blockquote>#{s[:proof][1]}</blockquote>#{proof_small}</div>
        </section>
      </div>
    </div>
  </section>

  #{c_cta(up, '[ 04 ] Talk to us', s[:cta], s[:key])}

  <section class="p-more">
    <div class="wrap">
      <div class="sec-head"><div><span class="mono idx" data-scramble>[ 05 ] More capabilities</span><h2 class="rv">Across the fuel cycle.</h2></div><span class="mono">06 more</span></div>
      <ul class="caps">
      #{c_cap_rows(up, s[:key])}
      </ul>
    </div>
  </section>
  HTML
end

# ---------------------------------------------------------------- news
def c_news_media(n, up_unused = nil)
  if n[:video]
    %Q{<div class="n-media"><img src="#{yt_thumb(n[:video])}" alt="" loading="lazy"><span class="n-play"><svg width="12" height="12" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M6 4v16l14-8z"/></svg>Watch</span></div>}
  elsif n[:image]
    %Q{<div class="n-media#{n[:image_contain] ? ' contain' : ''}"><img src="#{n[:image]}" alt="" loading="lazy"></div>}
  elsif n[:card_quote]
    %Q{<div class="n-media quote"><blockquote>#{h(n[:card_quote][0])}<cite>#{h(n[:card_quote][1])}</cite></blockquote></div>}
  else
    %Q{<div class="n-media type" aria-hidden="true"><span>#{h(n[:kind])}</span></div>}
  end
end

def c_news_card(n, up, feature: false)
  meta = meta_line(n)
  %Q{<a class="n-card#{feature ? ' feature' : ''} rv" href="#{up}news/#{n[:slug]}/">#{c_news_media(n)}<div class="n-body"><div class="n-meta"><b>#{h(n[:kind])}</b>#{meta.empty? ? '' : "<span>#{meta}</span>"}</div><h3>#{h(n[:title])}</h3><p>#{h(n[:summary])}</p><span class="go">#{n[:video] ? 'Watch the interview' : 'Read the story'} →</span></div></a>}
end

def c_news_index(up)
  cards = NEWS.each_with_index.map { |n, i| c_news_card(n, up, feature: i.zero?) }.join("\n      ")
  <<~HTML
  <section class="p-hero">
    <div class="wrap">
      <nav class="crumbs" aria-label="Breadcrumb"><a href="#{up}">Edlow</a><span>/</span><span aria-current="page">News</span></nav>
      <span class="mono idx" data-scramble>[ — ] News &amp; events</span>
      <h1 class="rv">On the global <span class="l2">stage.</span></h1>
      <p class="lede rv" style="--d:.08s">Keynotes, conferences, industry work and the people behind Edlow International.</p>
    </div>
  </section>
  <section class="p-body">
    <div class="wrap">
      <div class="n-grid">
      #{cards}
      </div>
    </div>
  </section>
  #{c_cta(up, '[ — ] Contact', 'Start a <em class="s">shipment.</em>')}
  HTML
end

def c_news_article(n, src, up)
  fig = if n[:video]
    %Q{<figure class="a-figure rv"><div class="yt" data-yt="#{n[:video]}"><img src="#{yt_thumb(n[:video])}" alt=""><span class="n-play"><svg width="12" height="12" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M6 4v16l14-8z"/></svg>Play interview</span></div><figcaption>Jack Edlow on the Nuclear Cast, recorded at the N2TE conference in Brazil. Plays from YouTube.</figcaption></figure>}
  elsif n[:image]
    %Q{<figure class="a-figure rv"><img class="#{n[:image_contain] ? 'contain' : ''}" src="#{n[:image]}" alt="#{h(n[:image_alt])}"></figure>}
  else
    ''
  end
  source = n[:source] ? %Q{<p>Source: <a href="#{n[:source][1]}" target="_blank" rel="noopener">#{h(n[:source][0])} ↗</a></p>} : ''
  others = (NEWS - [n]).first(3).map { |o| c_news_card(o, up) }.join("\n      ")
  meta = meta_line(n)
  <<~HTML
  <section class="p-hero a-hero">
    <div class="wrap a-wrap">
      <nav class="crumbs" aria-label="Breadcrumb"><a href="#{up}">Edlow</a><span>/</span><a href="#{up}news/">News</a><span>/</span><span aria-current="page">#{h(n[:kind])}</span></nav>
      <div class="n-meta rv"><b>#{h(n[:kind])}</b>#{meta.empty? ? '' : "<span>#{meta}</span>"}</div>
      <h1 class="rv">#{h(n[:title])}</h1>
      <p class="lede rv" style="--d:.08s">#{h(n[:summary])}</p>
    </div>
  </section>
  <article class="a-body">
    <div class="wrap a-wrap">
      #{fig}
      <div class="prose rv">
        #{news_blocks(n, src)}
        #{source}
      </div>
      <a class="btn back" href="#{up}news/">← All news</a>
    </div>
  </article>
  <section class="p-more">
    <div class="wrap">
      <div class="sec-head"><div><span class="mono idx" data-scramble>[ — ] More news</span><h2 class="rv">Keep reading.</h2></div><a class="mono" href="#{up}news/">All news →</a></div>
      <div class="n-grid">
      #{others}
      </div>
    </div>
  </section>
  HTML
end

# ---------------------------------------------------------------- history
def c_history_body(src, up)
  paras = src.select { |b| b['t'] == 'p' }.map { |b| b['text'] }
  intro = paras[0]
  attribution = paras.find { |p| p.start_with?('– from', '- from') } or raise 'attribution'
  excerpt = paras[3...paras.index(attribution)]
  excerpt[0] = excerpt[0].sub(/\A["“]/, '')
  excerpt[-1] = excerpt[-1].sub(/["”]\z/, '')
  out = []
  excerpt.each_with_index do |p, i|
    if (ch = CHAPTERS.find { |_, _, m| p.include?(m) })
      n = CHAPTERS.index(ch) + 1
      out << '</section>' unless n == 1
      out << %Q{<section class="chapter" id="#{ch[0]}"><span class="mono ch">Chapter #{format('%02d', n)}</span><h2 class="rv">#{h(ch[1])}</h2>}
    end
    out << %Q{<p#{i.zero? ? ' class="dropcap"' : ''}>#{h(p)}</p>}
    k = PULLS.keys.find { |m| p.start_with?(m) }
    out << %Q{<blockquote class="pull rv">#{h(PULLS[k])}</blockquote>} if k
  end
  out << '</section>'
  toc = CHAPTERS.map { |id, t, _| %Q{<a href="##{id}">#{h(t)}</a>} }.join("\n        ")
  miles = MILESTONES.each_with_index.map { |(y, t), i| %Q{<div class="cell rv" style="--d:#{format('%.2f', i * 0.05)}s"><b>#{y}</b><small>#{h(t)}</small></div>} }.join
  <<~HTML
  <div class="progress" aria-hidden="true"><i></i></div>
  <section class="p-hero">
    <div class="wrap">
      <nav class="crumbs" aria-label="Breadcrumb"><a href="#{up}">Edlow</a><span>/</span><span aria-current="page">Our story</span></nav>
      <span class="mono idx" data-scramble>[ — ] Our story · Since 1957</span>
      <h1 class="rv">From junk batteries to <span class="l2">spent fuel casks.</span></h1>
      <p class="lede rv" style="--d:.08s">#{h(intro)}</p>
      <div class="data six">#{miles}</div>
    </div>
  </section>
  <section class="p-body">
    <div class="wrap p-layout">
      <aside class="toc" aria-label="Chapters">
        <span class="mono">Chapters</span>
        #{toc}
      </aside>
      <div>
        <div class="story-intro rv">
          <span class="mono idx">In his own words</span>
          <p class="big">Samuel Edlow, the company’s founder, told the story of its earliest years in his memoir, <em>Reflections of a Lucky Man</em>. These excerpts follow him from a Fort Wayne scrapyard to founding Edlow International in Washington.</p>
        </div>
        <div class="prose memoir">
        #{out.join("\n        ")}
        </div>
        <p class="attribution">#{h(attribution.sub(/\A[–-]\s*/, ''))}</p>
      </div>
    </div>
  </section>
  #{c_cta(up, '[ — ] Contact', 'Nearly seven decades on, <em class="s">still shipping.</em>')}
  HTML
end

# ---------------------------------------------------------------- build
def build_c_site
  news_src = JSON.parse(File.read(File.join(ROOT, 'content', 'news-source.json'), encoding: 'UTF-8'))
  hist = JSON.parse(File.read(File.join(ROOT, 'content', 'history-source.json'), encoding: 'UTF-8'))['company-history']
  SERVICES.each do |s|
    up = '../../'
    html = c_layout(up: up, title: strip_tags(s[:name]), desc: s[:lede], image: s[:photo] ? s[:photo][:src] : "#{IMG}/ship-at-sea.jpg",
                    active: 'capabilities', contact: s[:key], body: c_service_body(s, up))
    write(File.join(C_ROOT, 'services', s[:slug], 'index.html'), html, nil, '')
  end
  write(File.join(C_ROOT, 'news', 'index.html'),
        c_layout(up: '../', title: 'News & events', desc: 'Keynotes, conferences, industry work and the people behind Edlow International.',
                 image: "#{IMG}/patram-2025.jpg", active: 'news', body: c_news_index('../')), nil, '')
  NEWS.each do |n|
    up = '../../'
    html = c_layout(up: up, title: n[:title], desc: n[:summary], image: n[:video] ? yt_thumb(n[:video]) : (n[:image] || "#{IMG}/ship-at-sea.jpg"),
                    active: 'news', body: c_news_article(n, news_src[n[:src]], up))
    write(File.join(C_ROOT, 'news', n[:slug], 'index.html'), html, nil, '')
  end
  write(File.join(C_ROOT, 'history', 'index.html'),
        c_layout(up: '../', title: 'Our story', desc: 'How Samuel Edlow went from a Fort Wayne scrapyard to founding Edlow International, in his own words.',
                 image: "#{IMG}/harbor-sunset.jpg", active: 'story', body: c_history_body(hist, '../')), nil, '')
end
