## CLI Tooling

- Prefer `ast-grep` over `sed`/`awk` for syntax-aware search and edits.
- Tools referenced here (`rg`, `fd`, `ast-grep`, `jq`, `gh`) must be installed (`scoop`/`winget` on Windows) rather than assumed to be on `PATH`.

## Shell

- On Windows, use PowerShell 5.1-compatible syntax (no `&&`, `||`, `?:`, `??`, `?.`); prefer Git Bash when POSIX syntax is needed.
- On Unix, use bash with `set -euo pipefail` in scripts.

## Commit Messages

- Use imperative mood.
- Never name or credit the AI agent in commit messages (no attribution lines or footers).

## Dotfiles Repo

- `AGENTS.md` is symlinked to `~/AGENTS.md` and loaded globally into every session — keep it short.
- A new tool gets its own directory with its config, `install.sh`, and `README.md`, and is listed in the root `README.md`.
- Installers must be idempotent, back up existing targets before overwriting, and use `set -euo pipefail`.
- Never commit secrets or tokens.
