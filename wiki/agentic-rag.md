---
type: concept
title: Agentic RAG and Vector Search
tags: [rag, agentic-rag, retrieval, vector-search, 2026]
sources: [raw/RAG complete guide.pdf, raw/4 Types of Vector Search in RAG.pdf, raw/GenAI_RAG_Agents_Multiagent.pdf]
updated: 2026-07-01
---

# Agentic RAG and Vector Search

The updated guide adds a 2026 framing where retrieval is no longer always a fixed one-shot stage before generation.

## Agentic RAG

- The LLM decides whether retrieval is needed for a given query.
- Agents can re-query when the first retrieval pass leaves gaps, enabling multi-hop retrieval.
- Tool-calling loops can replace a fixed retrieve-then-generate pipeline.
- The guide links this shift to frameworks such as LangGraph, LlamaIndex Agents, and custom agent loops.
- The source frames this as a way to avoid unnecessary retrieval on simple queries while improving multi-part question handling.

## Vector search types

- Exact nearest neighbor (ENN) search compares a query vector against the full dataset to return the true closest matches.
- Approximate nearest neighbor (ANN) search partitions or indexes the dataset to return a close-enough match faster on large datasets.
- Semantic search emphasizes meaning and intent by comparing dense text embeddings.
- Sparse vector search emphasizes non-zero lexical features and is suited to sparse representations such as TF-IDF-style data.
- Dense search uses vector similarity and is strongest for semantic or paraphrase matching.
- Sparse search uses lexical methods such as BM25 or TF-IDF and is strongest for exact terms, IDs, and codes.
- Hybrid search combines dense and sparse retrieval to improve recall.
- Multi-vector search uses token-level vectors in a ColBERT-style setup for higher accuracy at higher storage and compute cost.

## 2026 stack additions

- Turbopuffer is listed as a new vector database entrant with serverless, object-storage-backed positioning.
- Braintrust is listed as a new evaluation entrant combining eval workflows with prompt versioning.
- The guide explicitly frames these as additions to earlier options, not replacements.

See also: [Retrieval-Augmented Generation (RAG)](rag.md), [RAG optimization](rag-optimization.md), [RAG evaluation](rag-evaluation.md), [Vector search techniques in RAG](vector-search-techniques.md), [Agent types and multi-agent architectures](agent-types-and-multi-agent.md).
