# encoding: utf-8
# Concept C3: the chosen C2 "Logo menu" direction, refined, on its own link (c3/) so C2 stays as it was.
#   - The Edlow logo's three arrows open a full-screen menu: large section names, each showing its own pages
#   - Fraunces italic as the second voice in headlines; Geist for everything else
#   - An "on this page" route on the homepage, a header that steps aside while reading, a live Washington clock
# Run by tools/build.rb after build-c2.rb, which provides SERVICES, NEWS, CHAPTERS, PULLS, MILESTONES and the helpers
# h, crop, news_blocks, meta_line, yt_thumb, strip_tags and write.

require_relative 'data/pages'

C3_VARIANTS = [{ dir: 'c3', key: 'c3', name: 'C3' }]
# Changes whenever the stylesheet or script changes, so browsers never use a stale copy
C3_STAMP = %w[c3.css c3.js].map { |x| File.mtime(File.join(ROOT, 'assets', 'c3', x)).to_i }.max.to_s(36)
C3_PHONE = '+1 202-483-4959'
C3_TEL = 'tel:+12024834959'
C3_MAPS = 'https://www.google.com/maps/search/?api=1&query=1828+L+Street+NW+Washington+DC+20036'

# Places from Edlow's own history and services, for the footprint globe.
C3_NODES = [
  ['Washington, D.C.', 'Headquarters, 1828 L Street NW. Edlow International was founded here in 1969.', 38.90, -77.04],
  ['Sweden', 'The first spent-fuel cask built by private industry, for AB Atomenergi. The 2025 NEA keynote, Stockholm.', 59.33, 18.07],
  ['Geneva', 'The 1958 Atoms for Peace conference, where the first spent-fuel cask order took shape.', 46.20, 6.14],
  ['France', 'The first export license and shipment of U.S. natural uranium to France for enrichment.', 48.86, 2.35],
  ['Russia', 'The first export license and shipment of U.S. natural uranium to Russia for enrichment.', 59.94, 30.31],
  ['Europe', 'Director of European Activities.', 48.21, 16.37],
  ['India', 'Export licenses for the Indian Atomic Energy Commission, and the Tarapur reactor shipment that required a U.S. presidential executive order.', 19.83, 72.68],
  ['China', 'The first U.S. sale and export of nuclear transport packages to the People’s Republic of China.', 39.90, 116.40],
  ['Japan', 'Retransfer of test reactor spent fuel to the U.S. for the Japan Atomic Energy Research Institute.', 36.40, 140.60],
  ['Greece, Colombia and Chile', 'Critical returns of U.S.-origin research reactor fuel.', 37.98, 23.73],
  ['South America', 'Representative for South American activities.', -34.60, -58.38],
  ['South Africa', 'Spent-fuel casks delivered, and retransfer of test reactor spent fuel for the South African Atomic Energy Board.', -26.20, 28.05],
  ['Antarctica', 'Spent-fuel casks delivered, even to Antarctica.', -77.85, 166.67]
]

C3_SHORT = { 'jack-edlow-keynote-nea-stockholm' => 'Keynote in Stockholm, 2025', 'jack-edlow-nuclear-cast-interview' => 'Jack Edlow on the Nuclear Cast', 'patram-2025-san-antonio' => 'PATRAM 2025, San Antonio' }
C3_PEEK_FALLBACK = { src: "#{IMG}/port-cranes-banner.jpg" }

def c3_photo(name)
  SERVICES.map { |s| s[:photo] }.compact.find { |p| p[:src].include?(name) } or raise "no photo #{name}"
end

# The logo. Its three arrows are the menu button; the X is drawn in when the menu opens.
def c3_mark
  '<svg class="mark" viewBox="0 0 38 36" fill="currentColor" aria-hidden="true"><path class="ar a1" d="M0 2.5h27V0l11 6-11 6V9.5H0z"/><path class="ar a2" d="M0 14.5h27V12l11 6-11 6v-2.5H0z"/><path class="ar a3" d="M0 26.5h27V24l11 6-11 6v-2.5H0z"/><g class="x" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"><path pathLength="1" d="M9 8l20 20"/><path pathLength="1" d="M29 8L9 28"/></g></svg>'
end

def c3_mk
  '<svg class="mk" viewBox="0 0 38 36" fill="currentColor" aria-hidden="true"><path d="M0 2.5h27V0l11 6-11 6V9.5H0z"/><path d="M0 14.5h27V12l11 6-11 6v-2.5H0z"/><path d="M0 26.5h27V24l11 6-11 6v-2.5H0z"/></svg>'
end

def c3_go(href, text, cls = '')
  %Q{<a class="go #{cls}" href="#{href}">#{text} <span class="ln"></span></a>}
end

def c3_play_svg(size = 16)
  %Q{<svg width="#{size}" height="#{size}" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M6 4v16l14-8z"/></svg>}
end

def c3_peek_attrs(s)
  if s[:photo]
    p = s[:photo]
    %Q{ data-peek="#{p[:src]}" data-nw="#{p[:nw]}" data-x="#{p[:x]}" data-y="#{p[:y]}" data-w="#{p[:w]}" data-h="#{p[:h]}"}
  else
    %Q{ data-peek="#{C3_PEEK_FALLBACK[:src]}"}
  end
end

def c3_news_peek(n)
  img = n[:video] ? yt_thumb(n[:video]) : n[:image]
  img ? %Q{ data-peek="#{img}"} : ''
end

def c3_nav_tree(up)
  [
    ['About', 'about/', [['Overview', 'about/'], ['Our story', 'about/history/'], ['Team', 'about/team/'], ['Locations', 'about/locations/'], ['Related links', 'about/related-links/']]],
    ['Services', 'services/', [['Overview', 'services/']] + SERVICES.map { |s| [s[:name], "services/#{s[:slug]}/", s[:num]] }],
    ['Experience & Innovation', 'experience/', [['Notable firsts', 'experience/#firsts'], ['U.S. government approvals', 'experience/#approvals'], ['Leaders in the industry', 'experience/#leaders'], ['60 years of experience', 'experience/#sixty']]],
    ['News & Events', 'news/', NEWS.first(3).map { |n| [C3_SHORT.fetch(n[:slug], n[:kind]), "news/#{n[:slug]}/"] } + [['All news', 'news/']]]
  ]
end

def c3_clock
  %Q{<span class="clock" data-clock><span class="k">Washington, D.C.</span><time class="k"></time></span>}
end

# Full-screen menu. Large section names on the left; the hovered (or tapped) section's pages on the right.
def c3_drop(up, active)
  keys = %w[about services experience news]
  figs = {
    'about' => [{ src: "#{IMG}/jack-edlow-film-2.jpg" }, 'Jack Edlow, President'],
    'experience' => [c3_photo('port-cranes-night'), 'Port operations'],
    'news' => [{ src: "#{IMG}/patram-2025.jpg" }, 'PATRAM 2025, San Antonio']
  }
  tree = c3_nav_tree(up)
  cur = (keys + ['contact']).index(active) || 0
  items = tree.each_with_index.map do |(label, href, kids), i|
    k = keys[i]
    links = kids.each_with_index.map do |(t, hrf, no), j|
      %Q{<li style="--j:#{j}"><a href="#{up}#{hrf}">#{no ? "<i>#{no}</i>" : ''}<span>#{t}</span></a></li>}
    end.join
    fig = if (f = figs[k])
      p, cap = f
      img = p[:nw] ? %Q{<div class="crop" style="--nw:#{p[:nw]};--x:#{p[:x]};--y:#{p[:y]};--w:#{p[:w]};--h:#{p[:h]}"><img src="#{p[:src]}" alt="" loading="lazy"></div>} : %Q{<img src="#{p[:src]}" alt="" loading="lazy">}
      %Q{<figure class="sub-fig">#{img}<figcaption class="k">#{cap}</figcaption></figure>}
    else
      ''
    end
    c3_menu_item(i, cur, label, "#{up}#{href}", %Q{<span class="k">#{label}</span><ul class="sub-list#{k == 'services' ? ' svc' : ''}">#{links}</ul>#{fig}})
  end
  contact = %Q{<span class="k">Washington, D.C. office</span><p class="sub-addr">#{LOCATION[:address].join('<br>')}</p><a class="sub-tel" href="#{C3_TEL}">#{C3_PHONE}</a><p class="sub-fax">Fax #{LOCATION[:fax]}</p><div class="gos">#{c3_go(up + 'contact/', 'Send a message')}#{c3_go(C3_MAPS, 'Directions', 'acc')}</div>}
  items << c3_menu_item(4, cur, 'Contact', "#{up}contact/", contact)
  <<~HTML
  <div class="drop" id="drop" aria-hidden="true">
    <div class="wrap drop-wrap">
      <div class="drop-in">
        <ol class="drop-main">#{items.join}</ol>
      </div>
      <div class="drop-foot st" style="--i:6">#{c3_clock}<a class="k" href="#{C3_TEL}">#{C3_PHONE}</a><span class="k">Edlow International Company · Since 1957</span></div>
    </div>
  </div>
  <div class="scrim" id="scrim"></div>
  HTML
end

def c3_menu_item(i, cur, label, href, panel)
  id = "sub-#{i}"
  %Q{<li class="mi#{i == cur ? ' on cur' : ''}" style="--i:#{i}"><div class="mi-row"><a class="ml" href="#{href}"><i>0#{i + 1}</i><span class="ml-t"><span>#{label}</span></span></a><button class="tog" type="button" aria-expanded="false" aria-controls="#{id}"><span class="sr">Show #{label} pages</span></button></div><div class="sub" id="#{id}">#{panel}</div></li>}
end

def c3_header(v, up, active: nil, svc: nil)
  <<~HTML
  <header class="top" id="top">
    <div class="wrap bar">
      <div class="brand">
        <button class="logo-btn" type="button" data-menu aria-expanded="false" aria-controls="drop" aria-label="Menu">#{c3_mark}<span class="cue">Menu</span></button>
        <a class="wordmark" href="#{up}" aria-label="Edlow International, home"><b>Edlow International</b><small>Company · Since 1957</small></a>
      </div>
      <div class="top-r"><a class="tel" href="#{C3_TEL}">#{C3_PHONE}</a>#{c3_go(up + 'contact/', 'Contact')}</div>
    </div>
  </header>
  #{c3_drop(up, active)}
  HTML
end

def c3_versions(v, up)
  root = up + '../'
  links = [['C3', 'c3/', 'c3'], ['C3 v1', 'c3-v1/', nil], ['C2 menu', 'c2-logo-menu/', nil], ['C2 rail', 'c2-services-rail/', nil], ['C', 'concept-edlow/', nil], ['B', 'concept-defense/', nil], ['A', '', nil], ['A v1', 'a-v1/', nil]]
  inner = links.map { |t, href, k| %Q{<a href="#{root}#{href}"#{k == v[:key] ? ' aria-current="page"' : ''}>#{t}</a>} }.join
  %Q{<nav class="versions" aria-label="Saved design versions"><b>Versions</b>#{inner}</nav>}
end

def c3_footer(up)
  tree = c3_nav_tree(up)
  cols = tree.map do |label, href, kids|
    items = kids.reject { |t, _| t == 'All news' }.first(8).map { |t, hrf| %Q{<li><a href="#{up}#{hrf}">#{t}</a></li>} }.join
    %Q{<div><h4 class="k"><a href="#{up}#{href}">#{label}</a></h4><ul>#{items}</ul></div>}
  end
  <<~HTML
  <footer class="foot deeper">
    <div class="wrap">
      <div class="foot-grid">
        <div>#{c3_mk.sub('class="mk"', 'class="mark"')}<p>Nuclear transportation, licensing and fuel cycle consulting, from Washington, D.C. to more than 50 countries since 1957.</p>
          <p style="margin-top:22px">#{LOCATION[:address][0, 2].join('<br>')}<br><a href="#{C3_TEL}">#{C3_PHONE}</a></p></div>
        #{cols.join("\n        ")}
      </div>
      <p class="foot-big" aria-hidden="true">Edlow <em>International</em></p>
      <div class="foot-base"><span class="k">© 2026 Edlow International Company</span>#{c3_clock}<span class="k"><a href="#{up}contact/">Contact</a> · <a href="#{up}about/locations/">Locations</a> · <a href="#{up}about/related-links/">Related links</a> · <a href="#top-of-page">Back to top ↑</a></span></div>
    </div>
  </footer>
  HTML
end

def c3_film(up)
  <<~HTML
  <dialog class="film" id="film" aria-label="Film: Jack Edlow, President of Edlow International">
    <div class="film-bar"><span class="k">Jack Edlow · President, Edlow International · 2:43</span><button class="film-close" type="button">Close ✕</button></div>
    <video controls playsinline preload="none" poster="#{IMG}/jack-edlow-film.jpg" src="#{up}../assets/video/jack-edlow.mp4"></video>
  </dialog>
  HTML
end

def c3_layout(v, up:, title:, desc:, image:, body:, active: nil, svc: nil, film: false, route: nil)
  <<~HTML
  <!DOCTYPE html>
  <html lang="en" class="v-menu c3" id="top-of-page">
  <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
  <title>#{h(title)}</title>
  <meta name="description" content="#{h(desc)}">
  <meta name="robots" content="noindex, nofollow">
  <meta name="theme-color" content="#011a40">
  <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 38 36' fill='%23012c6f'%3E%3Cpath d='M0 2.5h27V0l11 6-11 6V9.5H0z'/%3E%3Cpath d='M0 14.5h27V12l11 6-11 6v-2.5H0z'/%3E%3Cpath d='M0 26.5h27V24l11 6-11 6v-2.5H0z'/%3E%3C/svg%3E">
  <meta property="og:title" content="#{h(title)}">
  <meta property="og:description" content="#{h(desc)}">
  <meta property="og:image" content="#{image}">
  <!--FONTS-->
  <link rel="preload" href="#{up}../assets/fonts/fraunces-italic-latin.woff2" as="font" type="font/woff2" crossorigin>
  <link rel="stylesheet" href="#{up}../assets/c3/c3.css?v=#{C3_STAMP}">
  <script>document.documentElement.classList.add('js')</script>
  </head>
  <body class="v-menu">
  <a class="skip" href="#main">Skip to content</a>
  #{c3_header(v, up, active: active, svc: svc)}
  <main id="main">
  #{body}
  </main>
  #{route ? c3_route(route) : ''}
  #{c3_footer(up)}
  #{film ? c3_film(up) : ''}
  <div class="peek" id="peek" aria-hidden="true"></div>
  #{c3_versions(v, up)}
  <script src="#{up}../assets/c3/c3.js?v=#{C3_STAMP}"></script>
  </body>
  </html>
  HTML
end

# "On this page" route for long pages: a waypoint per section, fixed at the right edge on wide screens
def c3_route(stops)
  links = stops.map { |id, t| %Q{<a href="##{id}"><span>#{t}</span></a>} }.join
  %Q{<nav class="route" aria-label="On this page">#{links}</nav>}
end

# Inner-page header: breadcrumb, headline and lede on the left; an "at a glance" ledger on the right
def c3_hero(up, crumbs, kicker, title, lede, extra: '', aside: nil, cls: '')
  trail = crumbs.map { |t, href| href ? %Q{<a href="#{up}#{href}">#{t}</a><span>/</span>} : %Q{<span aria-current="page">#{t}</span>} }.join
  side = aside ? %Q{<aside class="ledger rv" style="--d:.16s" aria-label="At a glance">#{aside}</aside>} : ''
  <<~HTML
  <section class="p-hero deep #{cls}">
    <div class="wrap">
      <nav class="crumbs" aria-label="Breadcrumb">#{trail}</nav>
      <div class="p-hero-grid#{aside ? '' : ' solo'}">
        <div>
          <span class="k acc">#{c3_mk}#{kicker}</span>
          <h1 class="display rv" style="margin-top:22px">#{title}</h1>
          #{lede ? %Q{<p class="lede rv" style="--d:.08s">#{lede}</p>} : ''}
        </div>
        #{side}
      </div>
      #{extra}
    </div>
  </section>
  HTML
end

# Rows for the ledger: [label, value, note]. Short values (numbers) are set large.
def c3_ledger(rows)
  rows.map do |label, value, note|
    big = value.to_s.gsub(/<[^>]+>/, '').size <= 6
    %Q{<div class="lg-row#{big ? ' n' : ''}"><span class="k">#{label}</span><span class="lg-v">#{value}</span>#{note ? %Q{<small>#{note}</small>} : ''}</div>}
  end.join
end

# Sticky bar under the page header for moving between a section's pages (or a page's parts)
def c3_subbar(up, label, items, current = nil)
  links = items.map do |t, hrf, no|
    href = hrf.start_with?('#') ? hrf : up + hrf
    %Q{<a href="#{href}"#{hrf == current ? ' aria-current="page"' : ''}>#{no ? "<i>#{no}</i>" : ''}<span>#{t}</span></a>}
  end.join
  %Q{<nav class="subbar" aria-label="#{label}"><div class="wrap sb-in"><span class="k sb-lab">#{label}</span><div class="sb-links">#{links}</div></div></nav>}
end

C3_ABOUT_PAGES = [['Overview', 'about/'], ['Our story', 'about/history/'], ['Team', 'about/team/'], ['Locations', 'about/locations/'], ['Related links', 'about/related-links/']]

def c3_about_bar(up, current)
  c3_subbar(up, 'About', C3_ABOUT_PAGES, current)
end

def c3_short(s)
  s[:name].sub(' transportation', '').sub('Research &amp; industrial isotopes', 'Isotopes').sub('Foreign spent fuel returns', 'Spent fuel returns').sub('Transport services from Russia', 'From Russia').sub('Specialized equipment', 'Equipment').sub('Licensing &amp; regulatory', 'Licensing').sub('Front-end', 'Front end').sub('Back-end', 'Back end')
end

def c3_services_bar(up, current)
  c3_subbar(up, 'Services', [['Overview', 'services/']] + SERVICES.map { |s| [c3_short(s), "services/#{s[:slug]}/", s[:num]] }, current)
end

def c3_initials(n)
  n.split.map { |w| w[0] }.join
end

def c3_index(up, list = SERVICES)
  list.map do |s|
    %Q{<li class="rv"><a href="#{up}services/#{s[:slug]}/"#{c3_peek_attrs(s)}><span class="no">#{s[:num]}</span><h3>#{s[:name]}</h3><p>#{s[:card]}</p><span class="arrow" aria-hidden="true"></span></a></li>}
  end.join("\n        ")
end

def c3_ed(up, list)
  list.map do |n|
    %Q{<li class="rv"><a href="#{up}news/#{n[:slug]}/"#{c3_news_peek(n)}><span class="d">#{h(n[:date] || 'Interview')}</span><span class="t">#{h(n[:kind])}</span><h3>#{h(n[:title])}</h3><span class="arrow" aria-hidden="true"></span></a></li>}
  end.join("\n        ")
end

def c3_close(up, heading = 'Start a <span class="o">shipment.</span>', service = nil)
  q = service ? "?service=#{service}" : ''
  <<~HTML
  <section class="sec close deep" id="contact">
    <div class="wrap">
      <span class="k acc">#{c3_mk}Contact</span>
      <h2 class="rv" style="margin-top:28px">#{heading}</h2>
      <div class="close-grid">
        <div class="rv"><span class="k">Washington, D.C. office</span><p>#{LOCATION[:address][0, 2].join('<br>')}</p></div>
        <div class="rv" style="--d:.05s"><span class="k">Telephone</span><a href="#{C3_TEL}">#{C3_PHONE}</a></div>
        <div class="rv" style="--d:.1s"><span class="k">Fax</span><p>#{LOCATION[:fax]}</p></div>
        <div class="rv" style="--d:.15s"><span class="k">Getting here</span><p>#{LOCATION[:metro]}</p></div>
      </div>
      <div class="gos rv">#{c3_go("#{up}contact/#{q}", 'Send us a message', 'lg')}#{c3_go('https://www.google.com/maps/search/?api=1&query=1828+L+Street+NW+Washington+DC+20036', 'Directions', 'acc')}</div>
    </div>
  </section>
  HTML
end

# ---------------------------------------------------------------- home
def c3_home(up)
  news = NEWS.first(3)
  firsts = EXPERIENCE[:firsts].map { |f| %Q{<li class="rv">#{f}</li>} }.join
  nodes = h(JSON.generate(C3_NODES))
  <<~HTML
  <section class="hero deep" id="intro" aria-label="Introduction">
    <div class="hero-bg" aria-hidden="true"><img src="#{IMG}/ship-at-sea.jpg" alt="" fetchpriority="high"></div>
    <div class="wrap">
      <div class="hero-grid">
        <div>
          <span class="k rv">#{c3_mk}Edlow International Company · Since 1957</span>
          <h1 class="display rv" style="--d:.05s">All forms of radioactive transport. <span class="soft">Between any two points in the world.</span></h1>
          <p class="lede rv" style="--d:.12s">Transportation management, licensing and regulatory services across the entire nuclear fuel cycle, for more than 100 clients in 50 countries.</p>
          <div class="gos rv" style="--d:.18s">#{c3_go(up + 'services/', 'Our services', 'lg')}#{c3_go(up + 'contact/', 'Start a shipment', 'acc')}</div>
        </div>
        <button class="reel rv" type="button" data-film style="--d:.25s" aria-label="Play the film: a message from Jack Edlow, President, 2 minutes 43 seconds">
          <span class="live"><i></i>Jack Edlow speaking</span>
          <video data-loop="112,127.5" muted playsinline preload="metadata" poster="#{IMG}/jack-edlow-film.jpg" src="#{up}../assets/video/jack-edlow.mp4" aria-hidden="true"></video>
          <span class="reel-cap"><span><b>A message from Jack Edlow</b><span>President · Watch the film · 2:43</span></span><span class="playglyph">#{c3_play_svg}</span></span>
        </button>
      </div>
      <div class="manifest-row">
        <div class="mr rv"><span class="k">Established</span><b>1957</b></div>
        <div class="mr rv" style="--d:.05s"><span class="k">Clients</span><b>100+</b></div>
        <div class="mr rv" style="--d:.1s"><span class="k">Countries</span><b>50</b></div>
        <div class="mr rv" style="--d:.15s"><span class="k">Continents</span><b>6</b></div>
      </div>
    </div>
  </section>

  <section class="sec paper" id="about">
    <div class="wrap split">
      <div><span class="k acc">#{c3_mk}About Edlow</span></div>
      <div>
        <p class="statement rv">#{ABOUT[:paras][0].sub('the “first”', '<em>the “first”</em>')}</p>
        <div class="gos rv" style="margin-top:44px">#{c3_go(up + 'about/', 'About Edlow')}#{c3_go(up + 'about/history/', 'Our story', 'acc')}</div>
      </div>
    </div>
  </section>

  <section class="sec navy" id="services">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}Services</span><div><h2 class="title rv">Transport and information, <span class="soft">across the entire fuel cycle.</span></h2></div></div>
      <div class="pillars">
        <div class="pillar rv"><span class="k">01 · #{SERVICES_OVERVIEW[:transport][0]}</span><h3>#{SERVICES_OVERVIEW[:transport][1]}</h3><p>From uranium ore concentrate to spent fuel and plutonium, and the research and industrial isotopes in between. From rate negotiation to packaging and security.</p></div>
        <div class="pillar rv" style="--d:.06s"><span class="k">02 · #{SERVICES_OVERVIEW[:information][0]}</span><h3>#{SERVICES_OVERVIEW[:information][1]}</h3><p>Regulatory compliance, import and export licensing, legislative analysis and tailored feasibility studies for material procurement and transport strategies.</p></div>
      </div>
      <ul class="index" style="margin-top:90px">
        #{c3_index(up)}
      </ul>
      <div class="gos rv" style="margin-top:40px">#{c3_go(up + 'services/', 'All services')}</div>
    </div>
  </section>

  <section class="sec deep" id="footprint">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}Footprint</span><div><h2 class="title rv">Nearly seven decades, <span class="soft">on every continent.</span></h2><p class="lede rv">Select a place to see what Edlow International did there.</p></div></div>
      <div class="fp-grid">
        <div class="globe-box rv"><canvas id="globe" role="img" aria-label="Globe showing places from Edlow International’s history" data-nodes="#{nodes}"></canvas><div class="globe-cap"><span class="k">Now showing</span><b id="gname">Washington, D.C.</b></div></div>
        <ul class="nodes" id="nodes"></ul>
      </div>
    </div>
  </section>

  <section class="sec paper" id="firsts">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}Experience &amp; Innovation</span><div><h2 class="title rv">Behind the industry’s firsts.</h2><p class="lede rv">#{EXPERIENCE[:intro]}</p></div></div>
      <ol class="mlist cols">#{firsts}</ol>
      <div class="gos rv" style="margin-top:44px">#{c3_go(up + 'experience/', 'Experience &amp; Innovation')}#{c3_go(up + 'experience/#approvals', 'U.S. government approvals', 'acc')}</div>
    </div>
  </section>

  <section class="sec navy" id="leadership">
    <div class="wrap split">
      <button class="still rv" type="button" data-film aria-label="Play the film: Jack Edlow, President">
        <video data-loop="143.5,150" muted playsinline preload="metadata" poster="#{IMG}/jack-edlow-film-2.jpg" src="#{up}../assets/video/jack-edlow.mp4" aria-hidden="true"></video>
        <span class="reel-cap"><span><b>Jack Edlow</b><span>President · 2:43</span></span><span class="playglyph">#{c3_play_svg}</span></span>
      </button>
      <div>
        <span class="k acc">#{c3_mk}Leaders in the industry</span>
        <h2 class="title rv" style="margin:22px 0 26px">Guidance for policy makers, Congress and governments.</h2>
        <p class="lede rv">#{ABOUT[:leadership]}</p>
        <ul class="roles rv" style="margin-top:40px">#{EXPERIENCE[:jack_roles].first(4).map { |r| "<li>#{r}.</li>" }.join}</ul>
        <div class="gos rv" style="margin-top:36px">#{c3_go(up + 'experience/#leaders', 'Leaders in the industry')}</div>
      </div>
    </div>
  </section>

  <section class="sec paper" id="news">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}News &amp; Events</span><div><h2 class="title rv">On the global stage.</h2></div></div>
      <ul class="ed">
        #{c3_ed(up, news)}
      </ul>
      <div class="gos rv" style="margin-top:40px">#{c3_go(up + 'news/', 'All news')}</div>
    </div>
  </section>

  #{c3_close(up)}
  HTML
end

# ---------------------------------------------------------------- about pages
def c3_still(up)
  <<~HTML
  <button class="still rv" type="button" data-film aria-label="Play the film: Jack Edlow, President">
    <video data-loop="143.5,150" muted playsinline preload="metadata" poster="#{IMG}/jack-edlow-film-2.jpg" src="#{up}../assets/video/jack-edlow.mp4" aria-hidden="true"></video>
    <span class="reel-cap"><span><b>Jack Edlow</b><span>President · 2:43</span></span><span class="playglyph">#{c3_play_svg}</span></span>
  </button>
  HTML
end

def c3_about(up)
  roles = EXPERIENCE[:jack_roles].map { |r| "<li>#{r}.</li>" }.join
  aside = c3_ledger([['Established', '1957'], ['Clients', '100+'], ['Countries', '50'], ['Continents', '6']])
  <<~HTML
  #{c3_hero(up, [['Edlow', ''], ['About', nil]], 'About Edlow', 'Unparalleled <span class="soft">since 1957.</span>', ABOUT[:intro], aside: aside)}
  #{c3_about_bar(up, 'about/')}
  <section class="sec paper">
    <div class="wrap split">
      <div><span class="k acc">#{c3_mk}Who we are</span></div>
      <div><p class="statement rv">#{ABOUT[:paras][0].sub('the “first”', '<em>the “first”</em>')}</p><div class="body rv" style="margin-top:36px"><p>#{ABOUT[:paras][1]}</p></div></div>
    </div>
  </section>
  <section class="sec navy">
    <div class="wrap split">
      #{c3_still(up)}
      <div><span class="k acc">#{c3_mk}Leadership</span><h2 class="title rv" style="margin:22px 0 26px">Jack Edlow, <span class="soft">President.</span></h2><p class="lede rv">#{ABOUT[:leadership]}</p><ul class="roles rv" style="margin-top:40px">#{roles}</ul></div>
    </div>
  </section>
  <section class="sec paper">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}More about Edlow</span><div><h2 class="title rv">Our story, our people <span class="soft">and where to find us.</span></h2></div></div>
      <ul class="index next-list">
        <li class="rv"><a href="#{up}about/history/" data-peek="#{IMG}/harbor-sunset.jpg"><span class="no">01</span><h3>Our story</h3><p>How Samuel Edlow went from a Fort Wayne scrapyard to founding Edlow International, in his own words.</p><span class="arrow" aria-hidden="true"></span></a></li>
        <li class="rv"><a href="#{up}about/team/" data-peek="#{IMG}/marilena-40-years.jpg"><span class="no">02</span><h3>Team</h3><p>The Washington, D.C. team and our representatives in Europe, India and South America.</p><span class="arrow" aria-hidden="true"></span></a></li>
        <li class="rv"><a href="#{up}about/locations/" data-peek="#{IMG}/port-cranes-banner.jpg"><span class="no">03</span><h3>Locations</h3><p>#{LOCATION[:address][0]}, in the heart of Washington, D.C.</p><span class="arrow" aria-hidden="true"></span></a></li>
        <li class="rv"><a href="#{up}about/related-links/"><span class="no">04</span><h3>Related links</h3><p>The industry bodies, U.S. agencies and international organizations we work alongside.</p><span class="arrow" aria-hidden="true"></span></a></li>
      </ul>
    </div>
  </section>
  <section class="sec navy">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}Core services</span><div><h2 class="title rv">Seven <span class="soft">specializations.</span></h2></div></div>
      <ul class="index">#{c3_index(up)}</ul>
    </div>
  </section>
  #{c3_close(up)}
  HTML
end

def c3_person(n, t, e, region = nil)
  face = if (p = PORTRAITS[n])
    %Q{<div class="face"><div class="crop" style="--nw:339;--x:#{p[1]};--y:#{p[2]};--w:150;--h:150"><img src="#{IMG}/#{p[0]}" alt="" loading="lazy"></div></div>}
  else
    %Q{<div class="face" aria-hidden="true">#{c3_initials(n)}</div>}
  end
  extra = if e
    %Q{<a href="mailto:#{e}">#{e}</a>}
  elsif region
    %Q{<span class="k">#{region}</span>}
  else
    ''
  end
  %Q{<li class="person rv">#{face}<div class="p-txt"><b>#{n}</b><span>#{h(t)}</span>#{extra}</div></li>}
end

def c3_team(up)
  people = TEAM.map { |n, t, e| c3_person(n, t, e) }.join
  reps = REPRESENTATIVES.map { |n, t, r| c3_person(n, t, nil, r) }.join
  regions = REPRESENTATIVES.map { |r| r[2] }.uniq
  aside = c3_ledger([['Washington, D.C.', format('%02d', TEAM.size), 'People at headquarters'], ['Representatives', format('%02d', REPRESENTATIVES.size), regions.join(' · ')]])
  <<~HTML
  #{c3_hero(up, [['Edlow', ''], ['About', 'about/'], ['Team', nil]], 'Edlow team', 'Meet <span class="soft">our team.</span>', LOCATION[:welcome], aside: aside)}
  #{c3_about_bar(up, 'about/team/')}
  <section class="sec paper">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}Washington, D.C.</span><div><h2 class="title s rv">The Washington team.</h2></div></div>
      <ul class="people dir">#{people}</ul>
      <div class="sec-top" style="margin:110px 0 50px"><span class="k acc">#{c3_mk}International</span><div><h2 class="title s rv">Representatives <span class="soft">abroad.</span></h2></div></div>
      <ul class="people dir">#{reps}</ul>
      <div class="gos rv" style="margin-top:56px">#{c3_go(up + 'contact/', 'Contact the Washington office')}#{c3_go(up + 'about/locations/', 'Locations', 'acc')}</div>
    </div>
  </section>
  #{c3_close(up)}
  HTML
end

def c3_locations(up)
  reps = REPRESENTATIVES.group_by { |_, _, r| r }.map { |r, ps| %Q{<li>#{r}: #{ps.map { |n, t, _| "#{n}, #{t.downcase}" }.join('; ')}</li>} }.join
  aside = c3_ledger([['Local time', c3_clock.sub('<span class="k">Washington, D.C.</span>', '')], ['Office', %Q{<a href="#{C3_TEL}">#{LOCATION[:phone]}</a>}], ['Fax', LOCATION[:fax]], ['Metro', 'Farragut North', 'Red Line']])
  <<~HTML
  #{c3_hero(up, [['Edlow', ''], ['About', 'about/'], ['Locations', nil]], 'Locations', 'In the heart of <span class="soft">Washington, D.C.</span>', LOCATION[:intro], aside: aside)}
  #{c3_about_bar(up, 'about/locations/')}
  <section class="sec paper">
    <div class="wrap split">
      <div>
        <span class="k acc">#{c3_mk}Headquarters</span>
        <p class="addr-big rv">#{LOCATION[:address].join('<br>')}</p>
        <p class="body rv" style="margin-top:18px"><span style="color:var(--mute)">#{LOCATION[:metro]}</span></p>
        <div class="gos rv" style="margin-top:30px">#{c3_go(C3_MAPS, 'Get directions')}#{c3_go(up + 'contact/', 'Contact us', 'acc')}</div>
      </div>
      <div class="body rv">#{LOCATION[:paras].map { |p| "<p>#{p}</p>" }.join}<p>#{LOCATION[:welcome]}</p></div>
    </div>
  </section>
  <section class="sec navy">
    <div class="wrap split">
      <div><span class="k acc">#{c3_mk}International</span><h2 class="title s rv" style="margin-top:22px">Affiliates and <span class="soft">representatives.</span></h2></div>
      <div><ul class="plain rv">#{reps}</ul><div class="gos rv" style="margin-top:30px">#{c3_go(up + 'about/team/', 'Meet the team')}</div></div>
    </div>
  </section>
  #{c3_close(up)}
  HTML
end

def c3_related(up)
  groups = RELATED.map do |g, intro, orgs|
    rows = orgs.map { |n, d, u| %Q{<li><a href="#{u}" target="_blank" rel="noopener"><b>#{n}</b><span>#{d}</span><i aria-hidden="true">↗</i></a></li>} }.join
    %Q{<div class="split rel-group"><div><span class="k acc">#{c3_mk}#{g}</span><p class="body" style="margin-top:20px"><span style="color:var(--mute)">#{intro}</span></p></div><ul class="orgs rv">#{rows}</ul></div>}
  end.join
  aside = c3_ledger(RELATED.map { |g, _, orgs| [g, format('%02d', orgs.size)] })
  <<~HTML
  #{c3_hero(up, [['Edlow', ''], ['About', 'about/'], ['Related links', nil]], 'Related links', 'The organizations <span class="soft">we work alongside.</span>', 'Industry bodies, U.S. government agencies and international organizations that play a role in nuclear transport.', aside: aside)}
  #{c3_about_bar(up, 'about/related-links/')}
  <section class="sec paper"><div class="wrap">#{groups}</div></section>
  #{c3_close(up)}
  HTML
end

def c3_history(up, src)
  paras = src.select { |b| b['t'] == 'p' }.map { |b| b['text'] }
  attribution = paras.find { |p| p.start_with?('– from', '- from') } or raise 'attribution'
  excerpt = paras[3...paras.index(attribution)]
  excerpt[0] = excerpt[0].sub(/\A["“]/, '')
  excerpt[-1] = excerpt[-1].sub(/["”]\z/, '')
  out = []
  excerpt.each_with_index do |p, i|
    if (ch = CHAPTERS.find { |_, _, m| p.include?(m) })
      n = CHAPTERS.index(ch) + 1
      out << '</section>' unless n == 1
      out << %Q{<section class="chapter" id="#{ch[0]}"><span class="k acc ch">Chapter #{format('%02d', n)}</span><h2>#{h(ch[1])}</h2>}
    end
    out << %Q{<p#{i.zero? ? ' class="dropcap"' : ''}>#{h(p)}</p>}
    k = PULLS.keys.find { |m| p.start_with?(m) }
    out << %Q{<blockquote class="pullq">#{h(PULLS[k])}</blockquote>} if k
  end
  out << '</section>'
  toc = CHAPTERS.each_with_index.map { |(id, t, _), i| %Q{<a href="##{id}"><i>#{format('%02d', i + 1)}</i>#{h(t)}</a>} }.join
  miles = MILESTONES.map { |y, t| %Q{<div class="rv"><b>#{y}</b><p>#{h(t)}</p></div>} }.join
  words = excerpt.join(' ').split.size
  <<~HTML
  <div class="progress" aria-hidden="true"><i></i></div>
  #{c3_hero(up, [['Edlow', ''], ['About', 'about/'], ['Our story', nil]], 'Company history', 'From junk batteries <span class="soft">to spent fuel casks.</span>', h(paras[0]), extra: %Q{<div class="miles">#{miles}</div>})}
  #{c3_about_bar(up, 'about/history/')}
  <section class="sec paper">
    <div class="wrap p-layout">
      <aside class="toc" aria-label="Chapters"><span class="k">Chapters</span>#{toc}<span class="k toc-time">#{(words / 230.0).ceil} minute read</span></aside>
      <div>
        <p class="statement rv" style="max-width:30ch;font-size:clamp(24px,2.4vw,36px)">Samuel Edlow, the company’s founder, told the story of its earliest years in his memoir, <em>Reflections of a Lucky Man.</em></p>
        <div class="rule" style="margin:56px 0 64px"></div>
        <div class="prose memoir">#{out.join("\n")}</div>
        <p class="k" style="margin-top:56px;text-transform:none;letter-spacing:.02em">#{h(attribution.sub(/\A[–-]\s*/, ''))}</p>
      </div>
    </div>
  </section>
  #{c3_close(up, 'Nearly seven decades on, <span class="o">still shipping.</span>')}
  HTML
end

# ---------------------------------------------------------------- experience
def c3_experience(up)
  firsts = EXPERIENCE[:firsts].each_with_index.map do |f, i|
    rest = f.sub(/\AThe first /, '')
    %Q{<li class="rv" style="--d:#{format('%.2f', (i % 3) * 0.06)}s"><span class="pn">#{format('%02d', i + 1)}</span><span class="tf">The first</span><span class="tx">#{rest}</span></li>}
  end.join
  approvals = EXPERIENCE[:approvals].map { |t, sub| %Q{<li>#{t}#{sub ? "<ul>#{sub.map { |x| "<li>#{x}</li>" }.join}</ul>" : ''}</li>} }.join
  roles = EXPERIENCE[:jack_roles].map { |r| "<li>#{r}.</li>" }.join
  aside = c3_ledger([['Notable firsts', format('%02d', EXPERIENCE[:firsts].size)], ['Government approvals', format('%02d', EXPERIENCE[:approvals].size)], ['Years of experience', '60+']])
  bar = c3_subbar(up, 'On this page', [['Notable firsts', '#firsts'], ['U.S. government approvals', '#approvals'], ['Leaders in the industry', '#leaders'], ['60 years of experience', '#sixty']])
  <<~HTML
  #{c3_hero(up, [['Edlow', ''], ['Experience &amp; Innovation', nil]], 'Experience &amp; Innovation', 'Experience <span class="soft">and innovation.</span>', EXPERIENCE[:intro], aside: aside)}
  #{bar}
  <section class="sec paper" id="firsts">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}Notable firsts</span><div><h2 class="title rv">Nine <span class="soft">industry firsts.</span></h2><p class="lede rv">Some of the notable firsts in which Edlow International played a significant role.</p></div></div>
      <ol class="placards">#{firsts}</ol>
    </div>
  </section>
  <section class="sec navy" id="approvals">
    <div class="wrap split">
      <div><span class="k acc">#{c3_mk}U.S. government approvals</span><h2 class="title s rv" style="margin-top:22px">Approvals that <span class="soft">set precedents.</span></h2><p class="lede rv" style="margin-top:20px">Edlow International has also been involved in a number of significant U.S. government approvals.</p></div>
      <ul class="plain rv">#{approvals}</ul>
    </div>
  </section>
  <section class="sec paper" id="leaders">
    <div class="wrap split">
      #{c3_still(up)}
      <div><span class="k acc">#{c3_mk}Leaders in the industry</span><h2 class="title s rv" style="margin:22px 0 22px">#{EXPERIENCE[:leaders]}</h2><p class="lede rv">Jack Edlow, President:</p><ul class="roles rv" style="margin-top:28px">#{roles}</ul></div>
    </div>
  </section>
  <section class="sec deep" id="sixty">
    <div class="wrap sixty">
      <p class="big-n rv" aria-hidden="true">60<span>+</span></p>
      <div>
        <span class="k acc">#{c3_mk}60 years of experience</span>
        <p class="statement rv" style="margin-top:24px">More than 60 years behind <em>the Edlow International name.</em></p>
        <div class="body rv" style="margin-top:28px"><p>#{EXPERIENCE[:sixty]}</p></div>
      </div>
    </div>
  </section>
  #{c3_close(up)}
  HTML
end

# ---------------------------------------------------------------- services
def c3_services_overview(up)
  t = SERVICES_OVERVIEW[:transport]; i = SERVICES_OVERVIEW[:information]
  aside = c3_ledger([['Areas', '02', 'Transport and information'], ['Specializations', format('%02d', SERVICES.size)], ['Continents served', '6']])
  <<~HTML
  #{c3_hero(up, [['Edlow', ''], ['Services', nil]], 'Services', 'Transport <span class="soft">and information.</span>', SERVICES_OVERVIEW[:intro], aside: aside)}
  #{c3_services_bar(up, 'services/')}
  <section class="sec paper">
    <div class="wrap">
      <div class="pillars">
        <div class="pillar rv"><span class="k">01 · #{t[0]}</span><h3>#{t[1]}</h3><p>#{t[2]}</p></div>
        <div class="pillar rv" style="--d:.06s"><span class="k">02 · #{i[0]}</span><h3>#{i[1]}</h3><p>#{i[2]}</p><p>#{i[3]}</p></div>
      </div>
    </div>
  </section>
  <section class="sec navy">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}Specializations</span><div><h2 class="title rv">The full spectrum <span class="soft">of the nuclear transport lifecycle.</span></h2></div></div>
      <ul class="index">#{c3_index(up)}</ul>
    </div>
  </section>
  #{c3_close(up)}
  HTML
end

def c3_service(up, s)
  media = if s[:photo]
    p = s[:photo]
    %Q{<figure class="bleed rv" style="--d:.15s">#{crop(p)}<figcaption><span class="k">#{p[:cap]}</span><span class="k">Service #{s[:num]} of 0#{SERVICES.size}</span></figcaption></figure>}
  else
    %Q{<div class="rv" style="--d:.15s"><span class="k">Rules we keep shipments compliant with</span><ul class="plain" style="margin-top:18px">#{s[:regs].map { |a, b| "<li><span><b style=\"font-weight:500\">#{a}</b> · #{b}</span></li>" }.join}</ul></div>}
  end
  facts = s[:facts].each_with_index.map { |(b, t), i| %Q{<div class="rv" style="--d:#{format('%.2f', i * 0.05)}s"><span class="k">0#{i + 1}</span><b>#{b}</b><p>#{t}</p></div>} }.join
  dos = s[:do].map { |d| %Q{<li class="rv">#{d}</li>} }.join
  issues = s[:issues].each_with_index.map { |(hh, p), i| %Q{<details#{i.zero? ? ' open' : ''}><summary><span class="no">#{format('%02d', i + 1)}</span><h3>#{hh}</h3><span class="pm" aria-hidden="true"></span></summary><div class="ans"><p>#{p}</p></div></details>} }.join
  idx = SERVICES.index(s)
  prv = SERVICES[idx - 1]
  nxt = SERVICES[(idx + 1) % SERVICES.size]
  heading = s[:cta].sub('<em class="s">', '<span class="o">').sub('</em>', '</span>')
  <<~HTML
  <section class="p-hero deep">
    <div class="wrap">
      <nav class="crumbs" aria-label="Breadcrumb"><a href="#{up}">Edlow</a><span>/</span><a href="#{up}services/">Services</a><span>/</span><span aria-current="page">#{s[:name]}</span></nav>
      <div class="p-hero-grid">
        <div>
          <span class="k acc">#{c3_mk}Service #{s[:num]} · #{s[:eyebrow]}</span>
          <h1 class="display rv" style="margin-top:22px">#{s[:title].sub('<em class="s">', '<span class="soft">').sub('</em>', '</span>')}</h1>
          <p class="lede rv" style="--d:.08s">#{s[:lede]}</p>
          <div class="gos rv" style="--d:.14s">#{c3_go("#{up}contact/?service=#{s[:key]}", 'Plan a shipment', 'lg')}#{c3_go(C3_TEL, 'Call ' + C3_PHONE, 'acc')}</div>
        </div>
        #{media}
      </div>
      <div class="facts">#{facts}</div>
    </div>
  </section>
  #{c3_services_bar(up, "services/#{s[:slug]}/")}
  <section class="sec paper" id="experience">
    <div class="wrap split">
      <div><span class="k acc">#{c3_mk}Experience</span><h2 class="title s rv" style="margin-top:22px">#{s[:exp_h]}</h2></div>
      <div><p class="statement rv" style="font-size:clamp(24px,2.3vw,34px);max-width:34ch">#{s[:exp_big]}</p><div class="body rv" style="margin-top:30px"><p>#{s[:exp_p]}</p></div></div>
    </div>
  </section>
  <section class="sec navy" id="what-we-do">
    <div class="wrap split">
      <div><span class="k acc">#{c3_mk}What we handle</span><h2 class="title s rv" style="margin-top:22px">#{s[:do_h]}</h2></div>
      <ol class="mlist">#{dos}</ol>
    </div>
  </section>
  <section class="sec paper" id="specialized">
    <div class="wrap split">
      <div><span class="k acc">#{c3_mk}Specialized issues</span><h2 class="title s rv" style="margin-top:22px">The details <span class="soft">that matter.</span></h2></div>
      <div class="acc-list rv">#{issues}</div>
    </div>
  </section>
  <section class="sec navy proof-sec">
    <div class="wrap split">
      <div><span class="k acc">#{c3_mk}#{s[:proof][0]}</span></div>
      <p class="pull rv">#{s[:proof][1]}#{s[:proof][2] ? "<small>#{s[:proof][2]}</small>" : ''}</p>
    </div>
  </section>
  #{c3_close(up, heading, s[:key])}
  <nav class="pager paper" aria-label="More services">
    <div class="wrap pager-in">
      <a class="pg prev" href="#{up}services/#{prv[:slug]}/"><span class="k">← Previous · #{prv[:num]}</span><b>#{prv[:name]}</b></a>
      <a class="pg all" href="#{up}services/"><span class="k">All services</span><b>Overview</b></a>
      <a class="pg next" href="#{up}services/#{nxt[:slug]}/"><span class="k">Next · #{nxt[:num]} →</span><b>#{nxt[:name]}</b></a>
    </div>
  </nav>
  HTML
end

# ---------------------------------------------------------------- news
def c3_meta(n)
  [n[:kind], n[:date], n[:place]].compact.map { |x| h(x) }.join(' · ')
end

def c3_news_index(up)
  lead, *rest = NEWS
  featured = rest.select { |n| n[:image] || n[:video] }.first(1)
  others = rest - featured
  quote = lead[:card_quote] ? %Q{<blockquote>#{h(lead[:card_quote][0])}<cite>#{h(lead[:card_quote][1])}</cite></blockquote>} : ''
  side = featured.map do |n|
    img = n[:video] ? yt_thumb(n[:video]) : n[:image]
    play = n[:video] ? %Q{<span class="playglyph">#{c3_play_svg}</span>} : ''
    %Q{<a class="fs rv" href="#{up}news/#{n[:slug]}/"><span class="fs-img#{n[:image_contain] ? ' contain' : ''}"><img src="#{img}" alt="" loading="lazy">#{play}</span><span class="k">#{c3_meta(n)}</span><h3>#{h(n[:title])}</h3></a>}
  end.join
  aside = c3_ledger([['Stories', format('%02d', NEWS.size)], ['Latest', h(lead[:date] || lead[:kind]), h(lead[:place])]])
  <<~HTML
  #{c3_hero(up, [['Edlow', ''], ['News &amp; Events', nil]], 'News &amp; Events', 'On the <span class="soft">global stage.</span>', 'Keynotes, conferences, industry work and the people behind Edlow International.', aside: aside)}
  <section class="sec paper">
    <div class="wrap">
      <div class="news-lead">
        <a class="lead rv" href="#{up}news/#{lead[:slug]}/">
          <span class="k acc">Latest · #{c3_meta(lead)}</span>
          <h2>#{h(lead[:title])}</h2>
          <p>#{h(lead[:summary])}</p>
          #{quote}
          <span class="go">Read the story <span class="ln"></span></span>
        </a>
        <div class="lead-side">#{side}</div>
      </div>
      <div class="sec-top" style="margin:clamp(90px,9vw,140px) 0 40px"><span class="k acc">#{c3_mk}More news</span><div><h2 class="title s rv">People and <span class="soft">industry work.</span></h2></div></div>
      <ul class="ed">#{c3_ed(up, others)}</ul>
    </div>
  </section>
  #{c3_close(up)}
  HTML
end

def c3_article(up, n, src)
  fig = if n[:video]
    %Q{<figure class="a-figure rv"><div class="yt" data-yt="#{n[:video]}"><img src="#{yt_thumb(n[:video])}" alt=""><span class="playglyph">#{c3_play_svg(22)}</span></div><figcaption class="k">Jack Edlow on the Nuclear Cast, recorded at the N2TE conference in Brazil. Plays from YouTube.</figcaption></figure>}
  elsif n[:image]
    %Q{<figure class="a-figure rv"><img class="#{n[:image_contain] ? 'contain' : ''}" src="#{n[:image]}" alt="#{h(n[:image_alt])}"></figure>}
  else
    ''
  end
  source = n[:source] ? %Q{<p>Source: <a href="#{n[:source][1]}" target="_blank" rel="noopener">#{h(n[:source][0])} ↗</a></p>} : ''
  body = news_blocks(n, src)
  mins = [(body.gsub(/<[^>]+>/, ' ').split.size / 230.0).ceil, 1].max
  rows = [['Type', h(n[:kind])]]
  rows << ['Date', h(n[:date])] if n[:date]
  rows << ['Place', h(n[:place])] if n[:place]
  rows << ['Reading time', "#{mins} min"]
  idx = NEWS.index(n)
  nxt = NEWS[(idx + 1) % NEWS.size]
  <<~HTML
  <div class="progress" aria-hidden="true"><i></i></div>
  #{c3_hero(up, [['Edlow', ''], ['News &amp; Events', 'news/'], [h(n[:kind]), nil]], 'News &amp; Events · ' + h(n[:kind]), h(n[:title]), h(n[:summary]), aside: c3_ledger(rows), cls: 'article-hero')}
  <section class="sec paper" style="padding-top:80px">
    <div class="wrap narrow">
      #{fig}
      <div class="prose rv">#{body}#{source}</div>
      <div class="gos" style="margin-top:40px">#{c3_go(up + 'news/', 'All news')}</div>
    </div>
  </section>
  <nav class="pager paper next-story" aria-label="Next story">
    <div class="wrap pager-in">
      <a class="pg next wide" href="#{up}news/#{nxt[:slug]}/"><span class="k">Next story · #{c3_meta(nxt)} →</span><b>#{h(nxt[:title])}</b></a>
    </div>
  </nav>
  <section class="sec navy">
    <div class="wrap">
      <div class="sec-top"><span class="k acc">#{c3_mk}More news</span><div><h2 class="title s rv">Keep <span class="soft">reading.</span></h2></div></div>
      <ul class="ed">#{c3_ed(up, (NEWS - [n, nxt]).first(3))}</ul>
    </div>
  </section>
  HTML
end

# ---------------------------------------------------------------- contact
def c3_contact(up)
  opts = SERVICES.map { |s| %Q{<option data-k="#{s[:key]}">#{s[:name]}</option>} }.join
  aside = c3_ledger([['Telephone', %Q{<a href="#{C3_TEL}">#{C3_PHONE}</a>}], ['Fax', LOCATION[:fax]], ['Local time', c3_clock.sub('<span class="k">Washington, D.C.</span>', '')]])
  <<~HTML
  #{c3_hero(up, [['Edlow', ''], ['Contact', nil]], 'Contact', 'Start a <span class="soft">shipment.</span>', 'Tell us what needs to move, and where. Our Washington, D.C. office will be in touch.', aside: aside)}
  <section class="sec paper">
    <div class="wrap split">
      <div>
        <span class="k acc">#{c3_mk}Washington, D.C. office</span>
        <p class="addr-big rv">#{LOCATION[:address].join('<br>')}</p>
        <p class="body rv" style="margin-top:18px"><span style="color:var(--mute)">#{LOCATION[:metro]}</span></p>
        <div class="gos rv" style="margin-top:30px">#{c3_go(C3_MAPS, 'Get directions')}#{c3_go(up + 'about/team/', 'Our team', 'acc')}</div>
      </div>
      <form class="form rv" id="form" novalidate>
        <div class="fld"><label for="fn">First name *</label><input id="fn" name="first" required autocomplete="given-name"></div>
        <div class="fld"><label for="ln">Last name *</label><input id="ln" name="last" required autocomplete="family-name"></div>
        <div class="fld"><label for="ti">Title</label><input id="ti" name="title" autocomplete="organization-title"></div>
        <div class="fld"><label for="co">Company</label><input id="co" name="company" autocomplete="organization"></div>
        <div class="fld"><label for="em">Email *</label><input id="em" name="email" type="email" required autocomplete="email"></div>
        <div class="fld"><label for="ph">Phone</label><input id="ph" name="phone" type="tel" autocomplete="tel"></div>
        <div class="fld full"><label for="sv">Service</label><select id="sv" name="service"><option>General inquiry</option>#{opts}</select></div>
        <div class="fld full"><label for="ms">Comments</label><textarea id="ms" name="comments" rows="5"></textarea></div>
        <details class="more-fields"><summary>+ Add mailing address</summary>
          <div class="form">
            <div class="fld full"><label for="ad">Address</label><input id="ad" name="address" autocomplete="street-address"></div>
            <div class="fld"><label for="ci">City</label><input id="ci" name="city" autocomplete="address-level2"></div>
            <div class="fld"><label for="stt">State or region</label><input id="stt" name="state" autocomplete="address-level1"></div>
            <div class="fld"><label for="zp">ZIP or postal code</label><input id="zp" name="zip" autocomplete="postal-code"></div>
            <div class="fld"><label for="cn">Country</label><input id="cn" name="country" autocomplete="country-name"></div>
            <div class="fld"><label for="fx">Fax</label><input id="fx" name="fax" type="tel"></div>
          </div>
        </details>
        <div class="form-end"><span class="k">* Required</span><button class="go lg" type="submit">Send message <span class="ln"></span></button></div>
        <div class="sent" role="status"><span class="k acc">Message received</span><b>Thank you.</b><p>Our Washington, D.C. office will be in touch shortly.</p></div>
      </form>
    </div>
  </section>
  HTML
end

# ---------------------------------------------------------------- build
def build_c3_site
  news_src = JSON.parse(File.read(File.join(ROOT, 'content', 'news-source.json'), encoding: 'UTF-8'))
  hist = JSON.parse(File.read(File.join(ROOT, 'content', 'history-source.json'), encoding: 'UTF-8'))['company-history']
  og = "#{IMG}/ship-at-sea.jpg"
  C3_VARIANTS.each do |v|
    base = File.join(ROOT, v[:dir])
    t = ->(x) { "#{x} | Edlow International" }
    write(File.join(base, 'index.html'), c3_layout(v, up: '', title: 'Edlow International Company | All forms of radioactive transport', desc: 'Nuclear transportation, licensing and regulatory services across the fuel cycle since 1957.', image: og, body: c3_home(''), film: true, route: [%w[intro Intro], %w[about About], %w[services Services], %w[footprint Footprint], %w[firsts Firsts], %w[leadership Leadership], %w[news News], %w[contact Contact]]), nil, '')
    write(File.join(base, 'about', 'index.html'), c3_layout(v, up: '../', title: t.call('About Edlow'), desc: ABOUT[:intro], image: og, active: 'about', body: c3_about('../'), film: true), nil, '')
    write(File.join(base, 'about', 'history', 'index.html'), c3_layout(v, up: '../../', title: t.call('Our story'), desc: 'How Samuel Edlow went from a Fort Wayne scrapyard to founding Edlow International, in his own words.', image: "#{IMG}/harbor-sunset.jpg", active: 'about', body: c3_history('../../', hist)), nil, '')
    write(File.join(base, 'about', 'team', 'index.html'), c3_layout(v, up: '../../', title: t.call('Edlow team'), desc: LOCATION[:welcome], image: og, active: 'about', body: c3_team('../../')), nil, '')
    write(File.join(base, 'about', 'locations', 'index.html'), c3_layout(v, up: '../../', title: t.call('Locations'), desc: LOCATION[:intro], image: og, active: 'about', body: c3_locations('../../')), nil, '')
    write(File.join(base, 'about', 'related-links', 'index.html'), c3_layout(v, up: '../../', title: t.call('Related links'), desc: 'Industry bodies, U.S. government agencies and international organizations in nuclear transport.', image: og, active: 'about', body: c3_related('../../')), nil, '')
    write(File.join(base, 'experience', 'index.html'), c3_layout(v, up: '../', title: t.call('Experience & Innovation'), desc: EXPERIENCE[:intro], image: og, active: 'experience', body: c3_experience('../'), film: true), nil, '')
    write(File.join(base, 'services', 'index.html'), c3_layout(v, up: '../', title: t.call('Services'), desc: SERVICES_OVERVIEW[:intro], image: og, active: 'services', body: c3_services_overview('../')), nil, '')
    SERVICES.each do |s|
      write(File.join(base, 'services', s[:slug], 'index.html'), c3_layout(v, up: '../../', title: t.call(strip_tags(s[:name])), desc: s[:lede], image: s[:photo] ? s[:photo][:src] : og, active: 'services', svc: s[:key], body: c3_service('../../', s), route: [['experience', 'Experience'], ['what-we-do', 'What we handle'], ['specialized', 'Specialized issues'], ['contact', 'Contact']]), nil, '')
    end
    write(File.join(base, 'news', 'index.html'), c3_layout(v, up: '../', title: t.call('News & Events'), desc: 'Keynotes, conferences, industry work and the people behind Edlow International.', image: "#{IMG}/patram-2025.jpg", active: 'news', body: c3_news_index('../')), nil, '')
    NEWS.each do |n|
      write(File.join(base, 'news', n[:slug], 'index.html'), c3_layout(v, up: '../../', title: t.call(n[:title]), desc: n[:summary], image: n[:video] ? yt_thumb(n[:video]) : (n[:image] || og), active: 'news', body: c3_article('../../', n, news_src[n[:src]])), nil, '')
    end
    write(File.join(base, 'contact', 'index.html'), c3_layout(v, up: '../', title: t.call('Contact'), desc: 'Contact Edlow International’s Washington, D.C. office.', image: og, active: 'contact', body: c3_contact('../')), nil, '')
  end
end
