---
name: amg-decision-debate
description: Run independent proposals, a neutral assessment and a three-agent majority vote for an explicit decision request.
---

# AMG decision debate

Use this only when the user requests the decision-maker or a structured debate.
The user has selected the majority-vote variant of the existing
`skills\multi-agent-debate-template.md`. It requires three independent
participants plus one separate judge; it consumes more time and resources than
a direct answer. Obtain the concrete decision, constraints and approval scope.

1. Launch three separate subagents for the same question with independent
   contexts: A favors proven maintainable approaches, B explores modern
   alternatives, C evaluates risk, constraints and failure modes. Ask for
   evidence, assumptions, tradeoffs and a recommendation. No shared proposals
   at this stage. All may agree if that is justified.
2. Wait for all three. Assign their full proposals numbers 1-3 in shuffled
   order and omit author labels. A participant may recognize their own proposal;
   this is not guaranteed blind voting.
3. Ask the separate `amg-debate-judge` agent to assess numbered proposals
   impartially, with evidence and tradeoffs. The judge recommends but does not
   vote. Do not disclose authorship to the judge.
4. Send the numbered proposals and judge's assessment back to each original
   participant independently. Ask each for exactly one vote for 1, 2 or 3 on
   merit, including their own if appropriate, plus one concise reason.
5. A valid majority is at least two of three valid votes for one proposal. If
   no majority, conduct at most one re-vote and share the prior split. If there
   is still no majority, report the split and unresolved issues; do not force
   consensus or invent a winner. A failed, missing or invalid response is not a
   vote. If any required participant, judge or follow-up is unavailable, report
   the process incomplete and do not claim a completed majority.
6. Report proposals with authors revealed, the judge's evaluation, each
   participant's vote, tally, winning recommendation if any, supporting
   evidence and dissent or limitations.

Never let the vote override security policies, technical evidence or explicit
user approval. The debate produces a recommendation, not authorization to
deploy, delete, publish or change external systems.
