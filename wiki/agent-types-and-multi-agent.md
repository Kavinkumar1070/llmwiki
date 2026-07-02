---
type: summary
title: Agent Types and Multi-Agent Architectures
tags: [agents, multi-agent, react, planning, orchestration]
sources: [raw/GenAI_RAG_Agents_Multiagent.pdf]
updated: 2026-07-01
---

# Agent Types and Multi-Agent Architectures

This page summarizes the agent and multi-agent patterns described in the GenAI, RAG, Agents, and Multi-Agent primer.

## What agents add

- Agents use tools and take actions instead of only generating answers.
- The source describes a common ReAct pattern: reason, act with a tool, observe, and repeat until the goal is met.
- Agentic RAG treats retrieval as a tool the agent may or may not use on a given query.

## Common agent types

- Reactive agents respond directly to input with no internal planning step.
- Planning agents build an explicit multi-step plan before acting.
- Tool-using or ReAct agents interleave reasoning and tool calls in a loop.

## Multi-agent architectures

- Orchestrator-worker: one coordinator assigns tasks to specialized worker agents and merges results.
- Hierarchical: managers oversee sub-teams of agents across multiple layers.
- Peer-to-peer: agents communicate directly without a single central coordinator.

## Communication patterns

- Shared memory or blackboard systems let all agents read and write to one store.
- Message passing uses structured messages between agents.
- Shared task queues let agents pick up discrete tasks.
- The source recommends structured message formats and explicit handoff points.

## Tradeoffs and challenges

- Multi-agent systems add coordination overhead, latency, and token cost.
- Failure in one agent can cascade without review steps.
- Agents can loop or disagree if termination is not controlled.
- Debugging is harder because failures may come from coordination instead of task logic.

See also: [GenAI, RAG, Agents, and Multi-Agent Stack](genai-rag-agents-stack.md), [Agentic RAG and vector search](agentic-rag.md).
