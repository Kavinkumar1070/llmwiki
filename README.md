# LLM Wiki on Codex CLI (GPT-5.4 / Azure OpenAI)

An implementation of Karpathy's LLM Wiki pattern — a persistent, compounding
markdown knowledge base maintained by the LLM instead of RAG — wired up to
run on Codex CLI against an Azure OpenAI GPT-5.4 deployment.

## Folder structure

```
my_wiki/
├── AGENTS.md              <- schema Codex reads automatically (page format, rules)
├── raw/                    <- drop immutable source files here
├── wiki/                   <- LLM-maintained pages (index.md, log.md, + generated pages)
├── codex-skills/           <- the three operations, installed globally by install-skills.sh
│   ├── wiki-ingest/SKILL.md
│   ├── wiki-query/SKILL.md
│   └── wiki-lint/SKILL.md
├── .env.example            <- template for your Azure credentials (copy to .env)
├── .gitignore               <- excludes .env from version control
├── install-skills.sh        <- one-time: copies codex-skills/ into ~/.codex/skills/
└── run-codex.sh              <- loads .env, configures Azure, launches codex
```

## One-time setup

1. Install Codex CLI if you haven't already:
   ```bash
   curl -fsSL https://chatgpt.com/codex/install.sh | sh      # macOS/Linux
   # Windows (PowerShell): irm https://chatgpt.com/codex/install.ps1 | iex
   ```

2. Install the three wiki skills globally:
   ```bash
   chmod +x install-skills.sh run-codex.sh
   ./install-skills.sh
   ```

3. Set up your Azure credentials:
   ```bash
   cp .env.example .env
   ```
   Edit `.env` and fill in `AZURE_OPENAI_BASE_URL` (the full endpoint URL from
   Azure AI Foundry -> Keys and Endpoint), `AZURE_OPENAI_DEPLOYMENT`, and
   `AZURE_OPENAI_API_KEY` with your real values. Never share or commit this
   file — rotate the key immediately if it's ever exposed.

## Every time you want to use it

```bash
./run-codex.sh
```

This loads `.env`, writes the Azure provider block into `~/.codex/config.toml`,
and launches `codex` in this folder — no ChatGPT sign-in prompt.

Inside the Codex session, use plain language:
- `ingest the new files in raw/` — triggers wiki-ingest
- `what do we know about <topic>` — triggers wiki-query
- `lint the wiki` — triggers wiki-lint

## Notes

- `wiki/log.md` tracks a sha256 hash per ingested source, so editing a file
  in `raw/` and re-running ingest correctly picks up the change instead of
  skipping it as "already processed."
- Skills are global (`~/.codex/skills/`) — if you create additional wiki
  projects elsewhere, you only need `AGENTS.md`, `raw/`, and `wiki/` in the
  new folder; re-run `install-skills.sh` only if you've edited a skill.
- Never commit `.env` — `.gitignore` already excludes it. Only `.env.example`
  (with placeholders) is safe to share or commit.
- Your Azure **deployment name** is often different from the underlying
  model name (`gpt-5.4`) — check your Azure AI Foundry resource's
  Deployments tab if `run-codex.sh` throws a 404 or "model not found" error.
