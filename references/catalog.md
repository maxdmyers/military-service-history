# Working with the National Archives catalog

Shared by all branches. Everything here was done by hand in December 2026 on Navy muster rolls, and re-checked the same month on Army morning reports. Sites change; if a method fails, look at the site before deciding a record is gone.

## Search

- A record page is `https://catalog.archives.gov/id/<NAID>`.
- **Name search.** Search the full name in quotes, surname first: `"Smith, John Arthur"`. The catalog searches the text extracted from scanned pages, so this can find file units that name the person. It found typed rolls. It did not find machine-printed lists. It also returns other people with the same name. A miss means little; a hit is a page to open and read.
- **Search by number too.** Where a record has a number column (service or serial number), search the number on its own. Text recognition reads digits better than names; on Marine rolls this found months the name search missed.
- **The hit list inside a file unit** follows the last query run on the search page, not always the `q` in the file-unit URL. Run the search page first, then open the file units. "Image # N" in the viewer is file index N−1.
- **Search inside one series.** Add `ancestorNaId=<series NAID>` to a search. To list a station's, ship's or month's file units by title:
  `https://catalog.archives.gov/search?title=%22<words>%22&ancestorNaId=<series NAID>&levelOfDescription=fileUnit&limit=100&sort=title%3Aasc`
- Big series are split into many file units by month, and sometimes by letter range or roll number.
- Searching inside a file unit with `?q=` lists every image that matches any word. For a common surname that is hundreds of images and not useful.
- Use the browser and read the page text. The result list gives title, NAID and container or roll number.

## Images

- Open the record page in the browser and read the thumbnail `src` values. Two forms were seen:
  - older scans: direct files under `https://catalog.archives.gov/medialz/...jpg`
  - newer scans: IIIF, `https://catalog.archives.gov/iiif/3/<encoded path>-00000.jpg/full/150,/0/default.jpg` (some paths end `.tif`; some series start numbering at 00001)
- For IIIF, replace `150,` with `1600,` for text recognition or `max` for the full scan. Plain `curl` with its default user agent works. Image numbers are zero-padded and run in file order.
- `scripts/iiif_dl.sh` downloads a range, or every Nth image, from a path.
- **Cropped regions.** Replace `full` with `pct:x,y,w,h` to fetch only part of a page, for example `pct:0,48,100,9` for a band across the middle. Cheap for sampling headings.
- **A wrong path does not fail loudly.** A guessed IIIF folder returned HTTP 200 with a 5 KB placeholder image. Always read the real path from the record page, and check file sizes after download.

## Not allowed, do not retry

- Calling the catalog's internal API from a script or from page JavaScript.
- Sending a fake browser user agent.

Both were refused. Navigate and read instead.

## Finding one name in a very large file

A big station's monthly file can run to 1,500 pages or more. Downloading all of it is wasteful. This worked:

1. **Learn the order.** Sample every 40th image at 1600 px and run text recognition. Look at the surnames or dates at the top of each sample. Files are usually alphabetical within a month, or in date order across years. Some hold two alphabets or two letter-range parts.
2. **Narrow.** Sample every 8th image in the stretch where the name or date should be.
3. **Search.** Download every image in the narrow range (20–30 pages) and search for the surname with the given name, and for the number. `scripts/find_name.sh` does this.
4. **Read.** View the hit page at reading size. Then crop the person's line from the `max` image and read the crop. A whole page shrunk to fit is often not legible enough to trust a digit.

Check the months on either side and say what you found there, including "no entry, as expected".

## Sampling headings

When a name search misses a month, find the unit instead. Fetch only the band of each page where a heading sits (a `pct:` region, see Images) for every 12th–25th image, and read the unit names and dates. A 500-page volume maps in about a minute. Then read the stretch for his unit in full.

Notes:

- On machine-printed lists the number sits in ruled columns, so text recognition returns it in pieces and a number search finds nothing. Search by surname and given name there. On typed pages the number comes through whole and is the better key.
- Typed carbons misread in predictable ways (M/N, E/B, 5/3). Search with loose patterns, then confirm on the image.
- Some forms split one entry across the upper and lower halves of the page, matched by line number. Read both halves of the same line.
- Clerks made slips. One page had two digits of a service number wrong. Match on name, rank or rating, and context too.

## Local tools (macOS)

- `scripts/ocr.swift` uses Apple Vision. Build once with `swiftc -O ocr.swift -o ocr`. It returned nothing on very large images (about 3900 x 6400); shrink to 3000 px on the long side first. It also returned little on tall two-sheet pages (about 1600 x 4400): split them into top and bottom halves first. `scripts/find_name.sh` then sees two text files per page (`-0`, `-1`); report hits with the half.
- `sips` resizes, crops (`-c height width --cropOffset y x`) and converts images.
- If `python3` on the PATH is broken or shimmed, use `/usr/bin/python3 -I`. Do not assume an imaging library is installed.
- If `ls` or `grep` are aliased, use `/bin/ls` and `/usr/bin/grep` for predictable output.
- Under zsh, always write multi-step shell work to a script file and run it with `bash`. zsh breaks `name(){…}` when an alias of that name exists, and does not word-split `$v` in `set -- $v`.
- Write to a new output folder rather than clearing an old one; bulk removals may be blocked.
- Long in-page scripts in the browser time out at about 45 seconds. Store results on `window` and read them in a second call.
- The browser tab is shared with subagents. Open a separate tab for the main session's own lookups.
