```markdown
You are helping me onboard to an unfamiliar production-grade repository as a junior data engineer. The objective to get the repository's orientations.

**Mode: Read-only reconnaissance.** Do not edit files, install packages, execute application code, access external services, or perform Git mutations.

Inspect the repository and produce a markdowm base on the this markdown.
```

##  Purpose

Ask:

- Is it an application, library, data pipeline, platform component, deployment repository, or monorepo?
- Who or what uses it?
- Which inputs does it accept?
- Which outputs does it produce?
- Who owns and operates it?
- Does it contain production services, prototypes, or both?

Fill the mental form

```markdown
- This repository is responsible for ______.
- It receives ______ and produces ______ for _____.
- Its main dependencies are ______.
```

Common sources are:

- `README.md`. Though be aware of outdated info. Ask the agent to distinguish *verified findings, documented claims*, and *unresolved assumptions*.
- Architecture documentation, repository description, build manifests, deployment configuration, and module layout.

---
## Components and System Architecture

Identify the major logical system components, the components should be addressed using their identities as in the codebase (file and symbol references is therefore required). For each of these major component, determine four properties:

| Property       | Value |
| -------------- | ----- |
| Responsibility |       |
| Inputs         |       |
| Outputs        |       |
| Dependencies   |       |

Sketch the system architecture featuring these major components and their relationships.

```mermaid

```

Identify interfaces, dependencies, and contracts between major components. For examples:

- Interfaces, abstract, or data classes.
- API request/response schemas.
- Database table schemas.
- Configurations.
- Shared libraries.
- Dependencies libraries.
- External services.

For each relevant interface, record

| Contract aspect | Question                                       |
| --------------- | ---------------------------------------------- |
| Structure       | What is the schema or type?                    |
| Semantics       | What do the fields and values mean?            |
| Invariants      | What must always remain true?                  |
| Errors          | How are invalid inputs or failures handled?    |
| Compatibility   | What existing consumers must continue working? |
| Side effects    | What persistent or external state can change?  |

---
## Repository Structure

Create a top-2 level repository structure, while omitting artifacts, blobs, or temporary files. For example:

```text
data-platform/
├── README.md
├── docs/
│   ├── architecture.md
│   └── operations.md
├── build.gradle.kts
├── settings.gradle.kts
├── ingestion/
│   └── src/
├── processing/
│   └── src/
├── common/
│   └── src/
├── orchestration/
├── infrastructure/
├── config/
├── tests/
├── .github/
│   └── workflows/
└── docker-compose.yml

```

Identifies important files via categories, and information expected from them 

| Category                 | Examples                                                    | What they reveal                                    |
| ------------------------ | ----------------------------------------------------------- | --------------------------------------------------- |
| Build manifests          | `pom.xml`, `build.gradle`, `pyproject.toml`, `Cargo.toml`   | Languages, frameworks, dependencies, build commands |
| Application entry points | `main()`, Spring Boot application classes, CLI commands     | How execution begins                                |
| Core modules             | `src/main`, Python packages, service directories            | Main implementation                                 |
| Interfaces and contracts | DTOs, schemas, interfaces, API definitions                  | How components communicate                          |
| Tests                    | `src/test`, `tests/`, test fixtures                         | Expected behavior and validation                    |
| Configurations           | YAML, TOML, properties, environment templates               | Runtime behavior and dependencies                   |
| Deployment               | Dockerfiles, Compose, Helm, Terraform                       | How the system is deployed                          |
| CI/CD                    | GitHub Actions, GitLab CI, Jenkinsfiles                     | Automated build and verification                    |
| Documentation            | README, ADRs, runbooks                                      | Intended design and operational knowledge           |
| Agent instructions       | `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md` | Rules and context for supported coding agents       |

Useful discovery commands

```bash
git status --short
git branch --show-current
git log -5 --oneline
git ls-files
```

```bash
find . -maxdepth 2 -type d

tree -L 2

rg --files -g 'README*' -g 'pom.xml' \
  -g 'build.gradle*' -g 'pyproject.toml' \
  -g 'Dockerfile*' -g '*compose*.yml' \
  -g '*compose*.yaml'
```