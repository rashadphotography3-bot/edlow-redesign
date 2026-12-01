# Edlow International: website redesign (concept)

A concept redesign of [edlow.com](https://edlow.com) for internal review. It is not the official Edlow International website.

## Viewing it

Open the live link, then use the **Style** bar at the bottom of the page to switch between the three looks:

| Style | What it is | Direct link |
| --- | --- | --- |
| Midnight | Near-black navy with a gold accent | `?style=midnight` |
| Edlow Blue | The navy and blue of the Edlow logo | `?style=edlow` |
| Daylight | Mostly white, Edlow blue, with a few navy sections | `?style=daylight` |

Add the direct-link ending to the site address to open a specific style, for example `…/edlow-redesign/?style=daylight`.

## Design concepts

| Concept | Link ending | Status |
| --- | --- | --- |
| A: Current design (three colour styles). Chosen direction (Dec 2026); now includes Concept C’s interactive footprint globe on the homepage | `/` | **Current direction.** Full site |
| A v1: the A homepage before the footprint globe was added | `/a-v1/` | Saved (homepage only) |
| B: Defense-tech (black, technical, interactive footprint globe) | `/concept-defense/` | Homepage; links into the current site’s inner pages |
| C: Edlow navy (Concept B’s layout in Edlow’s brand navy #012C6F and blue #1C79BA, full-colour photos) | `/concept-edlow/` | Full site: homepage with contact form, 7 services, news + 7 articles, Our story |
| C2 · Logo menu: “Manifest” design in Edlow navy and paper white; the logo’s three arrows open the menu | `/c2-logo-menu/` | Saved. Full site mirroring edlow.com: About (story, team, locations, related links), Experience & Innovation, Services + 7, News + 7, Contact |
| C2 · Services rail: same as above, with the seven services along the top edge | `/c2-services-rail/` | Full site, alternative navigation |
| C3: the chosen logo-menu direction, refined. Full-screen menu, Fraunces italic headlines, on-this-page route, live Washington clock. Round 2: inner-page headers with an at-a-glance column, sticky section bars (About pages, all 7 services, Experience), numbered firsts, two-column team, magazine-style News, previous/next links | `/c3/` | Saved. Full site, same pages as C2 |
| C3 v1: C3 as first published, before the inner-page round | `/c3-v1/` | Saved (frozen copy) |

## What's in it

| File | What it is |
| --- | --- |
| `index.html` | The homepage |
| `services/<name>/index.html` | Seven service pages (front end, back end, licensing, equipment, isotopes, spent fuel returns, transport from Russia) |
| `assets/site.css` | The shared design: colours for all three styles, fonts, layout |
| `assets/site.js` | Shared behaviour: menu, animations, style switcher, globe, video, contact form |
| `concept-edlow/c.css`, `c.js`, `tools/build-c.rb` | Concept C’s design, behaviour and page builder (run by `tools/build.rb`) |
| `assets/c2/`, `tools/build-c2.rb`; `assets/c3/`, `tools/build-c3.rb` | C2 and C3: design, behaviour and page builders. Page text shared from `tools/data/` |
| `tools/build.rb` | Builds the service, news and Our story pages. Service text is in `tools/data/services.rb`; news and history text is in `content/`. After editing, run `ruby tools/build.rb` |
| `assets/img`, `assets/video`, `assets/fonts` | Photos, Jack’s video, and the self-hosted fonts (SIL Open Font License, see `OFL-*.txt`) |

Typography: headlines in Fraunces (Midnight and Daylight) or Geist (Edlow Blue), body text in Geist, labels and numbers in Geist Mono. All are free fonts, hosted on the site itself (no requests to Google).

## Before this goes live as the real site

- Photos and video are now stored in `assets/img` and `assets/video` (copied from edlow.com), but they are low resolution. Replace them with the originals, keeping the same file names.
- When the site moves to its real address, update `SITE` in `tools/build.rb` and the share-image address in `index.html`, then rebuild.
- The logo mark is a redraw. Replace it with the official logo file.
- The contact form shows a thank-you message but does not send anything yet.
- Remove the `noindex` tag and the style switcher.
- A podcast section is still to come.
- The "Transport services from Russia" page repeats edlow.com, which looks several years old (for example, it describes shipments under the U.S.–Russia HEU Agreement, which ended in 2013, and Edlow East-West in Saint Petersburg). Have Edlow confirm what is still current, and whether the page should stay, before launch.
