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

## What's in it

| File | What it is |
| --- | --- |
| `index.html` | The homepage |
| `services/<name>/index.html` | Six service pages (front end, back end, licensing, equipment, isotopes, spent fuel returns) |
| `assets/site.css` | The shared design: colours for all three styles, fonts, layout |
| `assets/site.js` | Shared behaviour: menu, animations, style switcher, globe, video, contact form |
| `tools/build-services.rb` | Builds the six service pages. Edit the text in this file, then run `ruby tools/build-services.rb` |

Typography: headlines in Fraunces (Midnight and Daylight) or Geist (Edlow Blue), body text in Geist, labels and numbers in Geist Mono. All are free Google Fonts.

## Before this goes live as the real site

- Photos and video are loaded from edlow.com and are low resolution. Swap in the originals and host them with the site.
- The logo mark is a redraw. Replace it with the official logo file.
- The contact form shows a thank-you message but does not send anything yet.
- Remove the `noindex` tag and the style switcher.
- A podcast section is still to come.
- edlow.com also has a "Transport Services from Russia" page that is not included here; decide whether it belongs on the new site.
