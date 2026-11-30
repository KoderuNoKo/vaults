The following table covers the major mechanisms supported by current coding tools.

| Agent / tool       | Common instruction mechanism                                | Typical location                                             |
| ------------------ | ----------------------------------------------------------- | ------------------------------------------------------------ |
| OpenAI Codex       | `AGENTS.md`, `AGENTS.override.md`                           | Repository root, nested directories, `~/.codex/`             |
| Claude Code        | `CLAUDE.md`, `CLAUDE.local.md`, `AGENTS.md`                 | Repository root, `.claude/`, `~/.claude/`                    |
| GitHub Copilot     | `copilot-instructions.md`, `*.instructions.md`, `AGENTS.md` | `.github/`, `.github/instructions/`, repository directories  |
| Cursor             | Project Rules (`*.mdc`), `AGENTS.md`                        | `.cursor/rules/`, repository root                            |
| Gemini CLI         | `GEMINI.md`                                                 | Repository, subdirectories, `~/.gemini/`                     |
| Windsurf / Cascade | Workspace rules, global rules                               | `.windsurf/rules/`, application-level configuration          |
| Cline              | Cline Rules                                                 | `.clinerules/`, `.clinerules` in supported setups            |
| Aider              | Custom conventions files                                    | User-defined Markdown, loaded using `/read` or configuration |

# Organize instructions

Instructions should be organized by scope

1. **Organization:** Company security policy, approved tools, data handling, mandatory controls
2. **Personal / Global:** Your preferred agent workflow across projects
3. **Repository:** Architecture, build commands, coding conventions, repository policies
4. **Module / Task:** Module contracts, specialized rules, exact task scope, acceptance criteria

Some examples to organize instructions

| Rule                                                       | Appropriate scope                          |
| ---------------------------------------------------------- | ------------------------------------------ |
| Never send company secrets to unapproved external services | Organization policy and enforced controls  |
| Prefer planning before multi-file edits                    | Personal/global                            |
| Explain key architectural decisions concisely              | Personal/global                            |
| Project uses Scala 2.12 and Spark 3.5                      | Repository                                 |
| Run `./gradlew test` for relevant modules                  | Repository                                 |
| Never bypass established data-validation contracts         | Repository or module                       |
| Schema migrations require approval                         | Repository guidance plus enforced review   |
| Follow special conventions in `src/streaming/`             | Module                                     |
| Change only two approved files for the current task        | Task prompt and restricted execution scope |
| Stop after completing the first milestone                  | Task prompt                                |

Apply into sample repository:

```bash
project/
├── AGENTS.md                 # Shared repository guidance
├── docs/
│   ├── architecture.md
│   ├── development.md
│   └── data-contracts.md
├── .claude/
│   └── rules/
│       └── spark.md         # Claude-spark specific, when needed
├── .cursor/
│   └── rules/
│       └── spark.mdc        # Cursor-spark specific, when needed
└── .github/
    └── instructions/
        └── scala.instructions.md
```

# Instructions for instructions

An instructions should be considered before adding

- **Is it recurring?** 
	- Will it apply to more than one task? 
	- Beware of instructions that is either too specific, conflicting, base on requirements that are subject to change. As they might occasionally confuses the agent or producing anti-pattern.
- **Is it specific?** 
	- Can the agent clearly distinguish compliant from noncompliant behavior?
- **Is it current?** 
	- Does it match the actual architecture, toolchain, and company policy?
- **Is this the right mechanism?** 
	- Should it be a prompt instruction, a test, a hook, or a permission restriction?

For example:

- **Bad:** *"Write high-quality code"*, this is vague and largely redundant.

- **Good:** *"Do not introduce a new dependency without explaining why an existing one is insufficient"*, this one is more specific and actionable.

- **Bad:** *"Never allow unauthorized production deployments"*, this should not exist solely as prose; it requires enforced authorization controls.

# Maintain Instructions

| Trigger                                                             | Recommended action                                  |
| ------------------------------------------------------------------- | --------------------------------------------------- |
| Agent repeatedly makes the same mistake                             | Add or refine a targeted rule                       |
| Repository architecture, build commands, or team convention changes | Update corresponding documentation and instructions |
| Conflicting instructions                                            | Resolve the conflict at the source                  |
| Lengthy instructions                                                | Split by module, path, or reusable workflow         |
| Agent changes or upgrades                                           | Recheck loading behavior and relevant compatibility |
| A rule is no longer relevant                                        | Remove it                                           |
