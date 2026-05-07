# Bridge Orchestration Playbooks

## Drift cleanup playbook

Use rounds:

1. Investigation only
   - One worker per repo or repo cluster.
   - Ask for branch status, commits unique to staging/main, likely cherry-picks, conflicts, and risk.
   - No edits.
2. Master synthesis
   - Collect reports.
   - Build global order of operations.
   - Ask the operator before executing.
3. Execution
   - Assign explicit cherry-pick/conflict tasks.
   - Workers report files touched and tests run.
4. Review
   - Optionally spawn reviewer agents with `role=reviewer`.
   - Capture summaries and ask for adversarial review.

## Test matrix

Exercise all combinations:

- Codex master, two Claude workers.
- Claude master, two Codex workers.
- Codex master, one Claude worker and one Codex worker.
- Claude master, one Claude worker and one Codex worker.

The behavior should be identical because bridge uses role/kind metadata rather than vendor-specific assumptions.

## Layout expectation

The master should run in a clean tmux window. Bridge keeps master on the left and workers stacked on the right. If the user starts from a crowded tmux window, ask them to move/resume master in a clean window unless they explicitly accept layout churn.
