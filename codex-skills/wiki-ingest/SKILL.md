---
name: wiki-ingest
description: Ingest new source files from raw/ into the wiki/ knowledge base, updating cross-references, index.md, and log.md. Use when the user adds new files to raw/ or asks to "ingest", "process new sources", or "update the wiki".
---

# Wiki ingest

1. For every file in raw/, compute its current sha256 hash
   (`sha256sum raw/<file>`). Compare against the hash recorded in that
   file's most recent wiki/log.md entry (see log format in step 5):
   - No log entry for this path → NEW.
   - Log entry exists but hash differs → CHANGED.
   - Log entry exists and hash matches → up to date, skip it.
   Only files marked NEW or CHANGED proceed to step 2.
2. For each new/changed source:
   - Read it fully.
   - Identify every existing wiki/ page it should update (not just the
     "obvious" one — check for entities, related concepts, summaries).
   - Identify any new pages it requires.
   - Write/update those pages per the frontmatter schema in AGENTS.md.
   - Update cross-links between affected pages.
3. If a source contradicts an existing page, flag it with `> CONTRADICTION:`
   instead of overwriting, and surface it to the user before finalizing.
   For a CHANGED source specifically:
   - If the new content only adds information without conflicting with what
     a page already says, append/merge it into the relevant page(s) and
     add the file's new hash to sources — do not touch unrelated claims.
   - If the new content conflicts with an existing claim, do not overwrite;
     use `> CONTRADICTION:` citing both the old hash/claim and the new
     hash/claim, and ask the user which is correct.
4. Update wiki/index.md with one line per touched or new page.
5. Append one entry per ingested source to wiki/log.md, including the
   sha256 hash so future runs can detect edits:
   `## [YYYY-MM-DD] ingest | <source path> (sha256:<hash>) | <pages touched>`
6. If more than one reasonable way to file a source exists, ask the user
   before writing.