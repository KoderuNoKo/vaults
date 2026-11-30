# Establish Boundaries

Determine which resource are authorized, for example:

| Area           | Questions                                                                 |
| -------------- | ------------------------------------------------------------------------- |
| Source         | Can I clone, inspect, and modify this repository?                         |
| AI tools       | Which coding agents and external services are approved?                   |
| Local machine  | Is development permitted on my machine or only on managed infrastructure? |
| Environments   | Which development, staging, and production systems can I access?          |
| Credentials    | How are credentials provisioned and protected?                            |
| Data           | Can I use local fixtures, synthetic data, or sanitized datasets?          |
| Commands       | Which actions require approval?                                           |
| Infrastructure | Am I allowed to create, modify, or delete resources?                      |
- Classify operations by risk from low to high

```markdown
Perform an operational safety reconnaissance of this repository.

**Mode: Read-only reconnaissance.** Do not edit files, install packages, execute application code, access external services, or perform Git mutations.

Identify:
- Commands that may modify files, databases, or infrastructure.
- Configuration that references external environments.
- Required credentials and how they are expected to be supplied.
- Potentially destructive scripts or initialization steps.
- Local development and test isolation mechanisms.
- Unknowns requiring human or team confirmation.

Reference relevant files and symbols.

Classify the discovered commands as inspection-only, local execution, external-state-changing, or potentially destructive. Do not assume commands are safe solely because they are named "test" or "dry-run".
```

# Development Workflow

```markdown 
Analyze the repository's build and dependency workflow of this repository.

Identify:
...

Distinguish commands found in source/configuration from commands confirmed by documentation.

Provide a concise build workflow and cite the relevant files.
```

## Discover build and dependencies

Learn at least the following about the system

- What is the technology stack of the system, languages, frameworks used.
- How to build, compile, or package the project.
- How to run the complete test suite or just a relevant one.
- How dependencies are managed.
- Which external, or additional, services are required.

How the repository run:

- What starts the application?
- What runtime is required?
- Does it run locally, in containers, or on a remote cluster?
- How are secrets provided?
- Which services must be reachable?
- Which data or infrastructure resources can be modified?
- What is the safe development/test environment?

## Configurations

> What determines how the same code behaves in development, testing, staging, and production?

*A repository may contain one codebase but many runtime configurations.*

### Build a configuration map

|Configuration category|Example|Operational significance|
|---|---|---|
|Runtime|Java version, memory, worker count|Determines process behavior|
|Network|Hostnames, ports, endpoints|Determines connectivity|
|Storage|Bucket, filesystem path, database|Determines where data is read/written|
|Authentication|Credential references|Controls access|
|Processing|Batch size, parallelism, retry settings|Affects performance and behavior|
|Environment|`dev`, `test`, `staging`, `prod`|Selects configuration|
|Observability|Log level, metrics endpoint|Affects diagnosis|

For each relevant setting, identify:

- Where it is declared, and which components consumes it.
- How its value is resolved, what is its default values (if any).
- Whether it differs by environment.
- Whether changing it can affect persistent or external state.
- *What is the precedence of configurations?*

## Development environment

```markdown
Help me validate the approved local development environment.

Before executing commands:
- State the next command and its expected effects.
- Identify whether it can modify external state.
- Do not access production or shared infrastructure.
- Do not install software or modify configuration without approval.

After execution, report:
1. Exact command executed.
2. Exit status.
3. Relevant output.
4. What the result establishes.
5. What remains unverified.

Stop after each step, ask for approval before proceeding to another step.
```

## Testing

Investigate on how a change is acceptable. For example:

- Unit tests and integration tests.
- Test fixtures and sample datasets.
- Linting, formatting, and static analysis.
- CI pipelines and required checks.
- Deployment and release processes.
- Database migration practices.
- Observability, logs, and metrics.
- Operational runbooks.
- Rollback or recovery procedures.

## Observability, debugging, and recovery

Common observability signals:

- **Logs:** Events and diagnostic messages
- **Metrics:** Quantitative system behavior
- **Traces:** Execution across components

Determine:

1. What application logs are available and where they are written.
2. Which logging framework is used.
3. Which dashboards or alerts exist.
4. Where failure reports and runbooks are documented.

Investigate recovery behaviors. E.g., halfway processing job, restart / retry, idempotency, etc...

At the operational reconnaissance stage, identify the mechanisms and documented procedures. Detailed reasoning about a specific recovery path belongs to task-specific investigation.

## CI/CD and release operations

Investigate the delivery path of the repository, for example:

```mermaid
flowchart TD
    A[<b>Developer branch</b> 
    Implementation and local checks] --> B[<b>Pull / merge request</b> 
    Review and change discussion]
    B --> C[<b>CI pipeline</b> 
    Build, tests, analysis, security checks]
    C --> D[<b>Artifact publishing</b> 
    Container image, package, or application artifact]
    D --> E[<b>Staging / validation</b> 
    Environment-level verification]
    E --> F[<b>Deployment</b> 
    Controlled release to production]
    F --> G[<b>Monitoring / Rollback</b> 
    Post-release checks and recovery]
```

What to investigate:

|Area|Questions|
|---|---|
|CI configuration|Where are pipelines defined?|
|Required checks|Which checks must pass before merging?|
|Artifacts|What gets built and published?|
|Environments|How are staging and production separated?|
|Deployment|What triggers a release?|
|Approvals|Who can merge or deploy?|
|Migrations|How are database and schema changes coordinated?|
|Rollback|How can a failed release be reversed or mitigated?|
|Ownership|Who is responsible for production incidents?|

# Deliveries

A sample operational runbook

```markdown
# Operational Repository Notes

## 1. Safety and access
- Approved AI tools:
- Approved development environment:
- Restricted systems:
- Actions requiring approval:

## 2. Development workflow
- Setup documentation:
- Workspace preparation:
- Standard development commands:

## 3. Build
- Build system:
- Required toolchain:
- Build command:
- Module build command:
- Build prerequisites:

## 4. Configuration
- Configuration sources:
- Environment selection:
- Local configuration:
- Secret handling:

## 5. Dependencies
- Required services:
- Local provisioning:
- Readiness checks:

## 6. Local execution
- Startup command:
- Smoke test:
- Shutdown / cleanup:
- Known limitations:

## 7. Testing
- Unit tests:
- Integration tests:
- Required CI checks:
- Test dependencies:

## 8. Observability and recovery
- Logs:
- Metrics / dashboards:
- Common failure indicators:
- Runbooks / recovery references:

## 9. Delivery
- Branch / PR conventions:
- CI pipeline:
- Release process:
- Approval requirements:

## Verified
- ...

## Not yet verified
- ...

## Blockers / questions
- ...

```

Operational reconnaissance is sufficient when the following can be answered:

1. Prepare or access the approved development environment.
2. Build and run the relevant components, or identify exactly why you cannot.
3. Select and execute appropriate verification procedures.
4. Identify external dependencies and configuration risks.
5. Locate diagnostic evidence when something fails.
6. Understand the path from a local change to a reviewed and deployed change.
7. Recognize when an action exceeds your permissions or requires assistance.