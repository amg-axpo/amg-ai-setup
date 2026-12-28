# Example prompts

Select an agent with `/agent`, then adapt one of these prompts:

- `amg-powerbi-expert`: "Review the open model's sales measures and explain
  any filter-context issues. Do not publish changes."
- `amg-databricks-engineer`: "Inspect this ingestion pipeline and implement a
  tested incremental-load improvement locally. Do not run production jobs."
- `amg-mongodb-expert`: "Review this schema and query for likely indexing
  issues using local files. Do not connect to Atlas."
- `amg-dba-expert`: "Review this SQL migration for locking, compatibility and
  rollback risks. Do not execute it."
- `amg-code-reviewer`: "Review the current diff for correctness and regressions."
- `amg-cicd-expert`: "Review the GitHub Actions workflows for unsafe PR
  triggers and deployment permissions. Do not modify settings."
- `amg-orchestrator`: "Coordinate the relevant specialists to implement and
  validate this feature in separate files. Ask before any deployment."
- `amg-decision-maker`: "Run the decision debate on whether this workload
  should use Import or DirectQuery. State the decision criteria and constraints."
