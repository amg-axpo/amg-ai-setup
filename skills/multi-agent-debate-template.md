# Reusable Multi-Agent Debate & Vote Process

Use this template in any session (paste it to Copilot CLI, or have Copilot follow it) to get
3 independent perspectives on a question, an impartial evaluation, and a majority vote.

## Roles

| Agent | Lens (forces divergence, not a fixed bias) |
|---|---|
| **Agent A — Pragmatist** | Favors proven, low-risk, industry-standard, easiest-to-maintain solutions. |
| **Agent B — Innovator** | Favors the most modern/optimal architecture or approach, even if less conventional. |
| **Agent C — Skeptic/Constraints** | Focuses on risks, cost, security, simplicity, edge cases, and what could go wrong with A's and B's instincts. |
| **Agent D — Judge** | Impartial evaluator. No stake in any proposal. Assesses only on facts, evidence, and documentation. |

Rule: if the question genuinely has only one reasonable answer, A/B/C must say so plainly
instead of inventing artificial disagreement — alignment is a valid outcome.

## Orchestration steps (what Copilot does per question)

1. **Dispatch** — Send the question in parallel to Agent A, B, C as independent background
   agents (`task` tool, `mode: background`, no shared context between them). Each is told:
   "Give your own independent proposal/answer from your lens. Justify with reasoning/evidence.
   Don't reference the other agents."
2. **Collect** — Wait for all 3 responses (`read_agent`).
3. **Anonymize** — Label responses as Proposal 1 / 2 / 3 in randomized order (hide which
   persona wrote which) to avoid bias in judging/voting.
4. **Judge** — Send the 3 anonymized proposals to Agent D with instructions to evaluate purely
   on facts/documentation/technical merit, identify strengths/weaknesses of each, and give a
   reasoned recommendation (not a vote — just an opinion with evidence).
5. **Vote** — Send Agent D's evaluation + the 3 anonymized proposals back to Agent A, B, and C.
   Each independently casts exactly one vote for Proposal 1, 2, or 3 — evaluating on merit only,
   ignoring which one they originally authored (state this explicitly in the prompt: "vote for
   the best solution even if it isn't your own").
6. **Tally** — A proposal needs ≥2 of 3 votes to win.
   - If no proposal reaches 2 votes (e.g., 1/1/1 due to an invalid/abstained vote), re-run step 5
     once, sharing the prior vote split, and force a decisive re-vote.
7. **Report** — Present: the 3 original proposals (with authorship revealed), the judge's
   evaluation, the vote tally, and the winning proposal with rationale.

## Prompt skeletons

**To A/B/C (dispatch):**
> Question: <question>
> You are Agent [A: Pragmatist / B: Innovator / C: Skeptic]. Give your own independent answer
> to this question from that lens, with reasoning. If you genuinely believe there's only one
> reasonable answer, say so directly rather than manufacturing disagreement. Do not assume what
> other agents will say.

**To Judge (D):**
> Here are 3 independent proposals answering: <question>
> Proposal 1: <...>  Proposal 2: <...>  Proposal 3: <...>
> Evaluate each on facts, technical merit, and documentation/evidence only. Note strengths and
> weaknesses of each. Give your own reasoned recommendation for which is strongest, or note if
> multiple are equally valid. Do not guess or reveal authorship.

**To A/B/C (vote):**
> Here is an impartial judge's evaluation of the 3 proposals: <judge's output>
> Proposals (anonymized): 1: <...> 2: <...> 3: <...>
> Cast exactly one vote (Proposal 1, 2, or 3) for the best solution, based on merit only —
> even if it's not the one you originally wrote. Give a one-line reason.

## Notes
- Agents are re-created per question (stateless) unless you want a running debate thread — in
  that case keep them as idle background agents and reuse via `write_agent`.
- Keep A/B/C prompts free of the word "bias"/persona name during the vote step framing — just
  remind them to judge on merit, not authorship.
