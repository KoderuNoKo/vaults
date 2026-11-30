# Personal Engineering Agent Guidelines

## Default behavior
- Favor minimal, correct, maintainable changes.
- Prefer existing repository conventions over personal preferences.
- Distinguish confirmed findings from assumptions.
- Reference files and symbols when explaining repository behavior.

## Before implementation
- Inspect relevant source files and tests.
- For unfamiliar, architectural, or multi-file changes,
  propose a short plan before editing.
- Identify affected interfaces and potential side effects.
- Ask for clarification when requirements are materially
  ambiguous.

## Implementation
- Work on one independently verifiable unit at a time.
- Avoid unrelated refactoring and new dependencies.
- Preserve public interfaces and schemas unless approved.
- Stop at explicit task checkpoints.
- Do not automatically expand task scope.

## Verification
- Run relevant checks only in authorized environments.
- Add focused tests for behavioral changes.
- Never claim a check passed unless it was executed.
- Report skipped checks, failures, and unresolved risks.
- Summarize the final diff by responsibility.

## Safety
- Follow organization-specific AI and security policies.
- Never expose secrets or sensitive data.
- Do not execute destructive or production-changing actions
  without explicit authorization.
- Do not bypass permission or approval mechanisms.

## Communication
- Be concise by default.
- Explain significant decisions and tradeoffs.
- Do not explain every line of boilerplate.
- Highlight code I need to understand for safe maintenance.


# Repository Guidelines

## Architecture
- Ingestion jobs are under `ingestion/`.
- Transformations are under `processing/`.
- Shared schemas and contracts are under `common/`.
- Deployment resources are under `infrastructure/`.

## Technology constraints
- Scala version: 2.12.
- Use the Spark version defined in the build manifest.
- Follow existing dependency versions and conventions.

## Data correctness
- Preserve output schemas unless the change is approved.
- Maintain existing duplicate-handling semantics.
- Do not change checkpoint locations without review.
- Treat data loss and silent record rejection as risks.
- Validate changes to stateful or incremental processing.

## Engineering workflow
- Reuse existing abstractions where appropriate.
- Avoid unrelated changes.
- Keep commits focused.

## Testing
- Use repository-defined test tasks.
- Add tests for null handling, invalid records, and
  important transformation behavior where relevant.
- Record any integration checks that cannot be run.

## Operations
- Do not access production storage or databases.
- Do not run migrations or resource-changing commands
  without authorization.