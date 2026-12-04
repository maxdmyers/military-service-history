# military-service-history

A skill for Claude Code. It helps you trace one person's military service from primary records, and then build a family history page from what you find.

It was written after one full project: a U.S. Navy enlisted man in World War II. The Navy guide comes from that work. The other guides were checked against the archives' own pages but have not yet been used on a person.

## What it does

1. **Intake.** Asks what the family has: full name, branch and era, service number, hometown, papers, photos, a diary.
2. **Research.** Collects records, photos and newspaper clippings into a folder, with a manifest that says where each item came from and how sure the reading is.
3. **Page.** Builds a single HTML page: a map of the voyage or campaign, the diary beside its transcription, and an archive of photos, records and clippings.

The main rule is: never guess. Each item records its source. Each finding says if a person read the page or if only text recognition did. When two sources disagree, the manifest shows both.

## Branches

| Branch | Guide | Status |
|---|---|---|
| U.S. Navy, WWII | `references/navy.md` | Used on a full project |
| U.S. Army, WWII | `references/army.md` | Sources checked, not yet used |
| U.S. Army Air Forces, WWII | `references/army-air-forces.md` | Sources checked, not yet used |
| U.S. Marine Corps, WWII | `references/marines.md` | Sources checked, not yet used |
| U.S. Air Force, Cold War | `references/air-force.md` | Sources checked, not yet used |

Each guide marks its statements as tested, read on the archive's page, or seen only in a search result.

## Install

Clone the repository into your skills folder:

```bash
git clone https://github.com/maxdmyers/military-service-history ~/.claude/skills/military-service-history
```

Then tell Claude who you want to research and what you have.

## Tools

The scripts are for macOS.

- `scripts/ocr.swift` reads text from page scans with Apple Vision. Build it with `swiftc -O ocr.swift -o ocr`.
- `scripts/iiif_dl.sh` downloads a range of page images from the National Archives catalog.
- `scripts/find_name.sh` searches the text output for a surname, given names and a service number.

## Limits

- The records are those of the United States, and most are at the National Archives.
- Many Army and Air Force personnel files were lost in a fire in 1973.
- Records less than 62 years old are not public. The veteran or a close relative must request them.
- Archives change their sites. If a method fails, look at the site before you decide that a record is gone.
- The skill does not publish the page. Family history is private by default.

## Privacy

Keep the details of the person you research in your own project folder. Do not add them to this repository.

## Licence

MIT. See `LICENSE`.
