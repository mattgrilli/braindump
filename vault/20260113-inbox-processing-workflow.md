---
title: Inbox Processing Workflow
date: 2026-01-13
tags:
  - meta
  - workflow
---

# Inbox Processing Workflow

This vault has two modes for capturing ideas:

## Mode 1: Direct Capture (Immediate)

**When:** You're talking with me and have a clear idea

**How it works:**
1. You share your thought
2. I create a properly formatted note immediately
3. Add links to related concepts
4. Add relevant tags
5. Commit to git

**Best for:**
- Clear, focused ideas
- When you're actively discussing a topic
- Ideas that connect to existing notes

## Mode 2: Inbox → Process (Batch)

**When:** You want to capture quickly without interruption

**How it works:**
1. Dump raw thoughts into [[inbox/README|inbox/]]
2. No formatting needed
3. Later: tell me "process my inbox"
4. I extract concepts and create proper notes
5. Original inbox notes get archived

**Best for:**
- Brain dumping multiple scattered thoughts
- Copying ideas from old conversations
- Quick capture when you don't want to discuss yet
- Processing ideas in batches

## The Processing Step

When you say "process my inbox", I will:

1. **Read** all unprocessed inbox files
2. **Extract** individual atomic concepts
3. **Create** separate notes for each idea
4. **Link** to related existing notes
5. **Tag** appropriately
6. **Archive** the processed inbox files (move to `inbox/archive/`)

## Example Flow

**You paste into inbox:**
```
Thoughts from my conversation with Claude about databases:
- PostgreSQL vs MySQL decision
- Need connection pooling
- Maybe use Supabase for the backend?
- Also thinking about caching layer
```

**I create:**
- `20260113-postgresql-vs-mysql.md` #database #comparison
- `20260113-connection-pooling-strategies.md` #database #performance
- `20260113-supabase-backend-option.md` #database #saas [[20260113-postgresql-vs-mysql]]
- `20260113-caching-layer-design.md` #performance [[20260113-connection-pooling-strategies]]

**Result:** Four interconnected, properly formatted notes in your knowledge graph.

---

**Use both modes!** Direct for clarity, inbox for speed. Whatever fits your flow.
