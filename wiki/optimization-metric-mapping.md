---
type: summary
title: Optimization Strategies to Evaluation Metrics Mapping
tags: [rag, optimization, evaluation, prioritization]
sources: [wiki/rag-optimization.md, wiki/rag-evaluation.md]
derived_from_query: true
updated: 2026-07-03
---

# Optimization Strategies to Evaluation Metrics Mapping

This page maps the optimization strategies in the wiki to the evaluation metrics they are most likely to move, to help prioritize investment.

## Highest-priority quality levers

- Hybrid search most directly improves retrieval metrics including Precision@K, Recall@K, and often MRR because it combines semantic and keyword retrieval. Better retrieval quality also tends to improve faithfulness and answer relevancy downstream. Source support: hybrid search is listed as a retrieval-quality optimization and is claimed to improve retrieval accuracy by about 30%.
- Reranking most directly improves MRR and Precision@K because it reorders retrieved results so the most relevant evidence appears earlier. It also tends to improve context precision, faithfulness, and answer relevancy.
- Query rewriting most directly improves Recall@K by expanding and reformulating the query so more relevant documents can be found. It can also improve Precision@K when the reformulations better match source language.

## Efficiency levers

- Contextual compression most directly improves context precision by removing irrelevant text from retrieved chunks before generation. It also tends to reduce latency and cost per query by sending fewer tokens to the model, and may improve faithfulness by reducing distracting context.
- Caching most directly improves latency and throughput for repeated work. It may also reduce effective cost per query when query or embedding work can be reused. The source explicitly claims response times up to 10x faster.

## Optimization systems rather than single-shot levers

- Feedback loops do not directly move a single metric immediately, but they help improve the system over time by using user feedback to tune retrieval and generation quality. They are most useful for raising user satisfaction and task completion over repeated iterations.
- A/B testing does not directly improve system quality by itself, but it helps identify which changes produce better retrieval, generation, performance, and business outcomes in production.

## Practical investment order

- If retrieval quality is weak, invest first in hybrid search, reranking, and query rewriting.
- If responses are mostly correct but slow or expensive, invest first in caching and contextual compression.
- If the system is already functional and the next need is compounding improvement, invest in feedback loops and A/B testing.

## Metric-driven prioritization

- Low Recall@K suggests investing first in query rewriting and hybrid search.
- Low MRR or poor top-result ordering suggests investing first in reranking.
- Low faithfulness with noisy context suggests improving retrieval quality first, then adding contextual compression.
- High latency or high cost per query suggests investing first in caching, then contextual compression.

## Source-bounded caveat

This mapping is an inference derived from the optimization and evaluation pages rather than a source table that explicitly pairs each strategy with each metric. The claims about hybrid search improving retrieval accuracy by about 30% and caching producing up to 10x faster response times are directly stated in the underlying optimization source.
