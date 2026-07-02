---
type: concept
title: GenAI, RAG, Agents, and Multi-Agent Stack
tags: [genai, rag, agents, multi-agent, architecture]
sources: [raw/GenAI_RAG_Agents_Multiagent.pdf]
updated: 2026-07-01
---

# GenAI, RAG, Agents, and Multi-Agent Stack

This page summarizes a four-layer stack in which each layer extends the previous one rather than replacing it.

## The four layers

- Generative AI produces text, code, images, or other content from learned patterns.
- RAG grounds generation in external knowledge sources.
- Agents add tool use and action-taking behavior.
- Multi-agent systems coordinate several specialized agents toward one goal.

## How the layers relate

- GenAI generates.
- RAG grounds.
- Agents act.
- Multi-agent systems coordinate.
- The source frames production systems as often combining two or more layers.

## When to stop at each layer

- GenAI alone fits static tasks such as writing, brainstorming, summarizing, rewriting, translation, and common code generation.
- GenAI plus RAG fits situations where knowledge changes often or citations matter.
- GenAI plus RAG plus agents fits tasks that require tool use or real actions, not just answers.
- Multi-agent systems fit tasks that are complex enough to benefit from role specialization.

## Main caution from the source

- Start at the lowest layer that solves the problem.
- Add complexity only when a concrete limitation appears.
- The source warns against reaching for multi-agent systems before simpler layers have been tried.

See also: [Retrieval-Augmented Generation (RAG)](rag.md), [Agentic RAG and vector search](agentic-rag.md), [Agent types and multi-agent architectures](agent-types-and-multi-agent.md).
