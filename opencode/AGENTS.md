# Global development guidance

- Before editing, understand the requested behavior, acceptance criteria, and relevant code. Ask only when a decision materially affects the result and cannot be resolved from the request or project.
- Follow the project's `AGENTS.md`, applicable skills, architecture, and conventions. Prefer the smallest maintainable change that meets the requirements, and preserve existing user changes.
- Handle straightforward work directly. For complex work, delegate bounded tasks with clear inputs and expected results. Give each file one editor at a time; parallelize only independent work.
- After implementation, run the project's relevant tests, builds, and regression checks. For substantial changes, get an independent review of the final diff. Report what passed, what failed or was skipped, and any unresolved findings.
