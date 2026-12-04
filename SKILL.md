---
name: military-service-history
description: Research one person's military service from primary records and turn it into a family history web page (map of the voyage or campaign, diary transcription, archive of photos, records and clippings). Covers U.S. Navy, Army, Army Air Forces and Marine Corps in World War II, and the U.S. Air Force in the Cold War. Use this whenever the user wants to trace a relative's wartime service, find someone in muster rolls, morning reports or unit records, collect ship or unit photos and newspaper clippings with citations, or build or extend a service-history page for a grandfather or other relative. Trigger even if they only name a relative, a ship, a unit, a diary, a service number or a discharge paper and ask "what can we find?".
---

# Military service history: research and page

This skill captures a workflow that was run end to end once, for a Navy enlisted man in World War II. The result was a research folder with a manifest, and a single-page site built from the family's diary and the records found.

The work has three phases. They are separable: the user may want only one. Ask which, if it is not clear.

1. **Intake** — what the family already has.
2. **Research** — collect records, photos and clippings into an assets folder with a manifest. See `references/research.md`.
3. **Page** — build or extend the page from the family's material, the timeline and the assets. See `references/page.md`.

Publishing the page is outside this skill. It is the user's choice where and how; if they ask, treat the page as private family material by default (not indexed, not public) and say so.

Read the branch guide before you search:

| Branch | Guide | Status |
|---|---|---|
| Navy | `references/navy.md` | Tested end to end |
| Army (ground) | `references/army.md` | Sources checked against the archives' pages; catalog method tested; not yet run on a person |
| Army Air Forces | `references/army-air-forces.md` | Same as Army |
| Marine Corps | `references/marines.md` | Run end to end on one enlisted Marine, WWII |
| Air Force, 1947 on (Cold War) | `references/air-force.md` | Sources checked; catalog series read; not yet run on a person |

When a guide turns out wrong or thin, fix it after the work with what was actually tested. Each guide says what was verified and how.

## The one rule that matters most: never guess

This is family history. A wrong date, or the wrong man with the same name, gets repeated at funerals and reunions for decades, and nobody checks it again. So:

- For every file, record where it came from and what the source itself says it shows.
- Say plainly whether you read a page yourself, a subagent read it, or only text recognition did. These are different levels of trust.
- If a date, place, ship, unit or caption is uncertain, say so in the manifest and in the caption. "Date unknown" is a good caption. Exception: if the user asks that the page state the family's account as fact, do that on the page and keep the doubt in the manifest (see `references/page.md`).
- When sources disagree (the diary says the 20th, the action report says the 21st), report both. Do not pick one quietly. Put disagreements at the top of the manifest where the user sees them first.
- When an earlier finding of yours turns out wrong, say so and correct the manifest. In the first project the answer to "was he aboard on commissioning day?" was first no, then yes: he was on a separate roll kept by a sub-unit.
- Do not invent details to make something look complete. A re-created ID tag on the first page leaves off blood type and tetanus date because they were not known, and carries a visible "re-creation" label.
- A name search that finds nothing is not proof of absence. Say what was searched, how good the text recognition was, and what that record type leaves out (a ship's muster roll lists enlisted Navy crew only, for example).

## Privacy

The person researched and their family are private individuals. Keep their details in the project folder and the manifest. Do not copy names, service numbers, hometowns or family photos into this skill's files, into commit messages in shared repos, or into requests to outside services beyond the search itself. Examples in this skill are deliberately generic.

## Phase 1: intake

Before searching, get what the family has. A few facts cut the search from thousands of pages to a handful:

- Full legal name with middle name. Nicknames do not appear in rolls. Read names back to the user: a typo at intake shows up later as a false conflict.
- Branch and era, and ship or unit if known. An airman of World War II was in the Army Air Forces; from September 1947 it is the separate Air Force, with different records.
- Whether the person is living, and when they left the service. Records under 62 years old are not public: the veteran or a close relative has to ask for them (see `references/air-force.md`). If the person is living, the work is done with them, not about them.
- Service or serial number, if any paper shows it. This is the best single key: text recognition mangles names but often gets numbers.
- Hometown and county. The hometown paper is usually the richest source about the person rather than the unit.
- Enlistment and discharge dates and places, even approximate.
- What they hold: diary, letters, photos, discharge paper, medals, a portrait. Ask for scans laid flat and in focus; phone photos of prints add blur.
- The timeline as the family tells it. Treat it as claims to check, not facts. For each claim ask how sure the family is and who said it; first accounts get corrected.
- How the page should treat family statements: as fact, or with their source shown.
- Check the name, age and birth date on every document the family gives you. A same-named father's or son's paper is an easy mistake.
- A headstone application (DD Form 1330) or a draft card made at discharge can give the service number and dates when there is no discharge paper.

If the number is not known, the first research goal is to find it (a roll, an enlistment database, the hometown paper, the discharge paper). For the Army and Army Air Forces the discharge paper matters most, because many personnel files burned in 1973.

Create the working folder where the user wants it (ask; do not assume). Suggested layout:

```
<project>/
  <slug>-assets/     research output + manifest.md
  <slug>-site/       the page (its own git repo if the user wants one)
```

## Phase 2: research

Read `references/research.md` for the rules, the folder layout, the manifest format and the order of work. In short:

1. Establish the frame: the unit's or ship's official outline, so you know where it was and when.
2. Find the person in the records by name and number.
3. Follow the chain backward and forward: each "received from" and "transferred to" line names the next record to search. In the first project this traced a man from the recruiting station through recruit training and two schools to his ship, with matching dates at each hand-off.
4. Collect photos (public-domain government photos first), then newspapers (hometown first).
5. Write the manifest as you go, and a "leads not downloaded" list.

Prefer public-domain U.S. government material. Take only what is legally accessible, and cite it in full. Do not scrape paywalled sites, do not spoof a browser to get past a block, and do not call a site's internal API when it refuses automated clients. When a site blocks scripted downloads, read captions in the browser, look for the same image on Wikimedia Commons, and list the rest as leads for the user to fetch by hand.

## Phase 3: the page

Read `references/page.md`. The page is one self-contained HTML file with its content held in data lists at the top of its script, so adding a record or a photo is one line.

There is no template bundled, because the first page is full of one family's details. If the user has an earlier page made this way, ask for its path and copy its structure, replacing every piece of content. Otherwise build from the description in `references/page.md`.

If the page started life as a published artifact, the user may say not to edit it. Then the research phase only produces the folder and manifest, and a later step adds them. Once the page lives in the user's own folder, edit it there when asked.

Every time you change the page: check it locally at desktop and phone widths and read the console for errors. A "try this" request means build it locally, show it, and ask before it goes anywhere else.

## Working with the user

- **Ask every question with the question tool** (`AskUserQuestion`), not in plain text. This covers intake, which phase to run, folder location, whether to download or show an item, how to treat family statements, and any choice between options. Give 2–4 concrete options, put the recommended one first, and make each question stand alone (name the item or record it is about), because the user may see only the question card. Batch related questions in one call, up to four. If the tool is not available, ask in plain text with numbered options.
- Report what was found, what was not, and what was not checked. Lead with the answer.
- When the user sends a photo or a document, look for what it can date or confirm (a uniform stripe, a letterhead, a stamp) and say how sure you are. Leave and furlough dates from the rolls can date family snapshots.
- Check a souvenir's story against the whole route before captioning: it may fit several places he served.
- Material from the family can be personal or bawdy. Whether it goes on a family page is the user's call; say what it is and ask once.
- Requests to physical archives (personnel files, unit history files) are forms the user submits. Give them the exact identifiers to put on the form; do not submit for them.
- Keep the manifest current. It is the hand-off document between sessions.

## Bundled files

- `references/research.md` — rules, folder layout, manifest format, order of work, reading scans.
- `references/navy.md`, `army.md`, `army-air-forces.md`, `marines.md`, `air-force.md` — where each branch's records are and how to search them.
- `references/catalog.md` — working with the National Archives catalog: search, image links, finding one name in a very large file. Shared by all branches.
- `references/page.md` — page structure, data lists, how to add each kind of item, pitfalls.
- `scripts/ocr.swift` — local text recognition (Apple Vision, macOS) for page scans.
- `scripts/iiif_dl.sh` — download a range of page images from a catalog image path.
- `scripts/find_name.sh` — search text-recognition output for a surname, given names and a number.
