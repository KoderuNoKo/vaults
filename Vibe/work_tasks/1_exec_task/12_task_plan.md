## Trace relevance execution and data flow

Receiving a task, start by discover the relevance execution chain. 

```markdown
Analyze the repository to trace the execution and data flow related to the task: [DESCRIBE TASK]

**Mode: Read-only reconnaissance.** Do not edit files, install packages, execute application code, access external services, or perform Git mutations.

Identify:
1. Responsibility.
2. Entry point and execution trigger.
3. Relevant configuration and parameters.
4. Input sources and schemas.
5. Functions/classes involved, in execution order.
6. Output destinations and contracts.
7. Downstream dependencies and side effects.
8. Existing tests and verification commands.
9. Error, retry, and restart behavior where relevant.

For each finding, provide file paths and relevant symbols. Separate confirmed facts from assumptions.

Focus on the smallest execution path relevant to this task. Do not summarize unrelated modules.
```

It might be valuable to differentiate different kinds of flow:

| Flow               | What it shows                                            |
| ------------------ | -------------------------------------------------------- |
| Control flow       | Which functions, classes, and services are invoked       |
| Data flow          | How records are read, transformed, and written           |
| Dependency flow    | Which components depend on which abstractions            |
| Configuration flow | How runtime settings are loaded and propagated           |
| Error flow         | How exceptions, invalid records, and retries are handled |
| Deployment flow    | How source code becomes a running service                |

A typical execution chain might look like (1) Entry point -> (2) Configuration -> (3) Input -> (4) Transformation -> (5) Output -> (6) Caller / Consumer / Tests

A useful output might look like:

```
Entry point:
  StreamingJob.main()

Configuration:
  JobConfig.load()

Input:
  KafkaSource.read()

Processing:
  EventParser.parse()
  RecordValidator.validate()
  SilverTransformer.transform()

Output:
  SilverWriter.write()

Relevant state:
  Checkpoint configuration
  Streaming state store
  Sink commit state

Existing tests:
  StreamingJobSpec
  SilverTransformerSpec
```

## Identify change impacts

- A **contract** defines expected behavior at a component boundary. For example
	- Explicit schemas and interface definitions.
	- Tests.
	- Database constraints.
	- API specifications.
	- Documentation and ADRs.
	- Consumer assumptions.
	- Business requirements.
	- Operational guarantees.

- An **invariant** is a property that must remain true throughout an operation or across valid system states. For example (for a streaming duplication)

| Property      | Investigation question                                  |
| ------------- | ------------------------------------------------------- |
| Identity      | Which fields identify a logical record?                 |
| Uniqueness    | Where must uniqueness be guaranteed?                    |
| Delivery      | What delivery semantics are promised?                   |
| State         | Which checkpoints or persisted markers are used?        |
| Recovery      | What happens when processing restarts?                  |
| Sink          | Does the output operation support idempotency?          |
| Compatibility | Which downstream consumers depend on existing behavior? |

Impacts can be in both directions

```mermaid
flowchart TD
	A[<b>Upstream</b>
	Inputs + Assumptions] <-- <b>Changes</b> --> C[<b>Downstream</b>
	Outputs + Side effects]
```

Some impact dimensions are 

|Impact dimension|Example|
|---|---|
|Code|Callers, implementations, shared utilities|
|Data|Schemas, values, partitions, historical records|
|Runtime|Memory, concurrency, scheduling, retries|
|Performance|Additional shuffles, queries, or network calls|
|Compatibility|APIs, consumers, serialized formats|
|Operations|Configuration, deployment, monitoring|
|Security|Access controls, secrets, authorization|
|Testing|Existing tests and required new coverage|
