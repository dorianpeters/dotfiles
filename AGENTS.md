## CLI Tooling

Prefer these non-interactive CLI tools over standard POSIX equivalents (no pagers or TUIs):

- **`rg` (ripgrep):** Use instead of `grep` (respects `.gitignore`). Use `rg -l` to list matching files first and `-t <lang>` to filter.
- **`fd`:** Use instead of `find` (e.g., `fd -e ts "auth"`).
- **`ast-grep`:** Use instead of regex/`sed` for syntax-aware search and refactors (e.g., `ast-grep -p 'oldFn($A)' -r 'newFn($A)' -U`).
- **`jq`:** Use to inspect or slice JSON files/outputs instead of reading whole files or writing throwaway scripts.
- **`gh`:** Use for GitHub PRs, issues, and CI logs (`gh pr diff`, `gh pr view --comments`, `gh run view --log-failed`).

## Commit Messages

- Never name or credit the AI agent in commit messages (no attribution lines or footers).
