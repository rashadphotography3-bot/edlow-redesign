# encoding: utf-8
# Builds every page except the homepage:
#   services/<slug>/   from tools/data/services.rb
#   news/ and news/<slug>/   from content/news-source.json + NEWS below
#   history/   from content/history-source.json + HISTORY below
# All text comes from edlow.com. Run from the repository folder:  ruby tools/build.rb
# (Works with the Ruby that ships with macOS, 2.6.)

require 'fileutils'
require 'json'
require 'cgi'

ROOT = File.expand_path('..', __dir__)
IMG = '@@IMG@@' # placeholder for assets/img, resolved for each page by write()
# The site's public address. Update this when the site moves to edlow.com.
SITE = 'https://rashadphotography3-bot.github.io/edlow-redesign/'
YT_THUMBS = { '1pXMDlvF22c' => 'nuclear-cast-interview.jpg' }
require_relative 'data/services'

LOGO = '<svg viewBox="0 0 38 36" fill="currentColor" aria-hidden="true"><path d="M0 2.5h27V0l11 6-11 6V9.5H0z"/><path d="M0 14.5h27V12l11 6-11 6v-2.5H0z"/><path d="M0 26.5h27V24l11 6-11 6v-2.5H0z"/></svg>'
FAVICON = "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 38 36' fill='%230e2240'%3E%3Cpath d='M0 2.5h27V0l11 6-11 6V9.5H0z'/%3E%3Cpath d='M0 14.5h27V12l11 6-11 6v-2.5H0z'/%3E%3Cpath d='M0 26.5h27V24l11 6-11 6v-2.5H0z'/%3E%3C/svg%3E"
THEME_JS = "<script>(()=>{const d=document.documentElement,ok=['midnight','edlow','daylight'];let t=new URLSearchParams(location.search).get('style');if(!ok.includes(t)){try{t=localStorage.getItem('edlow-style')}catch(e){}}d.dataset.theme=ok.includes(t)?t:'midnight';try{localStorage.setItem('edlow-style',d.dataset.theme)}catch(e){}d.classList.add('js')})()</script>"

# ---------------------------------------------------------------- News
# Curated details for each article. `quote`: paragraph indexes to show as a quotation.
# `list`: paragraph index ranges to show as a bulleted list. `drop`: paragraphs to leave out.
NEWS = [
  { src: 'jack-edlow-delivers-keynote-address-nuclear-energy-agencys-bridging-law-and-technology-workshop',
    slug: 'jack-edlow-keynote-nea-stockholm', kind: 'Keynote', date: 'December 2025', iso: '2025-12-24', place: 'Stockholm, Sweden',
    title: 'Jack Edlow delivers the keynote at the Nuclear Energy Agency’s Bridging Law and Technology Workshop',
    summary: 'Jack Edlow spoke on the legal and regulatory implications for the nuclear industry and possible solutions, and on aligning legal structures with how operations actually work.',
    card_quote: ["“Your clear framing of the strategic context… provided an excellent foundation.”", "William Magwood IV, Director General, OECD Nuclear Energy Agency"],
    quote: [4], drop: [6] },
  { src: 'challenges-transporting-radioactive-material',
    slug: 'jack-edlow-nuclear-cast-interview', kind: 'Interview', date: nil, iso: nil, place: 'N2TE conference, Brazil',
    title: 'Challenges of transporting radioactive material: Jack Edlow on the Nuclear Cast',
    summary: 'In a conversation recorded at the N2TE conference in Brazil, Jack Edlow discusses the complexities of moving radioactive material worldwide and the future of nuclear energy.',
    video: '1pXMDlvF22c', drop_matching: /youtube\.com/ },
  { src: 'edlow-international-participates-2025-patram-conference-san-antonio-texas',
    slug: 'patram-2025-san-antonio', kind: 'Conference', date: 'August 2025', iso: '2025-08-18', place: 'San Antonio, Texas',
    title: 'Edlow International at PATRAM 2025, the leading global forum on packaging and transporting radioactive materials',
    summary: 'Edlow International took part in PATRAM 2025, which brings together regulators, industry, government and researchers to discuss the packaging and transport of radioactive materials.',
    image: "#{IMG}/patram-2025.jpg", image_alt: 'Attendees seated at tables at the 2025 PATRAM Conference in San Antonio, Texas',
    list: [[5, 7]] },
  { src: 'making-waves-edlow-international-current-intern-elliot-irwin-also-champion-swimmer',
    slug: 'intern-elliott-irwin-champion-swimmer', kind: 'People', date: 'March 2025', iso: '2025-03-01', place: nil,
    title: 'Making waves at Edlow International: intern Elliott Irwin is also a champion swimmer',
    summary: 'Intern Elliott Irwin set a National Championship record in the 50 butterfly at the National Invitational Championships.',
    image: "#{IMG}/elliott-irwin.jpg", image_alt: 'Elliott Irwin', image_contain: true,
    extra: [
      { t: 'p', text: 'In the overall point tally he was also ranked first, by one point, as the competition’s high point scorer.' },
      { t: 'h3', text: 'Times and places' },
      { t: 'ul', items: ['50 freestyle: 2nd place, 19.50', '100 freestyle: 2nd place, 43.04', '50 butterfly: 1st place, 20.38', '100 butterfly: 2nd place, 46.19'] },
      { t: 'p', text: 'Congratulations, Elliott!' }
    ],
    source: ['SwimSwam’s report on the record', 'https://swimswam.com/2025-nic-akron-sweeps-opening-day-womens-relays-4-meet-records-fall/'] },
  { src: 'celebrating-40-years-dedication-marilena-conde-edlow-international-company',
    slug: 'marilena-conde-40-years', kind: 'People', date: 'February 2025', iso: '2025-02-01', place: nil,
    title: 'Celebrating 40 years of dedication with Marilena Conde',
    summary: 'Marilena Conde joined Edlow International in 1985. We gathered to celebrate her 40 years of exceptional service.',
    image: "#{IMG}/marilena-40-years.jpg", image_alt: 'The Edlow International team at Marilena Conde’s 40th anniversary dinner' },
  { src: 'vice-president-operations-franchone-oshinowo-leads-transportation-planning-and-implementation-w',
    slug: 'franchone-oshinowo-nei-working-group', kind: 'Industry', date: 'August 2020', iso: '2020-08-01', place: nil,
    title: 'Franchone Oshinowo leads the Transportation Planning and Implementation working group',
    summary: 'Our Vice President of Operations leads a working group within the Nuclear Energy Institute’s Used Fuel Transportation and Consolidated Interim Storage Task Force.' },
  { src: 'coo-russell-neely-finishes-second-term-civil-nuclear-trade-advisory-committee-cintac',
    slug: 'russell-neely-cintac', kind: 'Industry', date: nil, iso: nil, place: nil,
    title: 'COO Russell Neely finishes his second term on the Civil Nuclear Trade Advisory Committee (CINTAC)',
    summary: 'Russell Neely has completed a second term on CINTAC, following three terms served by company president Jack Edlow.' }
]

# ---------------------------------------------------------------- History
# Chapter headings are editorial navigation added for the web; the text itself is Samuel Edlow's.
CHAPTERS = [
  ['fort-wayne', 'Fort Wayne and the battery-lead business', 'Although my father'],
  ['columbus', 'Columbus and the atomic age', 'At the Indianapolis smelter'],
  ['casting', 'Casting lead for the nuclear industry', 'Before long I expanded my business'],
  ['chicago', 'A chance meeting in Chicago', 'The lead-casting method that I had developed'],
  ['rules', 'Writing the rules of nuclear shipping', 'I talked it over with Frances. She listened'],
  ['casks', 'The first spent-fuel casks', 'Along came the Atoms-for-Peace Conference'],
  ['luck', 'Independence, integrity and ice cream', 'always been fascinated'],
  ['hundred-ton', 'The 100-ton cask', 'In the end, however, I stopped manufacturing'],
  ['washington', 'Washington and Edlow International', 'Meanwhile, I continued my nuclear shipping']
]
PULLS = {
  'What makes a nuclear shipment unique?' => 'Nuclear materials are the only items that encompass all three of these qualities, therefore shipping nuclear materials requires special expertise.',
  'Beginning with a three-room office' => 'The secret of our success was to start small and to grow conservatively, always financing expansion from profits, not from borrowing.'
}
MILESTONES = [
  ['1954', 'Samuel Edlow moves to Columbus, Ohio, and founds Edlow Lead Company to supply the AEC’s new uranium-enrichment plant.'],
  ['1956', 'At a nuclear trade fair in Chicago, he meets Myron Kratzer of the Atomic Energy Commission and begins helping write the rules for commercial nuclear shipping.'],
  ['1958', 'At the Atoms for Peace conference in Geneva, conversations lead to his first order for a spent-fuel shipping cask, for AB Atomenergi of Sweden.'],
  ['1962', 'He takes on Westinghouse’s order for a 100-ton spent-fuel cask, then turns to arranging transport and supplying uranium.'],
  ['1969', 'The family moves to Washington, D.C., and founds Edlow International Company, with Jack Edlow as his assistant.'],
  ['Today', 'From 1828 L Street NW, Edlow International serves more than 100 clients in 50 countries.']
]

# ---------------------------------------------------------------- helpers
def h(s)
  CGI.escapeHTML(s.to_s)
end

def icon(key, size = 24)
  %Q{<svg width="#{size}" height="#{size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" aria-hidden="true">#{ICONS[key]}</svg>}
end

def strip_tags(s)
  s.gsub(/<[^>]+>/, '').gsub('&amp;', '&')
end

def crop(p)
  %Q{<div class="crop" style="--nw:#{p[:nw]};--x:#{p[:x]};--y:#{p[:y]};--w:#{p[:w]};--h:#{p[:h]}"><img src="#{p[:src]}" alt="#{p[:alt]}"></div>}
end

def yt_thumb(id)
  # Preview images are stored locally, named in YT_THUMBS (YouTube id => file in assets/img)
  "#{IMG}/#{YT_THUMBS.fetch(id)}"
end

# One layout for every generated page.
# up: path back to the site root. active: which nav item to mark. contact: ?service= value.
def layout(up:, title:, desc:, image:, active:, body:, contact: nil, body_class: '')
  q = contact ? "?service=#{contact}" : ''
  nav = [['About', '#about', 'about'], ['Fuel cycle', '#cycle', 'cycle'], ['Services', '#services', 'services'],
         ['Experience', '#firsts', 'experience'], ['Team', '#team', 'team'], ['News', 'news/', 'news']]
  links = nav.map do |label, href, key|
    on = key == active ? ' class="on" aria-current="true"' : ''
    %Q{<li><a href="#{up}#{href}"#{on}>#{label}</a></li>}
  end.join("\n      ")
  foot_svcs = SERVICES.map { |o| %Q{<li><a href="#{up}services/#{o[:slug]}/">#{o[:name]}</a></li>} }.join
  <<~HTML
  <!DOCTYPE html>
  <html lang="en">
  <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
  <title>#{h(title)} | Edlow International Company</title>
  <meta name="description" content="#{h(desc)}">
  <meta name="theme-color" content="#060d1a">
  <meta name="robots" content="noindex, nofollow">
  <link rel="icon" href="#{FAVICON}">
  <meta property="og:type" content="website">
  <meta property="og:title" content="#{h(title)} | Edlow International">
  <meta property="og:description" content="#{h(desc)}">
  <meta property="og:image" content="#{image}">
  <!--FONTS-->
  #{THEME_JS}
  <link rel="stylesheet" href="#{up}assets/site.css">
  </head>
  <body class="#{body_class}">
  <a class="skip" href="#main">Skip to content</a>

  <header id="hdr">
    <div class="wrap nav">
      <a href="#{up}" class="logo" aria-label="Edlow International, home">
        #{LOGO}
        <div><b>Edlow International</b><small>Since 1957</small></div>
      </a>
      <nav aria-label="Primary"><ul class="links">
        #{links}
      </ul></nav>
      <a href="#{up}#{q}#contact" class="btn btn-ink">Contact us <span class="arr">→</span></a>
      <button class="burger" id="burger" aria-label="Open menu" aria-expanded="false" aria-controls="sheet"><i></i><i></i></button>
    </div>
  </header>

  <div class="sheet" id="sheet" aria-hidden="true">
    <ul>
      <li><a href="#{up}">Home</a></li>
      <li><a href="#{up}#services">Services</a></li>
      <li><a href="#{up}history/">Our story</a></li>
      <li><a href="#{up}news/">News</a></li>
      <li><a href="#{up}#{q}#contact">Contact</a></li>
    </ul>
    <p>1828 L Street NW, Suite 404, Washington, DC 20036<br>+1 202-483-4959</p>
  </div>

  <main id="main">
  #{body}
  </main>

  <footer>
    <div class="wrap">
      <div class="foot-grid">
        <div>
          <a href="#{up}" class="logo">#{LOGO}<div><b>Edlow International</b><small>Since 1957</small></div></a>
          <p style="max-width:320px">Nuclear transportation, licensing and fuel cycle consulting, from Washington, D.C. to the world.</p>
        </div>
        <div><h4>Company</h4><ul><li><a href="#{up}#about">About</a></li><li><a href="#{up}history/">Our story</a></li><li><a href="#{up}#team">Team</a></li><li><a href="#{up}news/">News &amp; events</a></li></ul></div>
        <div><h4>Services</h4><ul>#{foot_svcs}</ul></div>
        <div><h4>Contact</h4><ul><li>1828 L Street NW, Suite 404</li><li>Washington, DC 20036</li><li><a href="tel:+12024834959">+1 202-483-4959</a></li><li><a href="mailto:mconde@edlow.com">mconde@edlow.com</a></li></ul></div>
      </div>
      <div class="word" aria-hidden="true">Edlow</div>
      <div class="foot-bottom"><span>© 2026 Edlow International Company</span><span>Washington, D.C., USA</span></div>
    </div>
  </footer>

  <!--STYLER-->

  <script src="#{up}assets/site.js"></script>
  </body>
  </html>
  HTML
end

def contact_band(up, heading, service = nil)
  q = service ? "?service=#{service}" : ''
  <<~HTML
  <section class="svc-cta grain" id="talk">
    <div class="wrap cta-grid">
      <div>
        <p class="eyebrow rv">Talk to us</p>
        <h2 class="rv" style="--d:.06s">#{heading}</h2>
        <p class="lede rv" style="--d:.12s">Tell us what you need to move, and where. Our Washington, D.C. team will come back to you with a plan.</p>
      </div>
      <div class="rv" style="--d:.12s">
        <div class="cta-person">
          <div class="avatar ph"><div class="crop" style="--nw:339;--x:129;--y:5;--w:150;--h:150"><img src="#{IMG}/marilena-conde.png" alt="Marilena Conde" loading="lazy"></div></div>
          <div><b>Marilena Conde</b><span>Vice President, Business Logistics &amp; Air Transport</span><a href="tel:+12024834959">+1 202-483-4959</a><a href="mailto:mconde@edlow.com">mconde@edlow.com</a></div>
        </div>
        <div class="cta-actions">
          <a href="#{up}#{q}#contact" class="btn btn-gold">Send us a message <span class="arr">→</span></a>
          <a href="#{up}#services" class="btn btn-line">All services</a>
        </div>
      </div>
    </div>
  </section>
  HTML
end

# ---------------------------------------------------------------- services
def service_body(s, up)
  media = if s[:photo]
    %Q{<figure class="svc-photo rv" style="--d:.3s">#{crop(s[:photo])}<figcaption><span class="live"></span>#{s[:photo][:cap]}</figcaption></figure>}
  else
    regs = s[:regs].map { |a, b| "<li><b>#{a}</b>#{b}</li>" }.join
    %Q{<div class="reg-card rv" style="--d:.3s"><span class="k">Rules we keep shipments compliant with</span><ul>#{regs}</ul></div>}
  end
  facts = s[:facts].map.with_index { |(b, t), i| %Q{<div class="fact rv" style="--d:#{format('%.2f', 0.06 * i)}s"><b>#{b}</b><span>#{t}</span></div>} }.join("\n      ")
  dos = s[:do].map { |d| "<li>#{d}</li>" }.join("\n          ")
  issues = s[:issues].map { |hh, p| %Q{<article class="issue rv"><div><h3>#{hh}</h3><p>#{p}</p></div></article>} }.join("\n          ")
  proof_small = s[:proof][2] ? "<small>#{s[:proof][2]}</small>" : ''
  others = SERVICES.reject { |o| o[:key] == s[:key] }.map.with_index do |o, i|
    %Q{<a class="card rv" style="--d:#{format('%.2f', 0.05 * (i % 3))}s" href="#{up}services/#{o[:slug]}/"><span class="n">#{o[:num]}</span><div class="ico">#{icon(o[:key])}</div><h3>#{o[:name]}</h3><p>#{o[:card]}</p><span class="go">Learn more <i>→</i></span></a>}
  end.join("\n    ")
  <<~HTML
  <section class="svc-hero dark grain">
    <div class="wrap">
      <nav class="crumbs rv" aria-label="Breadcrumb"><a href="#{up}">Home</a><i>/</i><a href="#{up}#services">Services</a><i>/</i><span aria-current="page">#{s[:name]}</span></nav>
      <div class="svc-hero-grid">
        <div>
          <p class="eyebrow rv">Service #{s[:num]} · #{s[:eyebrow]}</p>
          <h1 class="rv" style="--d:.06s">#{s[:title]}</h1>
          <p class="lede rv" style="--d:.12s">#{s[:lede]}</p>
          <div class="ctas rv" style="--d:.18s">
            <a href="#{up}?service=#{s[:key]}#contact" class="btn btn-gold">Plan a shipment <span class="arr">→</span></a>
            <a href="tel:+12024834959" class="btn btn-line">Call +1 202-483-4959</a>
          </div>
        </div>
        #{media}
      </div>
      <div class="facts">
      #{facts}
      </div>
    </div>
  </section>

  <section class="svc-body">
    <div class="wrap svc-layout">
      <aside class="toc" aria-label="On this page">
        <p>On this page</p>
        <a href="#experience">Experience</a>
        <a href="#what-we-do">What we handle</a>
        <a href="#specialized">Specialized issues</a>
        <a href="#talk">Talk to us</a>
      </aside>
      <div>
        <section class="block" id="experience">
          <p class="eyebrow rv">Experience</p>
          <h2 class="rv" style="--d:.06s">#{s[:exp_h]}</h2>
          <p class="big rv" style="--d:.1s">#{s[:exp_big]}</p>
          <p class="rv" style="--d:.14s">#{s[:exp_p]}</p>
        </section>
        <section class="block" id="what-we-do">
          <p class="eyebrow rv">What we handle</p>
          <h2 class="rv" style="--d:.06s">#{s[:do_h]}</h2>
          <ul class="checks">
          #{dos}
          </ul>
        </section>
        <section class="block" id="specialized">
          <p class="eyebrow rv">Specialized issues</p>
          <h2 class="rv" style="--d:.06s">The details that matter.</h2>
          <div class="issues">
          #{issues}
          </div>
          <div class="proof rv"><span class="k">#{s[:proof][0]}</span><blockquote>#{s[:proof][1]}</blockquote>#{proof_small}</div>
        </section>
      </div>
    </div>
  </section>

  #{contact_band(up, s[:cta], s[:key])}

  <section class="more">
    <div class="wrap">
      <div class="svc-head"><div><p class="eyebrow rv">More services</p><h2 class="rv" style="--d:.06s">Across the fuel cycle</h2></div></div>
      <div class="svc">
    #{others}
      </div>
    </div>
  </section>
  HTML
end

# ---------------------------------------------------------------- news
def news_blocks(n, src)
  paras = src.select { |b| b['t'] != 'img' && b['t'] != 'link' }
  paras = paras.reject { |b| n[:drop_matching] && b['text'] =~ n[:drop_matching] }
  out = []
  list_ranges = n[:list] || []
  i = 0
  while i < paras.size
    if (r = list_ranges.find { |a, _| a == i })
      items = paras[r[0]..r[1]].map { |b| "<li>#{h(b['text'].sub(/[.]$/, ''))}</li>" }.join
      out << "<ul>#{items}</ul>"
      i = r[1] + 1
      next
    end
    unless (n[:drop] || []).include?(i)
      txt = paras[i]['text']
      out << if (n[:quote] || []).include?(i)
        %Q{<blockquote>#{h(txt)}</blockquote>}
      elsif paras[i]['t'] =~ /h\d/
        "<h3>#{h(txt)}</h3>"
      else
        "<p>#{h(txt)}</p>"
      end
    end
    i += 1
  end
  (n[:extra] || []).each do |b|
    out << case b[:t]
           when 'ul' then "<ul>#{b[:items].map { |x| "<li>#{h(x)}</li>" }.join}</ul>"
           when 'h3' then "<h3>#{h(b[:text])}</h3>"
           else "<p>#{h(b[:text])}</p>"
           end
  end
  out.join("\n        ")
end

def meta_line(n)
  [n[:date], n[:place]].compact.map { |x| h(x) }.join(' · ')
end

def news_media(n, cls = '')
  if n[:video]
    %Q{<div class="yt #{cls}" data-yt="#{n[:video]}"><img src="#{yt_thumb(n[:video])}" alt="" loading="lazy"><span class="yt-play" aria-hidden="true"><svg width="26" height="26" viewBox="0 0 24 24" fill="currentColor"><path d="M8 5.5v13l11-6.5z"/></svg></span></div>}
  elsif n[:image]
    %Q{<img class="#{n[:image_contain] ? 'contain ' : ''}#{cls}" src="#{n[:image]}" alt="#{h(n[:image_alt])}" loading="lazy">}
  end
end

def news_card(n, up, i = 0, big: false)
  img = if n[:video] then yt_thumb(n[:video]) elsif n[:image] then n[:image] end
  media = img ? %Q{<div class="nc-media#{n[:image_contain] ? ' contain' : ''}"><img src="#{img}" alt="" loading="lazy">#{n[:video] ? '<span class="yt-play sm" aria-hidden="true"><svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor"><path d="M8 5.5v13l11-6.5z"/></svg></span>' : ''}</div>} : (n[:card_quote] ? %Q{<div class="nc-media type quote"><blockquote>#{h(n[:card_quote][0])}<cite>#{h(n[:card_quote][1])}</cite></blockquote></div>} : %Q{<div class="nc-media type" aria-hidden="true"><span>#{h(n[:kind])}</span></div>})
  %Q{<a class="ncard#{big ? ' big' : ''} rv" style="--d:#{format('%.2f', 0.05 * (i % 3))}s" href="#{up}news/#{n[:slug]}/">#{media}<div class="nc-body"><div class="ev-top"><span class="chip">#{h(n[:kind])}</span>#{meta_line(n).empty? ? '' : "<span>#{meta_line(n)}</span>"}</div><h3>#{h(n[:title])}</h3><p>#{h(n[:summary])}</p><span class="go">Read the story <i>→</i></span></div></a>}
end

def news_index(up)
  feat = NEWS.first(3).map.with_index { |n, i| news_card(n, up, i, big: i.zero?) }.join("\n      ")
  rest = NEWS.drop(3).map.with_index { |n, i| news_card(n, up, i) }.join("\n      ")
  <<~HTML
  <section class="svc-hero page-hero dark grain">
    <div class="wrap">
      <nav class="crumbs rv" aria-label="Breadcrumb"><a href="#{up}">Home</a><i>/</i><span aria-current="page">News &amp; events</span></nav>
      <p class="eyebrow rv">News &amp; events</p>
      <h1 class="rv" style="--d:.06s">On the <em class="s">global stage.</em></h1>
      <p class="lede rv" style="--d:.12s">Keynotes, conferences, industry work and the people behind Edlow International.</p>
    </div>
  </section>
  <section class="news-list">
    <div class="wrap">
      <div class="news-feat">
      #{feat}
      </div>
      <div class="news-rest">
      #{rest}
      </div>
    </div>
  </section>
  #{contact_band(up, 'Working on a <em class="s">shipment?</em>')}
  HTML
end

def news_article(n, src, up)
  others = (NEWS - [n]).first(3).map.with_index { |o, i| news_card(o, up, i) }.join("\n      ")
  media = news_media(n, 'art-media')
  fig = media ? %Q{<figure class="art-figure rv">#{media}#{n[:video] ? '<figcaption>Jack Edlow on the Nuclear Cast, recorded at the N2TE conference in Brazil. Video plays from YouTube.</figcaption>' : ''}</figure>} : ''
  source = n[:source] ? %Q{<p class="art-source">Source: <a href="#{n[:source][1]}" target="_blank" rel="noopener">#{h(n[:source][0])} ↗</a></p>} : ''
  <<~HTML
  <section class="svc-hero page-hero art-hero dark grain">
    <div class="wrap art-wrap">
      <nav class="crumbs rv" aria-label="Breadcrumb"><a href="#{up}">Home</a><i>/</i><a href="#{up}news/">News</a><i>/</i><span aria-current="page">#{h(n[:kind])}</span></nav>
      <div class="ev-top rv"><span class="chip">#{h(n[:kind])}</span>#{meta_line(n).empty? ? '' : "<span>#{meta_line(n)}</span>"}</div>
      <h1 class="rv" style="--d:.06s">#{h(n[:title])}</h1>
      <p class="lede rv" style="--d:.12s">#{h(n[:summary])}</p>
    </div>
  </section>
  <article class="art">
    <div class="wrap art-wrap">
      #{fig}
      <div class="prose rv">
        #{news_blocks(n, src)}
        #{source}
      </div>
      <a class="link back" href="#{up}news/"><span class="arr">←</span> All news</a>
    </div>
  </article>
  <section class="more">
    <div class="wrap">
      <div class="svc-head"><div><p class="eyebrow rv">More news</p><h2 class="rv" style="--d:.06s">Keep reading</h2></div><a class="link rv" href="#{up}news/">All news <span class="arr">→</span></a></div>
      <div class="news-rest">
      #{others}
      </div>
    </div>
  </section>
  HTML
end

# ---------------------------------------------------------------- history
def history_body(src, up)
  paras = src.select { |b| b['t'] == 'p' }.map { |b| b['text'] }
  intro = paras[0, 2]
  attribution = paras.find { |p| p.start_with?('– from', '- from') }
  excerpt = paras[3...paras.index(attribution)]
  excerpt[0] = excerpt[0].sub(/\A["“]/, '')
  excerpt[-1] = excerpt[-1].sub(/["”]\z/, '')
  html = []
  CHAPTERS.each { |_, _, m| raise "chapter start not found: #{m}" unless excerpt.any? { |p| p.include?(m) } }
  PULLS.each_key { |m| raise "pull anchor not found: #{m}" unless excerpt.any? { |p| p.start_with?(m) } }
  excerpt.each_with_index do |p, i|
    if (ch = CHAPTERS.find { |_, _, m| p.include?(m) })
      n = CHAPTERS.index(ch) + 1
      html << %Q{</section>} unless n == 1
      html << %Q{<section class="chapter" id="#{ch[0]}"><p class="ch-num rv">Chapter #{format('%02d', n)}</p><h2 class="rv">#{h(ch[1])}</h2>}
    end
    html << %Q{<p#{i.zero? ? ' class="dropcap"' : ''}>#{h(p)}</p>}
    if (k = PULLS.keys.find { |m| p.start_with?(m) })
      html << %Q{<blockquote class="pull rv">#{h(PULLS[k])}</blockquote>}
    end
  end
  html << '</section>'
  toc = CHAPTERS.map { |id, t, _| %Q{<a href="##{id}">#{h(t)}</a>} }.join("\n        ")
  miles = MILESTONES.map.with_index { |(y, t), i| %Q{<div class="ms rv" style="--d:#{format('%.2f', 0.05 * i)}s"><b>#{y}</b><p>#{h(t)}</p></div>} }.join("\n        ")
  <<~HTML
  <div class="read-progress" aria-hidden="true"><i></i></div>
  <section class="svc-hero page-hero dark grain">
    <div class="wrap">
      <nav class="crumbs rv" aria-label="Breadcrumb"><a href="#{up}">Home</a><i>/</i><span aria-current="page">Our story</span></nav>
      <p class="eyebrow rv">Our story · Since 1957</p>
      <h1 class="rv" style="--d:.06s">From junk batteries to <em class="s">spent fuel casks.</em></h1>
      <p class="lede rv" style="--d:.12s">#{h(intro[0])}</p>
      <div class="milestones">
        #{miles}
      </div>
    </div>
  </section>
  <section class="svc-body story">
    <div class="wrap svc-layout">
      <aside class="toc" aria-label="Chapters">
        <p>Chapters</p>
        #{toc}
      </aside>
      <div class="story-text">
        <div class="story-intro rv">
          <p class="eyebrow">In his own words</p>
          <p class="big">Samuel Edlow, the company’s founder, told the story of its earliest years in his memoir, <em>Reflections of a Lucky Man</em>. These excerpts follow him from a Fort Wayne scrapyard to founding Edlow International in Washington.</p>
        </div>
        <div class="prose memoir">
        #{html.join("\n        ")}
        </div>
        <p class="attribution">#{h(attribution.sub(/\A[–-]\s*/, ''))}</p>
      </div>
    </div>
  </section>
  #{contact_band(up, 'Nearly seven decades on, <em class="s">still shipping.</em>')}
  HTML
end

# ---------------------------------------------------------------- build
home = File.read(File.join(ROOT, 'index.html'), encoding: 'UTF-8')
styler = home[/<div class="styler".*?<\/div>/m] or abort 'style switcher not found in index.html'
fonts = nil # fonts are self-hosted in assets/fonts; the link is written per page below

# Resolves the media placeholder (IMG) and the font link for a page's depth.
# Share-preview images (og:image) need a full web address, so they use SITE.
def write(path, html, _fonts, styler)
  FileUtils.mkdir_p(File.dirname(path))
  depth = path.sub(ROOT + '/', '').count('/')
  up = '../' * depth
  font_links = %Q{<link rel="preload" href="#{up}assets/fonts/fraunces-normal-latin.woff2" as="font" type="font/woff2" crossorigin>\n<link rel="preload" href="#{up}assets/fonts/geist-normal-latin.woff2" as="font" type="font/woff2" crossorigin>\n<link rel="stylesheet" href="#{up}assets/fonts/fonts.css">}
  html = html.gsub(%Q{<meta property="og:image" content="#{IMG}/}, %Q{<meta property="og:image" content="#{SITE}assets/img/})
             .gsub("#{IMG}/", "#{up}assets/img/")
  raise "unresolved media in #{path}" if html.include?(IMG)
  File.write(path, html.sub('<!--FONTS-->', font_links).sub('<!--STYLER-->', styler))
  puts path.sub(ROOT + '/', '')
end

SERVICES.each do |s|
  up = '../../'
  html = layout(up: up, title: strip_tags(s[:name]), desc: s[:lede], image: s[:photo] ? s[:photo][:src] : "#{IMG}/ship-at-sea.jpg",
                active: 'services', contact: s[:key], body: service_body(s, up), body_class: 'svc-page')
  write(File.join(ROOT, 'services', s[:slug], 'index.html'), html, fonts, styler)
end

news_src = JSON.parse(File.read(File.join(ROOT, 'content', 'news-source.json'), encoding: 'UTF-8'))
write(File.join(ROOT, 'news', 'index.html'),
      layout(up: '../', title: 'News & events', desc: 'Keynotes, conferences, industry work and the people behind Edlow International.',
             image: "#{IMG}/patram-2025.jpg", active: 'news', body: news_index('../')), fonts, styler)
NEWS.each do |n|
  src = news_src[n[:src]] or abort "no source for #{n[:src]}"
  up = '../../'
  html = layout(up: up, title: n[:title], desc: n[:summary], image: n[:video] ? yt_thumb(n[:video]) : (n[:image] || "#{IMG}/ship-at-sea.jpg"),
                active: 'news', body: news_article(n, src, up), body_class: 'art-page')
  write(File.join(ROOT, 'news', n[:slug], 'index.html'), html, fonts, styler)
end

hist = JSON.parse(File.read(File.join(ROOT, 'content', 'history-source.json'), encoding: 'UTF-8'))['company-history']
write(File.join(ROOT, 'history', 'index.html'),
      layout(up: '../', title: 'Our story', desc: 'How Samuel Edlow went from a Fort Wayne scrapyard to founding Edlow International, in his own words.',
             image: "#{IMG}/harbor-sunset.jpg", active: 'about', body: history_body(hist, '../'), body_class: 'story-page'), fonts, styler)

# Concept C (Edlow navy) pages
require_relative 'build-c'
build_c_site

# Concept C2 (two navigation versions)
require_relative 'build-c2'
build_c2_site

# Concept C3 (the chosen logo-menu direction, refined)
require_relative 'build-c3'
build_c3_site
