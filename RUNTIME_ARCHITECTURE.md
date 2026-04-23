# Deterministic Codex Runtime

This repository now includes a deterministic local runtime with a single execution spine:

`bin/codex -> bin/codex-brain -> schema/plan.schema.jq -> bin/codex-exec -> bin/tools.sh`

## Core guarantees

- Single authoritative entrypoint: `bin/codex`
- Strict JSON planning contract with schema validation (jq)
- Unified tool registry (`bin/tools.sh` only)
- Persistent memory in `memory/`
- Append-only daily execution logs in `logs/executions/`
- Checkpoint snapshots in `checkpoints/` before destructive operations

## Memory model

- `memory/state.json`
- `memory/goals.json`
- `memory/context.json`

The files are initialized automatically on first run and updated per execution.

## Usage

```bash
./bin/codex "create file notes/todo.txt hello"
./bin/codex "edit file notes/todo.txt updated"
./bin/codex "backup file notes/todo.txt"
```

Compatibility wrappers (`start.sh`, `bin/start-codex.sh`, `engine/run.sh`, `engine/exec.sh`) all delegate into this single spine.
