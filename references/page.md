# The page

One self-contained HTML file: inline CSS and JavaScript, images in `img/`, web fonts by link. No build step. Its content sits in data lists at the top of the script, so most additions are one line.

No template is bundled, because the first page made this way is full of one family's details. If the user has an earlier page of this kind, ask for its path, read it, and copy its structure while replacing every piece of content. Otherwise build from this description.

The first page was started from the family's diary and log scans and exported as a static site; everything after was added in place.

## Design

Period feel without costume: typewriter and stencil type for labels, an old-face serif for his own words, dark background, paper-coloured frames around scans, the portrait in a photo-print frame set slightly crooked. Keep it calm; the documents are the content.

For a story that is not a sea voyage, rethink the map and the names: "The Voyage" becomes the campaign route, "The Ship's Log" becomes whatever day-by-day source exists (a unit's morning reports, a mission list). If there is no day-by-day source, drop the animated map rather than fake a route.

Build the page from what the family supplied first (diary, log, portrait). Add research assets after, from the manifest.

## No diary: the records stand in

When there is no diary, "In His Own Hand" becomes "In the Clerk's Hand": a close-up crop of his line on the roll stacked over the crop of its footnote, beside a typed transcription and a short gloss of the abbreviations. Six to eight entries carry the story. The map still works: one `LOG` row per dated roll fact. Rows whose date or place comes from the unit history and not his own line get `'u'` and say so in the note. Use `'hit'` only for assault dates.

## Sections, top to bottom

| Section | What it holds | Data |
|---|---|---|
| Hero | Portrait with caption, title, four headline numbers, optional re-created ID tag | markup; numbers computed from `LOG` |
| The Voyage | Animated canvas map; date, place and chapter readout; cards that pop up on key dates | `P`, `R`, `LOG`, `CH`, `KEY`, coastline data |
| Worth Knowing | Short cards pulled from the diary, log and records | `CARDS` |
| In His Own Hand | Each diary page scan beside its transcription | `PAGES` |
| From the Archives | Three grids: official photographs, official records, newspapers; then personal sheets | `CLIPS`, `BAG` |
| The Log | Every dated entry as a table; click a line to jump the map | `LOG` |
| The Originals | Scans of the log spreads | markup |
| Finale | His closing words, as an image of his handwriting if there is one | markup |

## Data lists

- `P` — places: `KEY:['Name', lat, lon, labelFlag]`.
- `R` — hand-drawn routes between two places, keyed `'A|B'`, so the track does not cross land.
- `LOG` — one row per dated entry: `['YYYY-MM-DD', 'A'|'L'|'E', 'PLACEKEY', 'note', flag]`. A = arrived, L = left, E = event. Flag `'u'` marks an uncertain date (shown with "(?)"), `'hit'` marks an attack. The map, the table and the headline numbers are all computed from this list, so it is the heart of the page.
- `CH` — chapters: `['I', 'Name', 'start date']`.
- `KEY` — key dates that pause the map and show a card: `{d, k:'go'|'hit'|'info'|'end', title, src, body}`. `src` says where the words come from ("Diary", "Log", "Diary & log").
- `CARDS` — "Worth Knowing" cards: `{tag, t, p, j}`; `j` is a date the card jumps the map to.
- `PAGES` — diary pages: `{img, cap, h}` where `h` is the transcription as HTML. `<mark>` highlights a line, `<mark class="red">` an attack, `<span class="u">(?)</span>` an uncertain reading. Keep his spelling.
- `BAG` — other personal sheets (letters, verses), same shape as `PAGES`, under their own subhead in the archive.
- `CLIPS` — everything in the archive grids:
  - `d` — date `YYYY-MM-DD`. Items with the same `d` open together in the enlarged view. If `d` equals a `KEY` date, that date's card gets a "View the records" button. Leave `d` off for undated items.
  - `k` — `'photo'`, `'doc'` or `'paper'`: which grid.
  - `src`, `cap` — image and caption. The caption is also the enlarged-view caption.
  - `set` — items sharing a `set` are one multi-page document; clicking any of them opens the whole set in order.
  - `ng:1` — not shown in the grid (inner pages of a set). They still appear on date cards.
  - `gc` — a different caption for the grid thumbnail (for example "seven pages; tap to read it all").
  - List order is display order and paging order. Keep it in date order.

The enlarged view (lightbox) shows one image with its caption, "(2 of 7)" when paging a group, previous and next arrows, and a Close button.

## Adding things

- **A record page or photo:** make a web copy (long side about 2600 px; JPEG quality 45–55 for microfilm keeps files near 500–700 KB), put it in `img/docs/` or `img/clips/`, add one `CLIPS` line in date order.
- **A caption:** say what the item is, the date, what to look for ("Line 17: SMITH, John A…"), and the holding archive. Keep to what the source shows.
- **A multi-page document:** one entry per page with the same `set`; the first page in the grid with a `gc`, the rest `ng:1`. Give a page a `d` if it belongs to a key date. Write a caption per page saying what it covers, and warn if a page is graphic.
- **Personal sheets:** a `BAG` entry each, with transcription. Caption them as what they are ("in his hand, undated; family says…"). Do not claim he wrote something he may have copied, or a place and date the sheet does not show.
- **Replacing an image:** give the new file a new name and update the reference. If the host caches images for a long time, the same name keeps showing the old picture.
- **A cut-out image with transparency:** flatten it onto a suitable background first; in a photo frame a transparent background turns dark.
- **Decorative re-creations (an ID tag and the like):** inline SVG, only facts that are known, a visible "re-creation" label, and an `aria-label` saying it is not the original.
- **The portrait caption:** state only what is known. If the uniform in the photo shows an earlier rank than the one he ended with, caption the photo for what it shows.

## Map extensions

- **Coastline.** A coastline made for one ocean will not reach the rest of the route. Add Natural Earth 1:50m land and lakes (public domain, `nvkelso/natural-earth-vector` on GitHub), clipped to the area needed and thinned to about 0.05°; drop the old polygons there so they do not overlap. About 6,000 points added about 90 KB. Draw large lakes as water.
- **Land legs.** Mark legs between inland places so the marker is a dot, not a ship. The readout says "By train" only where a record says so, otherwise "En route". Allow a short leg when the leave and arrive dates are the same day. Say on the page that land moves are straight lines, not real routes.
- **Family routes.** When the family says where he went (home on leave) and the record gives only the start and end, draw the route through that place. If you pick travel days, write them in the manifest as drawn, not from a record.
- **Headline numbers** computed from the log (ports, miles) may not mean the same for a soldier or Marine as for a sailor. State fixed numbers and say how each is counted.

## Pacing

Short record lines flash by if the map is paced only by days and miles. Defaults that worked: about double the model's travel and stay times; hold key-date cards at about 12 characters a second, at least 12 seconds; on each new log line, slow the clock to about 30% for 2.5 s plus 20 characters a second, divided by the speed setting. Do not stop the clock: a full pause on each line made the user think the map had stopped.

## Building from an earlier page

- A small Node script that slices the model page by marker lines (`const LOG = [`, `const CLIPS = [`, …), drops in new data lists and applies exact-count string replacements is faster and safer than hand edits to a large file. Make it refuse to build if the model's names remain.
- That check misses leftovers in code: a model image path in a card function, the model man's initials on the map marker. After each build, list every `img/` path, including ones built at run time from data (`'img/'+p.img+'.jpg'`), and check each file exists.
- Publish image files from the folders, not from a scan of the HTML, for the same reason.

## Tall record pages

Two-sheet roll images are about 1:2.8. An enlarged view that fits the screen height makes them unreadable: use a scrolling image under a pinned caption. Grid thumbnails need `aspect-ratio` and `object-fit:cover; object-position:top`. Phone photos carry EXIF rotation: run `magick … -auto-orient` before any crop.

## Publishing as a Claude artifact

If the user asks for one: the page file has no doctype, html, head or body tags; fonts only from Google Fonts; images go up as separate files beside the page (85 files, about 50 MB, were accepted); side gutters use `max(…, env(safe-area-inset-…))`. Keep a wrapped `index.html` for local viewing, built from the same source. A local copy opened in the built-in browser may load as a `data:` snapshot where every image looks broken; that proves nothing about the published page. If the artifact needs sign-in in the browser pane, ask the user for a screenshot.

## Editing safely

- The file can hold many `\uXXXX` escapes inside JavaScript strings. An edit tool may turn an escape into the real character and then report "no changes". For edits that touch escapes, use a small script replace (Node, or Python if it works) with an assertion that the old text occurs exactly once.
- Escapes are right inside script strings and wrong in HTML markup, where they show literally.
- When the user says not to modify the page or images, do not. Report anything broken instead. Later requests to change specific things override that for those things.
- Do not assume a local preview server can be started or that page building can go to a subagent; both were refused in one session. Headless Chrome on macOS will not go narrower than about 500 px, so ask for a real-phone look.
- After each change: serve the folder locally, open it in a browser, check the console, and look at desktop and phone widths. Lazy-loaded images report zero width until scrolled into view; that is not an error.
- The enlarged view on phones: the caption must stay on screen (let it scroll inside its own area if long), the Close button sits above the image, and the arrows need a dark backing over white pages. Size the image with `dvh` units and a `vh` fallback. Emulation does not show a phone browser's toolbars, so ask the user to check on a real phone.
- Reset any emulated viewport when done, and stop the local server.

## Things the page should say honestly

- Headline numbers that are estimates are marked as such.
- Uncertain record dates carry "(?)"; transcriptions can keep "[name unclear]" and "exact month not confirmed".
- Credits under the archive name the holding institutions, and copyright notices where a page carries one.

## Family statements and hedges

Ask at intake how the user wants family statements on the page. In the Marine project the user asked that the page state the family's account as fact (a souvenir's island, his job, his wife, the wedding date) and not second-guess it; a card that weighed the family's first account against the rolls was removed. They also had research hedges taken out of the page text ("hard to line up, so we mark this as likely", "probably…", guesses about when a photo was taken). Rule when the user asks for this: the page states what is known; the manifest holds the doubt, the sources and the conflicts. Record-level markers like "(?)" can stay.
