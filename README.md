# AMG AI setup

Personal Copilot CLI team for Power BI/Fabric, Databricks, MongoDB, databases
and delivery engineering. The existing `skills` and debate template remain
the source of their original content.

## Team

`agents` contains six individually selectable specialists:
`amg-powerbi-expert`, `amg-databricks-engineer`, `amg-mongodb-expert`,
`amg-dba-expert`, `amg-code-reviewer` and `amg-cicd-expert`.
`amg-orchestrator` coordinates work. `amg-decision-maker` runs the debate;
`amg-debate-judge` is its separate neutral evaluator. The debate uses three
participants and a judge, not three total agents.

Definitions and the debate skill are maintained here. Run
`scripts\install-team.ps1` to copy only these named profiles and the debate
skill into your personal Copilot directories. It refuses to overwrite a
different existing file unless `-Update` is specified; review local
modifications first. Re-run after editing the sources. It does not install
plugins, configure MCP, grant permissions or initialize a Git repository.
The repository's `.github\copilot-instructions.md` applies in this folder,
not globally.

```powershell
& 'C:\Users\GUILARRA\CodeRepos\amg-ai-setup\scripts\install-team.ps1'
```

Start a new Copilot session in the project you want to work on. Use `/agent`
to select an individual specialist, `amg-orchestrator`, or
`amg-decision-maker`. See `examples\prompts.md`. In a session, `/skills` and
`/env` show loaded capabilities. Availability of delegation, tool access and
plugins depends on the host and permissions; profiles are instructions, not
guarantees of autonomous multi-agent execution.

The Power BI plugin, Databricks and Fabric skills are reused if installed and
enabled. MongoDB Atlas is currently disabled; enabling it or authenticating is
a separate user decision. Never store secrets in this folder.

## Guardrails and testing

Keep manual approvals and least-privilege credentials. Review external actions,
deployments, destructive operations and any sensitive-data disclosure.
Reviewers are instructed to be read-only; enforce access separately.

Run `tests\test-team.ps1` from PowerShell after changes. It validates profile
structure, names, references and the installed copies; it cannot prove model
behavior. `tests\scenarios.md` supplies manual behavioral checks. The debate
skill detects missing participants and will report an incomplete process; it
must not fabricate votes or override policy.
