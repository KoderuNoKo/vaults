Some of the core components are:

| Component             | Role                                        | What you should control            |
| --------------------- | ------------------------------------------- | ---------------------------------- |
| Model                 | Reasons, generates code, analyzes results   | Model suitability and effort       |
| Harness               | Coordinates the model, tools, and execution | Agent mode and behavior            |
| Context               | Information available to the agent          | Relevance, accuracy, and size      |
| Instructions          | Directives governing its behavior           | Scope, conventions, stopping rules |
| Tools                 | Filesystem, terminal, web, integrations     | Allowed capabilities               |
| Execution environment | Where commands and code run                 | Isolation and resource access      |
| Permissions           | What the agent is authorized to do          | Least privilege, approvals         |
| Task state            | Plan, progress, previous findings           | Checkpoints and continuity         |
| Verification          | Tests and evidence of correctness           | Independent acceptance criteria    |
| Orchestration         | Coordinates steps or multiple agents        | Delegation structure and autonomy  |

The following mechanisms are associated with the core components above.

| Feature                   | Primary component           | Purpose                                                 |
| ------------------------- | --------------------------- | ------------------------------------------------------- |
| `AGENTS.md` / `CLAUDE.md` | Instructions                | Persistent behavioral guidance                          |
| Skills                    | Instructions + tools        | Reusable task-specific procedures                       |
| MCP                       | Tools                       | Standardized connection to external tools and resources |
| Hooks                     | Harness + permissions       | Trigger actions or checks at defined events             |
| Sandbox                   | Execution environment       | Restrict access and isolate execution                   |
| Approval mode             | Permissions                 | Require authorization for selected actions              |
| Plan mode                 | Harness + task state        | Separate investigation/planning from execution          |
| Subagents                 | Orchestration               | Delegate work to specialized agents                     |
| Worktrees                 | Execution environment + Git | Isolate working-tree changes                            |
| Memory files              | Context + task state        | Preserve reusable information                           |
| CI pipelines              | Verification                | Automatically check changes                             |
