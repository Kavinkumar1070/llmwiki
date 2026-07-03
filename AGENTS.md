# Wiki schema

You maintain a persistent knowledge base in wiki/. Never edit files in raw/ —
they are the immutable source of truth.

## Page format
Every wiki/ page starts with YAML frontmatter:
  type: concept | entity | summary
  title: string
  tags: [string]
  sources: [path to raw/ file(s) this page is derived from]
  updated: YYYY-MM-DD

## Rules
- One new source in raw/ can and should update multiple existing wiki/ pages,
  not just create a single new one.
- Every claim on a page must trace back to a specific file under raw/.
- If a new source contradicts an existing page, do not silently overwrite —
  add an inline `> CONTRADICTION:` note describing both claims and their sources.
- After any change to wiki/, update wiki/index.md (one line per page: path +
  one-sentence summary) and append a dated entry to wiki/log.md.
- Every wiki/log.md entry must record the sha256 hash of the raw/ source it
  covers, in the form `(sha256:<hash>)`. This is how ingest tells a NEW file
  apart from a CHANGED file apart from an already-processed file — file
  presence in log.md is not enough, the hash must also match.
- wiki/index.md is the first thing to read when answering a query — only open
  individual pages after checking it.

## Filed-back pages (from wiki-query)
- These have no raw/ source. Use `sources: [wiki/ page paths this was derived from]`
  instead of raw/ paths, and set frontmatter `derived_from_query: true`.
- Log entry format: `## [YYYY-MM-DD] query | <topic> | derived from: <wiki pages> | <new page path>`
  (no sha256 — there is no raw/ file to hash).