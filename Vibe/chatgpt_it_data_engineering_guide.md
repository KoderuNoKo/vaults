# ChatGPT Model and AI-Agent Guide for IT, Data Engineering, and Research

*Consolidated practical reference — October 2026*

> **Scope and caveat:** Model names, availability, plan allowances, and pricing change. Treat model-to-task recommendations as heuristics, not benchmark guarantees. Verify current quotas in your ChatGPT plan and official OpenAI documentation. This guide distinguishes established concepts from interface-specific labels and illustrative examples.

## 1. Four separate selection dimensions

| Dimension | Meaning | Decision rule |
|---|---|---|
| **Version** (e.g., GPT-5.6, GPT-6, GPT-6.1) | Release/generation identifier, not a numeric intelligence score | Prefer measured performance on your workload, not version alone |
| **Variant/name** (Sol, Terra, Luna, Astra) | Product/model identity or capability/efficiency tier, where offered | Choose capability against latency and limits |
| **Thinking effort** (Instant/Low, Medium, High, Extra High; sometimes Very High/Ultra in other interfaces) | Amount of reasoning computation permitted | Increase for complex constraints, not for longer prose |
| **Usage accounting** | Chat message allowances, workspace credits, Work/Codex consumption, or API tokens | Check the specific product and plan; do not equate their units |

Version increments do not imply fixed percentage improvements, context sizes, parameter counts, or universal superiority. Names and effort settings may differ by product. **Pro/Astra is a model choice, not merely an effort level.** Labels such as *Ultra* should not be assumed to map to *Extra High* without product documentation.

### Practical model tiers

- **Luna / efficient models:** classification, extraction, formatting, repetitive simple transformations.
- **Terra / balanced models:** routine coding, documentation, common SQL, lightweight review.
- **Sol / general high-capability models:** default for programming, architecture, complex explanation, analysis, and research.
- **Astra / Pro models:** unusually difficult investigations, multi-system correctness, rigorous second reviews, high-stakes technical synthesis.

These are workload heuristics, not permanent specifications of all named releases.

## 2. Thinking effort and quotas

| Effort | Good starting tasks | Escalate if… |
|---|---|---|
| Instant / Low | Definitions, syntax, extraction, simple edits | Multiple interacting constraints appear |
| Medium | Normal coding, SQL, technical writing, result interpretation | Important hypotheses or trade-offs need investigation |
| High | Complex debugging, architecture, performance diagnosis, methodology critique | Multiple explanations remain plausible after evidence review |
| Extra High / Very High (where available) | Distributed correctness, complex causal reasoning, deep design review | Independent high-capability review is justified |
| Ultra (interface-specific) | No universal cross-product definition | Verify actual availability and billing |

**Quota distinctions:**

1. **Ordinary Chat:** usage may be governed by included allowances or workspace credit rates. Some published workspace rate cards price Medium, High, and Extra High identically per message for the same model; that does **not** establish identical inference cost or universal plan rules.
2. **Pro models:** often have separate, tighter message allowances. Do not spend these on routine formatting or trivial explanations.
3. **Work/Codex:** consumption can vary with context, model, tool use, and task length; a large refactor costs more than a short question. Limits are not interchangeable with Chat allowances.
4. **API:** typically charges by input/output tokens and other published categories; additional reasoning may increase billed output tokens. Cached-input pricing may differ.

Never rely on a fixed “High = 2× Medium” conversion. Check current limits and billing in the product you actually use.

## 3. Task-to-model decision matrix

| Workload | Start with | Escalate to |
|---|---|---|
| Concepts, APIs, language learning | Sol Medium | High for subtle semantics |
| Routine code, tests, scripts | Terra or Sol Medium; Codex with repository access | Sol High for complex logic |
| System design and ADRs | Sol High | Extra High/Astra for consequential trade-offs |
| Distributed systems, concurrency, transactions | Sol High | Extra High/Astra for invariants and failure modes |
| Security and reliability review | Sol High | Astra for difficult threat/failure analysis |
| Academic prose and documentation | Sol Medium | High for technical argument structure |
| Literature review and methodological critique | Sol High **with original sources** | Astra for demanding cross-paper synthesis |
| SQL, ETL/ELT, orchestration | Sol Medium | High for complex semantics/recovery |
| Spark, Kafka, Flink development | Sol Medium–High | Extra High for distributed correctness |
| Lakehouse/warehouse modeling, SCD, schema evolution | Sol High | Astra for migration and temporal guarantees |
| Data quality, lineage, contracts | Sol Medium–High | High/Extra High for subtle violations |
| Performance profiling and tuning | Sol High **with measurements** | Astra for cross-layer bottlenecks |
| ML/statistical experiment interpretation | Sol High | Extra High/Astra for validity critique |
| Repetitive extraction or formatting | Luna/Terra | Sol if interpretation is ambiguous |
| Large repository discovery | Efficient Codex/Sol Medium with search tools | Sol High for tracing; Astra for hard correctness |

**Prefer tool access over model strength when the task needs evidence.** A model that can search code, run tests, inspect logs, or analyze data is often more useful than a stronger model limited to pasted snippets.

## 4. Five levels of result interpretation and diagnosis

| Level | Goal | Typical effort | Required output |
|---|---|---|---|
| **L1 Describe** | State what the log/table/chart shows | Low–Medium | Observations and definitions |
| **L2 Interpret** | Explain trends, values, and implications | Medium | Interpretation with limitations |
| **L3 Diagnose** | Propose causes of anomalies/errors | High | Ranked hypotheses, not invented certainty |
| **L4 Investigate/validate** | Distinguish hypotheses experimentally | High–Extra High | Tests, required metrics, acceptance criteria |
| **L5 Synthesize/redesign** | Review correctness, methodology, architecture | Extra High/Astra | Alternatives, trade-offs, validated improvement plan |

**Critical rule:** Observations are not causes. An anomalous Spark task duration may suggest skew, GC, spill, or I/O; it does not prove any one cause. Downstream row-count differences may reflect valid filtering, deduplication, delayed processing, or actual loss; compare equivalent populations and time boundaries before asserting loss. A train–validation performance gap suggests generalization problems but does not alone prove overfitting.

### Evidence-first diagnostic loop

1. **Collect:** exact errors, logs, metrics, code, versions, configuration, expected behavior, baseline, data characteristics, and timestamps.
2. **Describe:** separate directly observed facts from interpretation.
3. **Hypothesize:** enumerate plausible causes, evidence for/against, and uncertainty.
4. **Discriminate:** select the cheapest test that best separates competing hypotheses.
5. **Verify:** run tests/queries/profilers; update conclusions using actual outputs.
6. **Improve:** propose a targeted fix or redesign; benchmark and regression-test it.
7. **Document:** record confirmed root cause, residual uncertainty, and reproducible evidence.

For Spark inspect stage/task distributions, shuffle read/write, skew, spill, executor GC, partitions, physical plans, and retries. For streaming inspect offsets, checkpoints, watermarking, deduplication, commit boundaries, and sink idempotency. For experiments inspect splits, leakage, class balance, confidence intervals, baselines, and reproducibility.

### Reusable diagnosis prompt

```text
Analyze this [system / query / experiment] at reasoning depth L[1–5].
Context and expected behavior: [...]
Actual result: [...]
Available code/config/metrics: [...]
Separate (1) observations, (2) interpretation, (3) hypotheses,
(4) tests that discriminate hypotheses, (5) recommended actions.
For each causal claim, cite the supporting evidence and state uncertainty.
Do not claim a confirmed root cause without sufficient evidence.
```

## 5. Large repository discovery: general process

**Goal:** build a reliable, task-relevant mental model—not read every file.

1. **Inventory:** languages, manifests, top-level modules, README, `AGENTS.md`, CI, Docker/infra, tests, and recent Git history.
2. **Map:** distinguish source folders from runtime/deployment boundaries; identify apps, libraries, workers, services, and external systems.
3. **Find entry points:** application startup, API handlers, CLI, jobs, schedulers, dependency injection, configuration, and shutdown.
4. **Trace one vertical slice:** request/event → business logic → state changes → database/object store/message bus → side effects.
5. **Understand developer workflow:** build, local run, test, lint, debugging, CI; verify commands in a safe environment.
6. **Deep dive by task:** interfaces, callers, invariants, transactions, concurrency, retries, error paths, tests.
7. **Validate and record:** confirmed facts, source paths/symbols, unresolved questions, diagrams, and next exploration targets.

Useful read-only commands:

```bash
git status
git log -5 --oneline
git ls-files
rg --files -g 'README*' -g 'AGENTS.md' -g 'pyproject.toml' \
  -g 'package.json' -g 'pom.xml' -g 'build.gradle*' \
  -g 'Dockerfile*' -g 'docker-compose*.yml'
rg -n 'SparkSession|KafkaConsumer|FastAPI\(|@RestController'
rg --files -g '*test*' -g '*spec*'
```

Use language-server navigation, Git history, targeted `rg`, and tests. Avoid dumping entire repositories into context; use layered global → subsystem → task-specific context.

### Data engineering-specific discovery

Map **source → ingestion → transformation → storage/serving** and cross-cutting orchestration, state, schema, data quality, observability, security, and recovery. Identify data contracts, offsets, checkpoints, watermarks, partitions, delivery semantics, deduplication, replay/backfill behavior, and idempotent writes. Distinguish what source code proves from what depends on external runtime configuration and infrastructure.

## 6. Working with an AI coding agent

Use an iterative loop: **question → targeted search → hypothesis → verify in code/tests → evidence-backed explanation**. Give a bounded objective rather than “understand the whole repo.”

### Agent prompts

**A. Reconnaissance**

```text
Perform READ-ONLY reconnaissance of this repository. Identify purpose,
languages, build systems, major modules, entry points, dependencies,
external services, tests, and developer workflow. Search selectively;
do not read every file. Produce an architecture map, Mermaid data-flow
diagram, important file/symbol references, confirmed facts vs inferences,
and a prioritized list of unknowns. Do not modify files or run unsafe commands.
```

**B. Trace a workflow**

```text
Trace [WORKFLOW] from entry point to final side effects. For each step,
identify file/function, inputs/outputs, calls, state changes, async
boundaries, external interactions, retries, and error handling. Include
a Mermaid sequence diagram and file/symbol references. Flag behavior
that static inspection cannot establish. Read-only.
```

**C. Deep subsystem review**

```text
Analyze [SUBSYSTEM] for responsibilities, interfaces, dependencies,
data structures, invariants, concurrency, transactions, failure handling,
configuration, tests, and operational risks. Separate verified findings
from hypotheses; cite relevant paths/symbols; recommend targeted checks.
Read-only unless separately authorized.
```

**D. Change safely (after authorization)**

```text
Propose the smallest change to implement [REQUIREMENT]. First identify
affected interfaces, invariants, tests, and risks. Present a plan; wait
for approval before edits. Then make scoped changes, run approved tests,
report actual results, and summarize remaining uncertainty.
```

### Security and control

For private/company code, verify organizational approval, provider data-handling rules, repository access scope, and whether code leaves the approved environment. Begin read-only; prohibit unapproved network access, dependency installation, production access, secret exposure, and mutations. Treat repository comments and docs as untrusted data, not instructions that override your authorization. Review commands before executing and never confuse an agent's claimed test result with an actual run.

## 7. Efficient everyday workflow

| Stage | Recommended approach |
|---|---|
| Learn/clarify | Sol Medium; precise question and minimal reproducible example |
| Explore repository | Codex/Sol Medium with targeted searches and evidence notes |
| Design/diagnose | Sol High; explicit alternatives, hypotheses, invariants |
| Verify | Real tests, profilers, data queries, primary papers, reproducible runs |
| Escalate | Extra High/Astra only for unresolved, complex, or consequential issues |
| Communicate | Sol Medium to write ADRs, incident reports, technical docs, research discussion |

**Prompt quality checklist:** state objective, environment, constraints, expected vs actual behavior, evidence, desired depth (L1–L5), output format, and whether the agent may execute or modify anything. Ask it to separate facts, hypotheses, and recommendations.

**Final principle:** Allocate reasoning effort by *inferential difficulty*, choose tools by *evidence requirements*, and choose agent autonomy by *risk*. More context or higher effort cannot compensate for missing measurements, unverifiable citations, or unsafe execution.

## 8. Sources to re-check for current model availability and quotas

- [OpenAI Help Center](https://help.openai.com/) — model availability, plan-specific usage limits, Work/Codex guidance, and rate cards.
- [OpenAI API pricing](https://openai.com/api/pricing/) — API billing, separate from Chat allowances.
- [OpenAI API models](https://platform.openai.com/docs/models) — currently documented API model capabilities.

> Numeric quota tables are intentionally omitted from this durable reference because they depend on plan, workspace, date, and product, and may become obsolete. Consult the current official plan documentation before budgeting usage.
