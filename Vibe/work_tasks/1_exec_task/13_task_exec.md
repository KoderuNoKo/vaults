## Consider the options

| Criterion          | Question                                                         |
| ------------------ | ---------------------------------------------------------------- |
| Correctness        | Does it address the actual cause?                                |
| Compatibility      | Does it preserve existing contracts?                             |
| Scope              | How much code or configuration changes?                          |
| Complexity         | How difficult is it to maintain?                                 |
| Performance        | What additional runtime cost does it introduce?                  |
| Failure behavior   | What happens during retry or partial failure?                    |
| Testability        | Can correctness be demonstrated reliably?                        |
| Operational impact | Does it require migration, backfill, or deployment coordination? |

## Verification

|Level|Question|
|---|---|
|Local behavior|Does the changed function behave correctly?|
|Integration|Does it interact correctly with dependencies?|
|Contract|Are required interfaces and invariants preserved?|
|Regression|Does previously working behavior still work?|
|Failure handling|Does the behavior remain correct under relevant failures?|
|Nonfunctional|Are performance, resource, and security requirements satisfied?|
