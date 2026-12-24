# dotfiles

Personal dotfiles and configuration files, managed as a git repository.

## Structure

- `AGENTS.md` — global agent instructions, linked to `~/AGENTS.md`.
- `install.sh` — links top-level files into `$HOME`.
- Tool-specific config lives in its own directory and ships with its own installer:
  - `micro/` — micro text editor configuration. See [`micro/README.md`](./micro/README.md).

## Installation

Link the top-level files:

```bash
./install.sh
```

Then run any tool-specific installers you want:

```bash
./micro/install.sh
```

Each installer backs up existing target files before creating symlinks. To add a new tool, create a directory for its config and put an `install.sh` alongside it.
