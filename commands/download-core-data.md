---
description: Extract CoreData sqlite files from a booted iOS simulator to ~/Downloads
---

Extract CoreData sqlite from a booted iOS simulator. Follow each step using Bash and AskUserQuestion.

The argument `$ARGUMENTS` may contain: a bundle ID, a simulator name/UUID, or both.
Parse `$ARGUMENTS` to pre-fill known values and skip prompts where possible.

## Step 1 — Resolve bundle ID

If `$ARGUMENTS` contains a value that looks like a bundle ID (contains dots, e.g. `com.example.app`), use it.
Otherwise use AskUserQuestion to ask: "Enter the app bundle ID (e.g. com.example.app)".

Store as `BUNDLE_ID`.

## Step 2 — List booted simulators

```bash
xcrun simctl list devices booted -j
```

Parse JSON. Build list of `{ name, udid }` for each booted device.
If none booted, say "No simulators are booted" and stop.

## Step 3 — Pick simulator

If `$ARGUMENTS` contains a simulator name or UUID (not a bundle ID), match it against the list.
- One booted: use automatically.
- Multiple booted: use AskUserQuestion to show names, let user pick.

Store chosen UDID as `SIM_UUID` (raw UDID string, e.g. `A1B2C3D4-5678-...`).

## Step 4 — Find app Data container

```bash
bash .claude/commands/download-core-data/find-data-container.sh "{SIM_UUID}" "{BUNDLE_ID}"
```

If empty result, say "`{BUNDLE_ID}` not installed or never launched on this simulator" and stop.

Store result as `DATA_CONTAINER`.

## Step 5 — Find sqlite files

```bash
bash .claude/commands/download-core-data/find-sqlite-files.sh "{DATA_CONTAINER}"
```

Collect all paths. If no files found, say "No sqlite files found in this container" and stop.

## Step 6 — Pick sqlite

- One file: use automatically.
- Multiple: use AskUserQuestion showing filenames (not full paths) plus an "All" option.

## Step 7 — Copy to ~/Downloads

Pass selected file path(s) as separate quoted arguments:

```bash
bash .claude/commands/download-core-data/copy-sqlite.sh "/path/to/file1.sqlite" ["/path/to/file2.sqlite" ...]
```

Report each line of output.
