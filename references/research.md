# Research: rules, layout, manifest, order of work

## Rules the user set (keep them unless the user changes them)

- Prefer public-domain U.S. government photos (National Archives, Naval History and Heritage Command, and their Army and Air Force equivalents).
- For newspaper pages, take only what can be accessed legally, and give a full citation: paper, date, page, and where it is held. Do not scrape paywalled content.
- Never guess. For each file, record where it came from and what the source says it shows. If the date, ship, unit or caption is uncertain, say so.
- Use only items that are actually about this person, this ship or unit, or its movements. A photo of a sister ship is not a photo of the ship.
- Download the highest resolution legally available. Keep the untouched download.

## Folder layout

```
<slug>-assets/
  manifest.md
  photos/                 ship or unit photos
  documents/              key record pages, one or two per timeline stop
    rolls-<surname>/      every roll page that names the person
  records/                full file units the key pages came from
  clippings-<hometown>/   hometown paper items that name the person
  clippings-national/     other papers
  _raw/                   untouched downloads; safe to delete later
```

File names carry the date and place so they sort and explain themselves:

- `<ship-or-unit>-YYYY-MM-DD-<place>.jpg` (unit or ship, date, place)
- `clip-<paper>-YYYY-MM-DD.jpg` (paper, date)
- `<surname>-YYYY-MM-DD-<what-it-shows>-<station>-report-of-changes.jpg` (person, date, what it shows, record type)

If a date is a guess from the file's position, put that in the name too (`-date-unverified`).

Full file units can be hundreds of pages. Ask before downloading a whole roll; usually only the pages that name the person are worth keeping. In the first project the user had the non-matching roll pages deleted. In the Marine project the working set reached 800 MB across 30 file units: keep working downloads in `_raw/`, copy each page that names him to `documents/rolls-<surname>/` as soon as it is read, and clear a month's `_raw/` pages once his line and its footnote are both read.

## The manifest

`manifest.md` is the hand-off document. Someone, or a later session, should be able to add items to the page from it without re-reading the sources.

Structure:

1. Title, date collected, one line per folder with counts.
2. **Read this first: facts that do not match the timeline as given.** Numbered. Each item gives the family's version, what the records say, and the sources. Include unresolved conflicts between sources.
3. What was confirmed about the person (a short paragraph with the exact wording of the key entries in quotes).
4. One table per folder.
5. Leads found but not downloaded, with why (blocked, paywalled, needs a request, not viewed).

Table columns:

| Column | Notes |
|---|---|
| File | file name |
| Source | catalog number or citation, with a link; for NARA give the NAID and the image number |
| What it shows | the source's own caption or the entry's wording, in quotes where possible |
| Date | flag if estimated |
| Timeline stop | which point of the story it belongs to |
| Confidence | High / Medium / Low, and how it was read: "read by me", "OCR only", "transcribed by subagent" |

When you correct something, change the manifest and say what changed and why. When you re-check a lead and it is still a dead end, add the date and what you tried, so nobody repeats it.

## Timeline file

Keep `timeline.md` beside the manifest: one row per dated fact, with the quote, the file, and how sure it is. The page is built from this file, not from the whole manifest. When the family states a fact the records do not show (where he spent a leave, a wedding date), add it as a row marked "family".

## Order of work

1. **Frame.** Get the official outline for the ship or unit (for ships, the Dictionary of American Naval Fighting Ships entry; for units, the official unit history or lineage). Compare it to the family timeline and note every mismatch.
2. **The unit's own records.** War diaries, action reports, a unit or ship history. These date the events. Pick one or two pages per timeline stop as "key pages" and keep the full file unit in `records/`.
3. **The person.** Search rolls by name and service number. Read the hits yourself on the image, at full size, before you state them. Quote the line.
4. **The chain.** Each roll entry says where he came from and where he went. Search those places' rolls for the same months. Stop when the entries stop adding facts.
5. **Photos.** Government photos of the ship or unit, with catalog numbers and the agency's own caption.
6. **Newspapers.** Hometown paper first: enlistment, promotions, letters home, leave, discharge. Then national papers for the ship or unit's actions and arrival lists.
7. **Leads.** Cruise books, yearbooks, unit associations, films, memoirs, personnel file requests.

Use subagents for wide, independent searches (for example the national newspaper sweep). Give them the rules above in the brief. Their results are not verified until you have looked; mark them so in the manifest.

## Reading scans

- Microfilm scans are noisy. Text recognition helps you find a page; it does not replace reading it.
- To read one line, crop a strip from the full-size image and view the strip. A whole page shrunk to fit is often not legible enough to trust a digit.
- Typed carbons and machine-printed lists misread in predictable ways (M/N, E/B, 5/3). Search with loose patterns, then confirm on the image.
- When a search finds nothing, list the nearest matches you did find, so the user can judge.

## Things outside the records

- **Personnel file.** The individual's file is at the National Personnel Records Center. It is requested with a form (online or SF-180). Give the user the name, branch, service number, enlistment and discharge dates and places. Ask for the complete file. Do not submit it for them. Check the current fee and wait time rather than quoting from memory.
- **Uniform and insignia in photos.** Useful for dating a portrait, but say when the reading is yours and not confirmed against a reference.
- **Family objects.** Letters, jokes copied out by hand, a portrait, a souvenir. In the manifest, describe them as what they are and note what the object itself shows. On the page, follow the user's rule on family statements (see `page.md`).
- **Family photographs.** Leave and furlough dates from the rolls can date a family snapshot. Put the reasoning in the manifest.
- **Two relatives.** When the family has two service pages built this way, the `LOG` lists can be compared for times both men were in the same place. Being at the same atoll or beachhead is not proof they met; say so, and name the records that could narrow it (the ship's action report, the landing plan).
