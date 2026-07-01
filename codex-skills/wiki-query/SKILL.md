---
name: wiki-query
description: Answer a question using only the existing wiki/ knowledge base rather than re-reading raw sources. Use when the user asks a question about ingested content or says "query the wiki" / "what do we know about X".
---

# Wiki query

1. Read wiki/index.md first to find candidate pages.
2. Open only the relevant pages — do not re-read raw/ unless a wiki page is
   missing detail needed to answer.
3. Synthesize an answer, citing which wiki/ pages it came from.
4. If the synthesis is novel (a comparison, connection, or analysis not
   already captured on any page), propose it back to the user as a new
   wiki/ page. If approved, write it, update index.md, and log it exactly
   like an ingest operation.
