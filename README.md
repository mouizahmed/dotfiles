# dotfiles

Configs for Neovim, Ghostty and tmux, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Setup

```sh
git clone https://github.com/mouizahmed/dotfiles ~/dotfiles
cd ~/dotfiles
stow nvim ghostty tmux agents
```

Each folder mirrors the path under `~`, so `stow nvim` links `~/.config/nvim` to `nvim/.config/nvim`.

## Agents (`agents/`)

Shared global agent instructions and skills for Codex, Antigravity (AGY), and Claude Code live in `agents/.agents/`:

- `agents/.agents/AGENTS.md` — linked to `~/.codex/AGENTS.md`, `~/.claude/CLAUDE.md`, and `~/.gemini/config/GEMINI.md`
- `agents/.agents/skills/<name>/SKILL.md` — read natively by Codex (`~/.agents/skills/`) and linked to AGY (`~/.gemini/config/skills`). For Claude Code (which manages `~/.claude/skills/synced/`), symlink individual skills into `agents/.claude/skills/<name>` (pointing to `../../.agents/skills/<name>`) and `~/.claude/skills/<name>`.
