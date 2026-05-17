# iOS Simulator Marketplace

A collection of Claude Code slash commands for iOS simulator workflows.

## Install

Copy the command files you want into your project's `.claude/commands/` directory.

```bash
# example: install download-core-data
cp -r commands/download-core-data.md commands/download-core-data your-project/.claude/commands/
```

---

## Commands

### `/download-core-data [bundle-id] [sim-name]`

Extracts CoreData sqlite files from a booted iOS simulator to `~/Downloads`.

**Arguments** (optional, any order):
- Bundle ID — e.g. `com.example.myapp`
- Simulator name or UDID — e.g. `iPhone 16 Pro`

**Examples:**
```
/download-core-data
/download-core-data com.example.myapp
/download-core-data com.example.myapp iPhone 16 Pro
```

**What it does:**
1. Lists booted simulators — prompts if multiple are running
2. Finds the app's Data container by bundle ID
3. Scans `Documents/` and `Library/Application Support/` for `.sqlite` files
4. Prompts to pick one or copy all
5. Copies to `~/Downloads/`

**Helper scripts** (in `commands/download-core-data/`):

| Script | Purpose |
|--------|---------|
| `find-data-container.sh` | Locates the app's Data container by bundle ID |
| `find-sqlite-files.sh` | Finds all `.sqlite` files in the container |
| `copy-sqlite.sh` | Copies selected files to `~/Downloads/` |
| `find-sim-uuid.py` | Resolves simulator name/UUID from `simctl` JSON |

---

## Contributing

PRs welcome. Each command needs:
- `commands/<name>.md` — Claude instruction file with frontmatter `description:`
- `commands/<name>/` — helper scripts (if any), executable (`chmod +x`)
