A task should be classified for better investigation strategies

| Task type                    | Primary reconnaissance focus                                           | Useful baseline                                           |
| ---------------------------- | ---------------------------------------------------------------------- | --------------------------------------------------------- |
| Bug fix                      | Reproduce behavior, locate cause, establish regression tests           | Reproduction steps and failing test                       |
| Feature                      | Clarify requirements, locate extension points, identify contracts      | Current behavior and unsupported scenario                 |
| Refactoring                  | Establish behavioral equivalence and dependency impact                 | Existing tests and observable behavior                    |
| Performance                  | Obtain baseline measurements, identify bottlenecks                     | Representative latency, throughput, resource measurements |
| Integration                  | Understand external protocols, schemas, failure behavior               | Current request/response behavior and error cases         |
| Infrastructure/configuration | Trace configuration resolution, environment effects, operational risks | Effective runtime configuration and observed behavior     |
| Incident                     | Establish timeline, evidence, impact, and safe recovery boundaries     |                                                           |

A task should be decomposed into an structured engineer problem statement

| Element             | Question                                       |
| ------------------- | ---------------------------------------------- |
| Current behavior    | What is happening now?                         |
| Expected behavior   | What should happen instead?                    |
| Scope               | Which functionality or components is affected? |
| Constraints         | What must not change?                          |
| Acceptance criteria | How will we know the task is complete?         |
| Unknowns            | What information is still missing?             |

