# Bridge Protocol Reference

## Worker report

```txt
BRIDGE_REPORT
FROM: <agent-name>
TASK: <task-id or short task>
STATUS: in-progress|done|blocked|needs-review
SUMMARY:
FILES:
BLOCKERS:
NEXT:
```

## Master task packet

```txt
FROM: <master-name>
TO: <worker-name>
TYPE: task
TASK: <short-id>
ASK: <specific request>
CONSTRAINTS: read-only unless explicitly authorized; report back with BRIDGE_REPORT.
```

## Worker behavioral contract

- Report to master via `bridge send <master> ...`.
- Do not message the operator directly unless blocked/high-risk.
- Do not create loops.
- Keep reports short and actionable.
- Do not edit unless the task explicitly authorizes edits.

## Master behavioral contract

- Delegate bounded tasks.
- Collect and synthesize.
- Ask the operator before risky/destructive operations.
- Stop workers when they are no longer needed.
