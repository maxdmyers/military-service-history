# U.S. Navy

Status: tested end to end in December 2026 on one enlisted man who served in a ship's crew. Read `catalog.md` first for how to search and download.

## Muster rolls and reports of changes (Record Group 24)

Series: "Muster Rolls of U.S. Navy Ships, Stations, and Other Naval Activities" (series NAID 594996). Scanned from microfilm; public domain. Ships, schools, training stations, receiving stations and hospitals all have them.

- **Quarterly muster rolls** list every enlisted man aboard on the last day of the quarter: name, service number, rating, date of enlistment, date first received aboard.
- **Reports of changes** are monthly and list only men with a change: received (REC), transferred (TRAN), change of rating (C.R.), and so on. These are the pages that tell the story. On the common form, columns 1–5 (name, service number, rating, enlistment date and place) are on the upper half of the page and columns 6–9 (branch, change, date, where from or to) are on the lower half, matched by line number.
- **Who is not on them:** officers, Marines, and Army troops carried as passengers. A man the diary mentions may be missing for that reason.
- **Sub-units keep their own rolls.** A transport's boat group, for example, had pages separate from the ship's company. Search the whole file before saying a man was not aboard.
- **Ratings worth knowing:** AS apprentice seaman, S2c/S1c seaman, F3c/F2c/F1c fireman, then the petty officer ratings (MoMM, GM, RM and so on) with class 3c to 1c. V-6 is a Naval Reserve class; USNR is the reserve.
- **The chain.** A recruit's first entry reads "REC … NRS <city>" (the recruiting station) on the training station's roll. Then "TRAN … <school>", and that school's roll shows "REC" from the training station on the same date. Then the next school or receiving station, then the ship. When the out-date and in-date match, you have the right man. Each step is a different file unit; find it by title in the series.
- Big training stations are split by month and letter range, about 1,500 pages a month. Use the sampling method in `catalog.md`.

## War diaries, action reports, ship histories (Record Group 38)

- Series "World War II War Diaries, Other Operational Records and Histories". Search the catalog for the ship name; file units are titled like "USS <NAME> - War Diary, <dates>", "… Report of operations in the invasion of …", "… War History".
- War diaries give day-by-day position and events. Action reports give a timed log of each operation, a casualties section, and the embarked units.
- The ship's own **war history** is a short narrative, often written by the ship's public information officer at the end of the war. The Navy Department's later typescript ship history may be adapted from it, and may not be online in full.
- The Dictionary of American Naval Fighting Ships (DANFS) entry is the standard outline. It can disagree with the ship's own records on dates and casualty counts. Report both.

## Photos

- **Naval History and Heritage Command** (history.navy.mil): authoritative captions and catalog numbers (NH, 80-G, 19-N series). It refuses scripted downloads and has refused automated browsing at times. Do not work around the block. Read captions when the page loads; list high-resolution files as leads for the user to download by hand.
- **Wikimedia Commons**: often holds full-size copies of the same Navy photos with the catalog number in the description. Use its API to get the original file.
- **NavSource** (navsource.net / navsource.org): per-ship photo pages, medium resolution, with credits and catalog numbers. Plain `curl` works. Record the credit line exactly; some photos are private contributions, not government work.
- Bureau of Ships photos (19-N) show the ship at the builder or after overhaul and usually carry an exact date. Use the source's date, not the event you think it shows.

## Newspapers

- **Hometown paper first.** Check whether the local library or historical society has a digitized, name-searchable archive. Small-town papers printed enlistments, promotions, school results, letters home, leave and discharge. In the first project one weekly paper gave seventeen items.
- **Library of Congress, Chronicling America**: free; coverage varies by state and year.
- **Internet Archive**: full-text search across scanned newspapers and books. Good for wire stories about the ship (delayed "now it can be told" releases) and for port arrival lists of returning transports.
- Paywalled archives: do not scrape. List as leads.
- Wire stories repeat across papers; one clear copy is enough, with a note of the others.

## Personnel file

The records center's page on the 1973 fire lists losses for the Army and the Air Force only, so a Navy file should exist. The file is requested by form from the National Personnel Records Center. It holds enlistment and discharge physicals (which list marks, scars and tattoos), blood type, and the reasons behind transfers that the rolls only name.

## Uniform details useful for dating a photo

Non-rated men wore a branch stripe at the shoulder seam: white on the right for the seaman branch, red on the left for the fireman (engine room) branch. Petty officers wore a rating badge instead. So a red shoulder stripe on a man later rated as a machinist dates the photo to before his rating. This reading was the researcher's own in the first project and was not confirmed against a uniform reference; say so when you use it.

## The ID tag (if the user wants a re-creation)

From a Naval Historical Center FAQ (archived copy): under the May 1941 rule, Navy tags were Monel metal, 1.25 by 1.5 inches, perforated at each end, and carried the name, the service number (enlisted) or rank (officer), blood type, the letter T with the tetanus date, and the service (USN, USNR…), with a right index fingerprint etched on the back. A later wartime circular dropped the fingerprint, added an optional religion letter, a second tag, and chromed steel; the page gives no date for that change, and no line order or name format.

So a re-creation can show name, service number and service with confidence. Blood type and tetanus date come only from the personnel file; leave them off rather than invent them, and label the drawing as a re-creation.

## Passengers and embarked troops

- The ship's action reports and war diaries name the embarked units, usually down to regiment or battalion.
- Individual soldiers and Marines are traced through their own unit's records (see `army.md`, `marines.md`), not the ship's.
- To find where an unknown sailor served, a name search across all rolls on a subscription index (the user runs this) beats paging through one ship.
