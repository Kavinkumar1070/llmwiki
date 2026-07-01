---
type: concept
title: Agentic RAG and Vector Search
tags: [rag, agentic-rag, retrieval, vector-search, 2026]
sources: [raw/RAG complete guide.pdf]
updated: 2026-07-01
---

# Agentic RAG and Vector Search

The updated guide adds a 2026 framing where retrieval is no longer always a fixed one-shot stage before generation.

## Agentic RAG

- The LLM decides whether retrieval is needed for a given query.
- Agents can re-query when the first retrieval pass leaves gaps, enabling multi-hop retrieval.
- Tool-calling loops can replace a fixed retrieve-then-generate pipeline.
- The guide links this shift to frameworks such as LangGraph, LlamaIndex Agents, and custom agent loops.

## Vector search types

- Dense search uses vector similarity and is strongest for semantic or paraphrase matching.
- Sparse search uses lexical methods such as BM25 or TF-IDF and is strongest for exact terms, IDs, and codes.
- Hybrid search combines dense and sparse retrieval to improve recall.
- Multi-vector search uses token-level vectors in a ColBERT-style setup for higher accuracy at higher storage and compute cost.

## 2026 stack additions

- Turbopuffer is listed as a new vector database entrant with serverless, object-storage-backed positioning.
- Braintrust is listed as a new evaluation entrant combining eval workflows with prompt versioning.
- The guide explicitly frames these as additions to earlier options, not replacements.

See also: [Retrieval-Augmented Generation (RAG)](rag.md), [RAG optimization](rag-optimization.md), [RAG evaluation](rag-evaluation.md).
