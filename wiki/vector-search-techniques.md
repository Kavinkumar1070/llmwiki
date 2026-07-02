---
type: summary
title: Vector Search Techniques in RAG
tags: [rag, vector-search, enn, ann, semantic-search, sparse-vectors]
sources: [raw/4 Types of Vector Search in RAG.pdf]
updated: 2026-07-01
---

# Vector Search Techniques in RAG

This page summarizes a short source describing vector search and four named search techniques used in retrieval workflows.

## Why vector search matters

- It represents queries and documents as vectors in high-dimensional space.
- It retrieves results by semantic proximity rather than exact keyword overlap.
- The source positions it as useful for retrieval, recommendations, and question answering in RAG.
- Claimed benefits include better contextual matching, synonym handling, scalability, and more relevant results.

## Techniques covered

### Exact nearest neighbor (ENN)

- ENN compares the query vector against all candidate vectors.
- It returns the exact closest neighbor or neighbors according to a distance metric.
- The source lists Euclidean and Manhattan distance as examples.

### Approximate nearest neighbor (ANN)

- ANN trades some precision for much faster retrieval on large datasets.
- The source describes partitioning approaches such as hashing, tree structures, or clustering.
- Search is performed within likely partitions instead of over the entire dataset.

### Semantic search

- Semantic search focuses on meaning and intent rather than exact term matching.
- The source describes converting text into dense embeddings and comparing them with cosine similarity.
- It is presented as a way to surface relevant results even when exact keywords are absent.

### Sparse vector search

- Sparse vector search works with vectors that contain many zeros.
- The source ties it to text-style sparse representations such as TF-IDF.
- It mentions specialized comparison and indexing methods over non-zero features.

## Future directions named by the source

- Higher accuracy from improved algorithms and contextual signals.
- Better scalability through indexing and distributed systems.
- Multi-modal search across text, images, and audio.
- More personalization and real-time usage.
- Broader adoption for knowledge management and decision support.

See also: [Agentic RAG and vector search](agentic-rag.md), [RAG optimization](rag-optimization.md), [Retrieval-Augmented Generation (RAG)](rag.md).
