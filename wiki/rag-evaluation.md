---
type: concept
title: RAG Evaluation Metrics
tags: [rag, evaluation, metrics, observability]
sources: [raw/RAG complete guide.pdf]
updated: 2026-07-01
---

# RAG Evaluation Metrics

The guide recommends measuring RAG systems across retrieval, generation, performance, and business outcomes.

## Retrieval metrics

- Precision@K for relevant documents in the top K.
- Recall@K for coverage of relevant documents.
- MRR (mean reciprocal rank).

The source suggests targets above 80% precision and above 70% recall.

## Generation metrics

- Faithfulness: whether answers match sources.
- Answer relevancy: whether answers address the user query.
- Context precision: whether retrieved context is actually useful.

The source suggests a target above 85% faithfulness.

## Performance metrics

- Latency.
- Throughput.
- Cost per query.

The source suggests targets below 2 seconds latency and below $0.01 per query.

## Business metrics

- User satisfaction.
- Task completion.
- Engagement such as follow-up questions.

The source suggests a user satisfaction target above 4.0/5.

## Tooling examples mentioned

- RAGAS for automated RAG evaluation.
- TruLens for observability and tracking.
- Phoenix for LLM evaluation and monitoring.

## Roadmap framing from the source

- Week 1: MVP with one data source, OpenAI embeddings, Pinecone, LangChain, and basic similarity search.
- Weeks 2-3: improve chunking, metadata filtering, reranking, and evaluation.
- Weeks 4-6: expand data sources and add hybrid search, caching, and monitoring.

See also: [Retrieval-Augmented Generation (RAG)](rag.md), [RAG implementation process](rag-implementation.md), [RAG optimization](rag-optimization.md).
