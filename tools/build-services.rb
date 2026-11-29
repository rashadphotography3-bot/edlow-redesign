# encoding: utf-8
# Builds the six service pages in services/<slug>/index.html from the content below.
# All copy is adapted from the matching pages on edlow.com.
# Run from the repository folder:  ruby tools/build-services.rb

require 'fileutils'
ROOT = File.expand_path('..', __dir__)
IMG = 'https://edlow.com/sites/default/files'

ICONS = {
  'front-end'  => '<path d="M2 16h15l4-5h-5V6H6v5H2z"/><circle cx="7" cy="19" r="1.6"/><circle cx="16" cy="19" r="1.6"/>',
  'back-end'   => '<rect x="6" y="2.5" width="12" height="19" rx="3.5"/><path d="M6 9h12M6 15h12"/>',
  'licensing'  => '<path d="M12 2.5l8 3v6.5c0 5-3.5 8.3-8 9.5-4.5-1.2-8-4.5-8-9.5V5.5z"/><path d="M8.5 12l2.5 2.5 4.5-5"/>',
  'equipment'  => '<path d="M4 8l8-4 8 4v8l-8 4-8-4z"/><path d="M4 8l8 4 8-4M12 12v8"/>',
  'isotopes'   => '<circle cx="12" cy="12" r="1.8"/><ellipse cx="12" cy="12" rx="9.5" ry="3.6"/><ellipse cx="12" cy="12" rx="9.5" ry="3.6" transform="rotate(60 12 12)"/><ellipse cx="12" cy="12" rx="9.5" ry="3.6" transform="rotate(-60 12 12)"/>',
  'spent-fuel' => '<circle cx="12" cy="12" r="9.5"/><path d="M2.5 12h19M12 2.5c3.2 3 3.2 16 0 19M12 2.5c-3.2 3-3.2 16 0 19"/>',
  'russia'     => '<circle cx="6" cy="6.5" r="3"/><path d="M6 9.5v3.5a4 4 0 004 4h9"/><path d="M15.5 13.5L19 17l-3.5 3.5"/>'
}

SERVICES = [
  {
    key: 'front-end', slug: 'front-end-transportation', num: '01', name: 'Front-end transportation',
    title: 'Front-end <em class="s">transportation.</em>',
    eyebrow: 'Nuclear transportation · Front end',
    lede: 'For more than 50 years we have managed the transport of natural and enriched uranium for suppliers and buyers on six continents, from uranium concentrate to highly enriched material.',
    card: 'Transport management for natural and enriched uranium, from concentrate to highly enriched material.',
    photo: { src: "#{IMG}/slides/slide_1.jpg", nw: 562, x: 0, y: 0, w: 562, h: 212, alt: 'A tanker ship at sea', cap: 'Transport management of the nuclear fuel cycle' },
    facts: [['6', 'continents where we serve clients'], ['All forms', 'of uranium, from concentrate to highly enriched material'], ['Millions', 'of pounds of uranium ore concentrate delivered to conversion facilities every year']],
    exp_h: 'One of our primary business segments.',
    exp_big: 'Transporting uranium for the front end of the nuclear fuel cycle is one of Edlow International’s primary business segments.',
    exp_p: 'We provide expert transportation management to suppliers and buyers of natural and enriched uranium products, and handle the technical, logistical, regulatory and policy issues that affect every shipment.',
    do_h: 'Everything a uranium shipment needs.',
    do: ['Choosing the most direct, secure and cost-effective transport modes and carriers', 'Making sure packaging is right, and keeping package rental costs down', 'Arranging import and export licenses and transit approvals', 'Managing all shipping documentation, tracing and logistics', 'Arranging loss and damage, war risk and nuclear liability insurance', 'Providing emergency response planning', 'Overseeing the whole transport process to meet critical deadlines at the right cost'],
    issues: [
      ['Uranium ore concentrate', 'We transport natural uranium from all of the world’s producing nations to all consuming nations, and manage the packaging and shipping of millions of pounds of uranium ore concentrate to conversion facilities every year.'],
      ['Natural uranium hexafluoride', 'Shipping natural UF₆ has special requirements. We provide approved cylinders and manage transport in specially designed cradles and steamship containers.'],
      ['Enriched uranium', 'Low-enriched material for commercial reactors and for reduced-enrichment research and test reactors, and higher-enriched uranium for research. We supply the specialized packaging and ensure secure carriage by every mode, in product and sample quantities, from enrichment plants and other suppliers to users worldwide.'],
      ['Fuel components', 'International shipments of enriched uranium powder, fuel pellets and fuel assemblies, for utilities looking for new sources of supply. We also help clients with the customs duties often charged on fabricated fuel assemblies.']
    ],
    proof: ['A first', 'The first commercial export of enriched uranium from the United States.', 'We also handled the first export of U.S. natural uranium to Russia, and to France, for enrichment.'],
    cta: 'Planning a <em class="s">front-end shipment?</em>'
  },
  {
    key: 'back-end', slug: 'back-end-transportation', num: '02', name: 'Back-end transportation',
    title: 'Back-end <em class="s">transportation.</em>',
    eyebrow: 'Nuclear transportation · Spent fuel',
    lede: 'Moving spent fuel takes technical expertise and political sensitivity. We have managed hundreds of spent fuel shipments and have worked on spent fuel casks since the 1950s.',
    card: 'Hundreds of spent fuel shipments managed, with cask design and licensing experience since the 1950s.',
    photo: { src: "#{IMG}/slides/slide_5_0.jpg", nw: 562, x: 120, y: 0, w: 442, h: 220, alt: 'A locomotive pulling flatcars loaded with containers', cap: 'Rail transport' },
    facts: [['Hundreds', 'of spent fuel shipments managed'], ['1963', 'first spent fuel shipment to the U.S. under Atoms for Peace'], ['100-ton', 'the first U.S. spent fuel shipping cask, which we helped build and certify']],
    exp_h: 'Spent fuel, handled end to end.',
    exp_big: 'Our experience in transportation, regulation and import and export licensing makes us uniquely qualified for the growing need to transport spent fuel.',
    exp_p: 'We obtained the first U.S. retransfer approval for spent fuel. Our ongoing work includes spent fuel shipments between the U.S. and other countries for research and development, and the return of U.S.-origin spent fuel from foreign research reactors to the U.S. Department of Energy under the Off-Site Fuels Policy.',
    do_h: 'Packaging, transport, regulation and public concerns.',
    do: ['Arranging commercial or chartered ocean vessels, aircraft, trucks or rail cars', 'Helping procure spent fuel packages and suitable baskets for different fuel types', 'Obtaining regulatory approvals for spent fuel packages', 'Writing transportation programs and transport plans covering project management, physical protection, quality assurance and emergency response', 'Coordinating logistics between ocean carriers, port authorities, customs, inland carriers and regulators, including the NRC and the U.S. Department of Transportation', 'Handling all required notifications and licenses, including import and export licenses', 'Protecting the material physically throughout transport', 'Arranging loss and damage, war risk and nuclear liability insurance'],
    issues: [
      ['Transport arrangements', 'Our global network of carriers lets us find the most qualified, secure and cost-effective service for each shipment, including vessels built specifically for irradiated nuclear material and, where applicable, vessels that meet the International Maritime Organization’s Irradiated Nuclear Fuels Code. We even bought and refurbished a railroad caboose for the escorts who travel with rail shipments of spent fuel in the United States.'],
      ['Regulatory concerns', 'Spent fuel rules are especially strict. The NRC, the International Atomic Energy Agency and foreign governments all regulate how it is shipped and handled. We make sure every shipment meets the documentation, insurance, transit approval and marking requirements in every jurisdiction it passes through.'],
      ['Political concerns', 'We address political sensitivities before and during each shipment, not only the legal requirements. Our relationships with regulators in the U.S. and abroad help us see where concerns may come up.']
    ],
    proof: ['A first', 'The first import of irradiated fuel to the United States.', 'We also obtained the first retransfer license for spent fuel.'],
    cta: 'Planning a <em class="s">spent fuel shipment?</em>'
  },
  {
    key: 'licensing', slug: 'licensing-regulatory', num: '03', name: 'Licensing &amp; regulatory',
    title: 'Licensing &amp; <em class="s">regulatory.</em>',
    eyebrow: 'Licensing · Compliance · Advice',
    lede: 'Rules for nuclear material are far stricter than for most chemical or industrial products, and they keep changing. We have kept clients compliant for more than 50 years.',
    card: 'Import and export licenses worldwide, and full compliance with U.S. and international regulators.',
    regs: [['NRC', 'U.S. Nuclear Regulatory Commission'], ['DOT', 'U.S. Department of Transportation'], ['Commerce', 'U.S. Department of Commerce'], ['OFAC', 'U.S. Treasury, Office of Foreign Assets Control'], ['Customs', 'U.S. Customs Service'], ['IAEA', 'International Atomic Energy Agency'], ['IMO', 'International Maritime Organization'], ['ICAO', 'International Civil Aviation Organization'], ['IATA', 'International Air Transport Association']],
    facts: [['50+ years', 'following new laws, regulations and court decisions'], ['Worldwide', 'import and export licenses for virtually all nuclear materials and equipment'], ['First', 'bulk export license for special nuclear material']],
    exp_h: 'Advice you can act on.',
    exp_big: 'Governments and international organizations issue extensive, constantly changing regulations for nuclear material, and they have a major effect on civilian nuclear commerce.',
    exp_p: 'Our good relationships with officials at U.S. and international agencies, and our close watch on new laws, regulations and court decisions, put us in an excellent position to advise clients on the regulatory issues that affect them.',
    do_h: 'Licensing and compliance, covered.',
    do: ['Procuring import and export licenses worldwide for virtually all nuclear materials and equipment used in commercial and research work', 'Making sure packaging and shipments fully comply with the rules of U.S. and international regulators', 'Guiding clients through, and preparing, the documents required by the U.S. Department of Commerce in the uranium anti-dumping investigation for material from Russia, Kazakhstan, Uzbekistan and Kyrgyzstan'],
    issues: [
      ['NRC import and export licenses', 'The U.S. Nuclear Regulatory Commission handles licenses to import and export nuclear material and related equipment. A single license often takes several months and involves the Departments of Defense, Energy, Commerce and State. We know this process thoroughly and can speed up approval by preparing accurate applications and tracking their progress.'],
      ['Other regulations', 'Many other agencies govern nuclear commerce, with strict rules on routes, notification and confidentiality, marking and escorts. We track these changing rules so every transfer is safe, secure and fast, and every shipment meets the documentation, insurance, transit approval and marking requirements of each jurisdiction.']
    ],
    proof: ['A first', 'The first bulk export license for special nuclear material.', 'We also obtained the first retransfer license for spent fuel.'],
    cta: 'Need a license or <em class="s">regulatory advice?</em>'
  },
  {
    key: 'equipment', slug: 'specialized-equipment', num: '04', name: 'Specialized equipment',
    title: 'Specialized <em class="s">equipment.</em>',
    eyebrow: 'Packaging · Cylinders · Casks · Overpacks',
    lede: 'Every uranium product, isotope and fuel component needs its own type of package. We own or can source the equipment to ship virtually any nuclear material, and we keep it certified.',
    card: 'Cylinders, casks, cradles and overpacks, kept certified, with fast returns to cut rental costs.',
    photo: { src: "#{IMG}/slides/slide_3.jpg", nw: 562, x: 0, y: 75, w: 400, h: 193, alt: 'Trucks carrying shipping containers', cap: 'Containers on the road' },
    facts: [['Owned', 'protective overpacks for enriched uranium hexafluoride'], ['20-foot', 'ocean containers specially modified to secure UF₆ cylinders'], ['Faster returns', 'so clients pay less in package rental']],
    exp_h: 'The right package, in good condition.',
    exp_big: 'National and international regulations apply to the equipment used to move nuclear material, and it must be regularly refurbished and recertified.',
    exp_p: 'We own and have access to the cylinders, casks, cradles, valve protection devices and protective overpacks needed for research, commercial power and industrial shipments. We check that all equipment is in good condition and meets current rules for each shipment, and we speed up the transport and return of packages to keep rental costs down.',
    do_h: 'Packaging, from routine to made to order.',
    do: ['Providing cylinders, casks and protective overpacks for routine shipments', 'Arranging the fabrication and purchase of made-to-order packages for special nuclear material', 'Managing the cleaning and recertification of cylinders', 'Expediting shipments to reduce package rental costs'],
    issues: [
      ['Package supply', 'We supply state-of-the-art packages for nuclear material. We own protective overpacks for enriched uranium hexafluoride and 20-foot ocean containers modified to secure natural and enriched UF₆ cylinders. We can also arrange rental of specialized packages for nearly any material, or oversee the fabrication of containers for a specific purpose.'],
      ['Regulatory compliance', 'The U.S. Department of Transportation, the NRC and international agencies all set packaging requirements. We keep packages compliant in every country a shipment passes through, handle cylinder cleaning and certification, and make sure equipment meets the requirements of every port and carrier.']
    ],
    proof: ['A first', 'The first U.S. sale and export of nuclear transport packages to the People’s Republic of China.', nil],
    cta: 'Need the right <em class="s">package?</em>'
  },
  {
    key: 'isotopes', slug: 'research-industrial-isotopes', num: '05', name: 'Research &amp; industrial isotopes',
    title: 'Research &amp; industrial <em class="s">isotopes.</em>',
    eyebrow: 'Procurement · Packaging · Licensing · Transport',
    lede: 'Isotopes often have short half-lives, and some packages are heavy and must stay upright. We manage procurement and door-to-door transport so they arrive on time.',
    card: 'Procurement and time-critical, door-to-door transport of isotopes from supplier to end user.',
    photo: { src: "#{IMG}/slides/slide_6.jpg", nw: 562, x: 0, y: 0, w: 470, h: 220, alt: 'A large cargo aircraft with its nose open for loading', cap: 'Air cargo' },
    facts: [['Largest', 'U.S. tritium exports for non-military use, managed by Edlow'], ['Door to door', 'from the supplier to the end user'], ['On site', 'witnessing of loading and unloading, for every mode']],
    exp_h: 'When timing matters most.',
    exp_big: 'Many isotopes have a short half-life, so timing is often the main concern when planning a shipment.',
    exp_p: 'These materials usually ship in small quantities, but some packages are especially heavy and need special handling to stay upright. We know the requirements of air and ocean carriers, and the national and international rules for transporting radioactive isotopes.',
    do_h: 'From purchase to delivery.',
    do: ['Tracking the price and availability of isotopes for clients, and negotiating purchase contracts', 'Getting every license needed, and using approved routes and carriers', 'Door-to-door transport from the supplier to the end user', 'Checking packaging and seals to meet physical health requirements', 'Monitoring shipments so cargo arrives within the required time', 'Arranging loss and damage, war risk and nuclear liability insurance'],
    issues: [
      ['Witnessing', 'We provide on-site witnessing of loading and unloading for shipments by every mode, and make sure the customer’s handling instructions are followed. On request, we can escort a shipment and give up-to-the-minute updates on where it is and when it will arrive.'],
      ['Package requirements', 'Packages for radioactive isotopes have specialized requirements, depending on the material. We arrange packages that meet those physical needs and comply with national and international rules for every mode.'],
      ['Tritium', 'We specialize in international shipments of tritium and tritiated water for research, commercial and industrial use, and have managed the largest tritium exports from the U.S. for non-military applications. We also follow fusion energy research that uses large amounts of tritium, including the International Thermonuclear Experimental Reactor (ITER).']
    ],
    proof: ['Tritium', 'The largest tritium exports from the United States for non-military applications.', 'Package procurement, package design and import and export licensing, with every major supplier.'],
    cta: 'Shipping <em class="s">isotopes?</em>'
  },
  {
    key: 'spent-fuel', slug: 'foreign-spent-fuel-returns', num: '06', name: 'Foreign spent fuel returns',
    title: 'Foreign spent fuel <em class="s">returns.</em>',
    eyebrow: 'Nonproliferation · RERTR · Off-Site Fuels Policy',
    lede: 'We help bring U.S.-origin spent fuel home from research reactors around the world, supporting a key program to reduce the use of high enriched uranium.',
    card: 'Returning U.S.-origin research reactor fuel under the RERTR program and the DOE Off-Site Fuels Policy.',
    photo: { src: "#{IMG}/slides/slide_7.jpg", nw: 562, x: 100, y: 0, w: 462, h: 185, alt: 'Ships in a harbor at sunset', cap: 'Ocean transport' },
    facts: [['4 continents', 'Asia, Europe, Africa and the Americas, selected by the U.S. Department of Energy'], ['Hundreds', 'of spent fuel shipments managed'], ['1963', 'first spent fuel shipment to the U.S., under Atoms for Peace']],
    exp_h: 'The leading authority on spent fuel returns.',
    exp_big: 'Taking back spent fuel from foreign research reactors is an important part of the U.S. Reduced Enrichment for Research and Test Reactors (RERTR) program, which aims to minimize, and eventually eliminate, high enriched uranium in civilian reactors.',
    exp_p: 'We have supported the U.S. Off-Site Fuels Policy through commercial and Department of Energy contracts, returning spent fuel from research reactors in countries at every income level, including critical shipments of U.S.-origin fuel from Greece, Colombia and Chile. The Department of Energy selected Edlow to return spent fuel from countries in Asia, Europe, Africa and the Americas under RERTR.',
    do_h: 'From reactor site to U.S. arrival.',
    do: ['Assessing foreign research reactor sites before shipment, and managing and planning each shipment', 'Arranging commercial or chartered ocean vessels, aircraft, trucks or rail cars', 'Obtaining regulatory approvals for spent fuel packages, and helping design and procure specialized equipment', 'Handling all documents, including import and export licenses', 'Coordinating logistics between ocean carriers, port authorities, customs, inland carriers and U.S. agencies, including the NRC and the Departments of Transportation and Energy', 'Adapting to unusual circumstances so difficult questions of logistics and international protocol get resolved', 'Protecting the material physically throughout transport', 'Arranging loss and damage and nuclear liability insurance'],
    issues: [
      ['Coordination', 'We work with the Department of Energy and other U.S. agencies to schedule shipments, weighing nonproliferation concerns, capacity at each reactor site, regional balance, fairness between developed and developing countries, national regulations, and the availability of vessels and casks. We contact reactor operators directly and combine shipments from different countries.'],
      ['Transport arrangements', 'Our global network of carriers finds the most qualified, secure and cost-effective service for each shipment, including vessels that meet the IMO Irradiated Nuclear Fuels Code where applicable, with all the physical protection and escorts required. Our refurbished railroad caboose carries the escorts who travel with rail shipments of spent fuel in the United States.'],
      ['Political concerns', 'International transport of spent fuel is politically sensitive. We fully support returning U.S.-origin spent fuel to the United States, work to remove obstacles to its timely and safe movement, and collaborate with the Department of Energy toward that goal.']
    ],
    proof: ['A first', 'The first shipment of spent fuel to the United States, in 1963, under the Atoms for Peace program.', nil],
    cta: 'Returning <em class="s">research reactor fuel?</em>'
  },
  {
    # NOTE: edlow.com's version of this page appears to be several years old (for example, the
    # U.S.–Russia HEU Agreement concluded in 2013). Have Edlow confirm it before launch.
    key: 'russia', slug: 'transport-services-russia', num: '07', name: 'Transport services from Russia',
    title: 'Transport services <em class="s">from Russia.</em>',
    eyebrow: 'Commercial and government transactions',
    lede: 'For more than 20 years we have provided nuclear transportation services from Russia, working with long-term Russian partners and through our Saint Petersburg subsidiary, Edlow East-West.',
    card: 'Authorizations, compliance and shipment monitoring for nuclear material moving to and from Russia.',
    photo: { src: "#{IMG}/slides/slide_4_0.jpg", nw: 562, x: 180, y: 50, w: 300, h: 160, alt: 'Container cranes at a port at night', cap: 'Port operations' },
    facts: [['20+ years', 'providing nuclear transportation services from Russia'], ['St. Petersburg', 'home of our subsidiary, Edlow East-West'], ['HEU', 'blended-down high enriched uranium shipped under the U.S.–Russia HEU Agreement']],
    exp_h: 'Direct links to Russia.',
    exp_big: 'We work with long-term Russian partners who handle transport inside Russia on behalf of Russian nuclear material suppliers.',
    exp_p: 'Our subsidiary, Edlow East-West, works with Russian material suppliers, regulators and transport organizations so that customer requirements are met and imports and exports move on time. These direct links make us uniquely qualified to manage shipments of radioactive material for both the nuclear fuel cycle and the research community.',
    do_h: 'Commercial and government shipments.',
    do: ['Obtaining import and export authorizations, and helping with documentation for shipments to and from Russia', 'Ensuring proper package supply and full regulatory compliance for every shipment', 'Monitoring inland Russian shipments so they reach Russian ports on time', 'Managing shipments of blended-down high enriched uranium (HEU) from Russia under the United States–Russia HEU Agreement', 'Independent witnessing at Russian enrichment facilities for the weighing and filling of product and sample cylinders'],
    issues: [
      ['A presence in Saint Petersburg', 'Edlow East-West, our subsidiary in Saint Petersburg, deals directly with Russian material suppliers, regulators and transport organizations, so customer requirements are met and imports and exports are expedited.'],
      ['Creating opportunities for exchange', 'We have raised awareness of regulatory standards for nuclear material among organizations doing business in Russia. By co-sponsoring seminars with organizations from the U.S., Russia and Europe, we have created opportunities to discuss regulatory, safeguards and security issues together. We also encourage direct communication between production sites, transporters and government representatives to improve equipment and technology, and to coordinate responses to safety issues.']
    ],
    proof: ['A first', 'The first export license and shipment of U.S. natural uranium to Russia for enrichment.', nil],
    cta: 'Shipping <em class="s">from Russia?</em>'
  }
]

LOGO = '<svg viewBox="0 0 38 36" fill="currentColor" aria-hidden="true"><path d="M0 2.5h27V0l11 6-11 6V9.5H0z"/><path d="M0 14.5h27V12l11 6-11 6v-2.5H0z"/><path d="M0 26.5h27V24l11 6-11 6v-2.5H0z"/></svg>'

def icon(key, size = 24)
  %Q{<svg width="#{size}" height="#{size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" aria-hidden="true">#{ICONS[key]}</svg>}
end

def strip_tags(s)
  s.gsub(/<[^>]+>/, '').gsub('&amp;', '&')
end

def crop(p)
  %Q{<div class="crop" style="--nw:#{p[:nw]};--x:#{p[:x]};--y:#{p[:y]};--w:#{p[:w]};--h:#{p[:h]}"><img src="#{p[:src]}" alt="#{p[:alt]}"></div>}
end

def page(s)
  up = '../../'
  media = if s[:photo]
    %Q{<figure class="svc-photo rv" style="--d:.3s">#{crop(s[:photo])}<figcaption><span class="live"></span>#{s[:photo][:cap]}</figcaption></figure>}
  else
    regs = s[:regs].map { |a, b| "<li><b>#{a}</b>#{b}</li>" }.join
    %Q{<div class="reg-card rv" style="--d:.3s"><span class="k">Rules we keep shipments compliant with</span><ul>#{regs}</ul></div>}
  end
  facts = s[:facts].map.with_index { |(b, t), i| %Q{<div class="fact rv" style="--d:#{format('%.2f', 0.06 * i)}s"><b>#{b}</b><span>#{t}</span></div>} }.join("\n        ")
  dos = s[:do].map { |d| "<li>#{d}</li>" }.join("\n            ")
  issues = s[:issues].map { |h, p| %Q{<article class="issue rv"><div><h3>#{h}</h3><p>#{p}</p></div></article>} }.join("\n            ")
  proof_small = s[:proof][2] ? "<small>#{s[:proof][2]}</small>" : ''
  others = SERVICES.reject { |o| o[:key] == s[:key] }.map.with_index do |o, i|
    %Q{<a class="card rv" style="--d:#{format('%.2f', 0.05 * i)}s" href="#{up}services/#{o[:slug]}/"><span class="n">#{o[:num]}</span><div class="ico">#{icon(o[:key])}</div><h3>#{o[:name]}</h3><p>#{o[:card]}</p><span class="go">Learn more <i>→</i></span></a>}
  end.join("\n      ")
  foot_svcs = SERVICES.map { |o| %Q{<li><a href="#{up}services/#{o[:slug]}/">#{o[:name]}</a></li>} }.join
  title_txt = strip_tags(s[:name])

  <<~HTML
  <!DOCTYPE html>
  <html lang="en">
  <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
  <title>#{title_txt} | Edlow International Company</title>
  <meta name="description" content="#{s[:lede]}">
  <meta name="theme-color" content="#060d1a">
  <meta name="robots" content="noindex, nofollow">
  <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 38 36' fill='%230e2240'%3E%3Cpath d='M0 2.5h27V0l11 6-11 6V9.5H0z'/%3E%3Cpath d='M0 14.5h27V12l11 6-11 6v-2.5H0z'/%3E%3Cpath d='M0 26.5h27V24l11 6-11 6v-2.5H0z'/%3E%3C/svg%3E">
  <meta property="og:type" content="website">
  <meta property="og:title" content="#{title_txt} | Edlow International">
  <meta property="og:description" content="#{s[:lede]}">
  <meta property="og:image" content="#{s[:photo] ? s[:photo][:src] : "#{IMG}/slides/slide_1.jpg"}">
  <!--FONTS-->
  <script>(()=>{const d=document.documentElement,ok=['midnight','edlow','daylight'];let t=new URLSearchParams(location.search).get('style');if(!ok.includes(t)){try{t=localStorage.getItem('edlow-style')}catch(e){}}d.dataset.theme=ok.includes(t)?t:'midnight';try{localStorage.setItem('edlow-style',d.dataset.theme)}catch(e){}d.classList.add('js')})()</script>
  <link rel="stylesheet" href="#{up}assets/site.css">
  </head>
  <body class="svc-page">
  <a class="skip" href="#main">Skip to content</a>

  <header id="hdr">
    <div class="wrap nav">
      <a href="#{up}" class="logo" aria-label="Edlow International, home">
        #{LOGO}
        <div><b>Edlow International</b><small>Since 1957</small></div>
      </a>
      <nav aria-label="Primary"><ul class="links">
        <li><a href="#{up}#about">About</a></li>
        <li><a href="#{up}#cycle">Fuel cycle</a></li>
        <li><a href="#{up}#services" class="on" aria-current="true">Services</a></li>
        <li><a href="#{up}#firsts">Experience</a></li>
        <li><a href="#{up}#team">Team</a></li>
        <li><a href="#{up}#news">News</a></li>
      </ul></nav>
      <a href="#{up}?service=#{s[:key]}#contact" class="btn btn-ink">Contact us <span class="arr">→</span></a>
      <button class="burger" id="burger" aria-label="Open menu" aria-expanded="false" aria-controls="sheet"><i></i><i></i></button>
    </div>
  </header>

  <div class="sheet" id="sheet" aria-hidden="true">
    <ul>
      <li><a href="#{up}">Home</a></li>
      <li><a href="#{up}#services">Services</a></li>
      <li><a href="#{up}#firsts">Experience</a></li>
      <li><a href="#{up}#team">Team</a></li>
      <li><a href="#{up}?service=#{s[:key]}#contact">Contact</a></li>
    </ul>
    <p>1828 L Street NW, Suite 404, Washington, DC 20036<br>+1 202-483-4959</p>
  </div>

  <main id="main">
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

  <section class="svc-cta grain" id="talk">
    <div class="wrap cta-grid">
      <div>
        <p class="eyebrow rv">Talk to us</p>
        <h2 class="rv" style="--d:.06s">#{s[:cta]}</h2>
        <p class="lede rv" style="--d:.12s">Tell us what you need to move, and where. Our Washington, D.C. team will come back to you with a plan.</p>
      </div>
      <div class="rv" style="--d:.12s">
        <div class="cta-person">
          <div class="avatar ph"><div class="crop" style="--nw:339;--x:129;--y:5;--w:150;--h:150"><img src="https://edlow.com/themes/theme493/images/marlina-conde.png" alt="Marilena Conde" loading="lazy"></div></div>
          <div><b>Marilena Conde</b><span>Vice President, Business Logistics &amp; Air Transport</span><a href="tel:+12024834959">+1 202-483-4959</a><a href="mailto:mconde@edlow.com">mconde@edlow.com</a></div>
        </div>
        <div class="cta-actions">
          <a href="#{up}?service=#{s[:key]}#contact" class="btn btn-gold">Send us a message <span class="arr">→</span></a>
          <a href="#{up}#services" class="btn btn-line">All services</a>
        </div>
      </div>
    </div>
  </section>

  <section class="more">
    <div class="wrap">
      <div class="svc-head"><div><p class="eyebrow rv">More services</p><h2 class="rv" style="--d:.06s">Across the fuel cycle</h2></div></div>
      <div class="svc">
      #{others}
      </div>
    </div>
  </section>
  </main>

  <footer>
    <div class="wrap">
      <div class="foot-grid">
        <div>
          <a href="#{up}" class="logo">#{LOGO}<div><b>Edlow International</b><small>Since 1957</small></div></a>
          <p style="max-width:320px">Nuclear transportation, licensing and fuel cycle consulting, from Washington, D.C. to the world.</p>
        </div>
        <div><h4>Company</h4><ul><li><a href="#{up}#about">About</a></li><li><a href="#{up}#history">History</a></li><li><a href="#{up}#team">Team</a></li><li><a href="#{up}#news">News &amp; events</a></li></ul></div>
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

# Shared pieces copied from the homepage so every page matches it exactly.
home = File.read(File.join(ROOT, 'index.html'), encoding: 'UTF-8')
fonts = home[/<link href="https:\/\/fonts\.googleapis\.com\/css2[^>]+>/] or abort 'fonts link not found in index.html'
fonts = %Q{<link rel="preconnect" href="https://fonts.googleapis.com">\n<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>\n#{fonts}}
styler = home[/<div class="styler".*?<\/div>/m] or abort 'style switcher not found in index.html'

SERVICES.each do |s|
  dir = File.join(ROOT, 'services', s[:slug])
  FileUtils.mkdir_p(dir)
  html = page(s).sub('<!--FONTS-->', fonts).sub('<!--STYLER-->', styler)
  File.write(File.join(dir, 'index.html'), html)
  puts "services/#{s[:slug]}/index.html"
end
