---
name: wiki-lint
description: Run a health check over the wiki/ knowledge base — orphan pages, broken links, unresolved contradictions, stale pages. Use when the user asks to "lint the wiki" or periodically after several ingests.
---

# Wiki lint

Check for and report (do not auto-fix without confirmation):
1. Orphan pages — no inbound links from any other page or from index.md.
2. Broken cross-links — links pointing to pages that don't exist.
3. Unresolved `> CONTRADICTION:` flags older than one ingest cycle.
4. Pages not updated in 90+ days that reference sources contradicted by
   more recent ingests.
5. Pages missing required frontmatter fields (type, title, tags, sources,
   updated).

Output a short report grouped by check, then ask the user which findings
to act on.
