# The page

One self-contained HTML file: inline CSS and JavaScript, images in `img/`, web fonts by link. No build step. Its content sits in data lists at the top of the script, so most additions are one line.

No template is bundled, because the first page made this way is full of one family's details. If the user has an earlier page of this kind, ask for its path, read it, and copy its structure while replacing every piece of content. Otherwise build from this description.

The first page was started from the family's diary and log scans and exported as a static site; everything after was added in place.

## Design

Period feel without costume: typewriter and stencil type for labels, an old-face serif for his own words, dark background, paper-coloured frames around scans, the portrait in a photo-print frame set slightly crooked. Keep it calm; the documents are the content.

For a story that is not a sea voyage, rethink the map and the names: "The Voyage" becomes the campaign route, "The Ship's Log" becomes whatever day-by-day source exists (a unit's morning reports, a mission list). If there is no day-by-day source, drop the animated map rather than fake a route.

Build the page from what the family supplied first (diary, log, portrait). Add research assets after, from the manifest.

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

## Editing safely

- The file can hold many `\uXXXX` escapes inside JavaScript strings. An edit tool may turn an escape into the real character and then report "no changes". For edits that touch escapes, use a small Python replace with an assertion that the old text occurs exactly once.
- Escapes are right inside script strings and wrong in HTML markup, where they show literally.
- When the user says not to modify the page or images, do not. Report anything broken instead. Later requests to change specific things override that for those things.
- After each change: serve the folder locally, open it in a browser, check the console, and look at desktop and phone widths. Lazy-loaded images report zero width until scrolled into view; that is not an error.
- The enlarged view on phones: the caption must stay on screen (let it scroll inside its own area if long), the Close button sits above the image, and the arrows need a dark backing over white pages. Size the image with `dvh` units and a `vh` fallback. Emulation does not show a phone browser's toolbars, so ask the user to check on a real phone.
- Reset any emulated viewport when done, and stop the local server.

## Things the page should say honestly

- Headline numbers that are estimates are marked as such.
- Uncertain dates carry "(?)".
- Where the diary and the records differ, a card can say so.
- Credits under the archive name the holding institutions.
