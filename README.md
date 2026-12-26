# dotfiles

Personal dotfiles and configuration files, managed as a git repository.

## Structure

- `AGENTS.md` — global agent instructions, meant to be symlinked to `~/AGENTS.md`.
- `.commandcode/taste/` — Command Code learned preferences.

Tool-specific config lives in its own directory and ships with its own installer and `README.md`.

## Installation

Symlink the top-level files into `$HOME`, e.g.:

```bash
ln -s "$PWD/AGENTS.md" ~/AGENTS.md
```

Then run any tool-specific installers you want.
