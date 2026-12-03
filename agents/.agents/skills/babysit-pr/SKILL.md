---
name: babysit-pr
description: Monitor a pull request through CI and review. Use when the user asks to monitor, watch, or babysit a PR, or watch CI after a push.
---

# Babysit PR

Standardize PR and CI monitoring across agents without ad-hoc polling loops.

## Waiting

Never write your own watcher, polling loop, or `sleep` loop. Use one watcher
per PR: `watch_pull_request` in T3 Code, `scripts/pr-wait` everywhere else.
Never run both on the same PR — every watcher on a GitHub account shares one
rate limit.

### In T3 Code: `watch_pull_request`

Handle existing checks and comments first. Then call `watch_pull_request` and
end your turn. T3 Code wakes you when a check fails, required checks pass,
someone comments or reviews, or the branch conflicts.

- **Only the thread that owns the PR watches it.** If you are a delegated child
  task, never call `watch_pull_request`. Do not watch PRs you are not working on.
- **A wake is news, not a merge decision.** Verify readiness yourself.
- **Unwatch when you hand off.** A watched thread stays Working and out of the
  user's inbox. When you stop (ready, blocked, or asking a question), call
  `unwatch_pull_request` first. A merge or close ends the watch on its own.
- **"Stopped watching, could not read it"** usually means GitHub's GraphQL rate
  limit is exhausted. Run `gh api rate_limit --jq .resources.graphql` before
  watching again. If `remaining` is near 0, wait for `reset` instead of
  retrying in a tight loop.

### Everywhere else: `scripts/pr-wait`

Run `scripts/pr-wait` from this skill's directory (use its absolute path):

```bash
<skill-dir>/scripts/pr-wait <pr> [--repo owner/name] --until green
```

It prints one line per real event and tracks state in `~/.local/state/pr-wait/`
so nothing is lost across restarts. Exit codes: `0` when the `--until`
condition is met or the PR merges, `1` when action is needed (required check
failed, conflicts, unresolved threads, PR closed), `2` on bad input or if
another `pr-wait` already watches the same PR.

- `--until green` (default for most repos): required CI checks pass on the
  current head (all checks if none are required).
- `--until ready`: green checks, no unresolved threads, and Greptile/Macroscope
  review complete — only use on repos configured with those bots.
- `--until any-change`: exit on the first event.

In Claude Code, run it with the Monitor tool (`timeout_ms: 3600000`) so each
line wakes you. Elsewhere, run it as a single background/long command. Restart
it after pushing or handling an exit `1`. If it reports another PID already
watching the PR, do not start a second one.

With either watcher: when an event needs no action, stay quiet — never post
"still waiting".

### Direct push (no PR)

When watching CI after pushing directly to `main` or a branch with no open PR,
neither `watch_pull_request` nor `pr-wait` applies. Use `gh` directly:

```bash
gh run list --commit $(git rev-parse HEAD) --limit 5
gh run watch <run-id> --exit-status
```

If a run fails, fetch only the failing step logs with
`gh run view <run-id> --log-failed`.

## GitHub rate limits

`gh pr create`, `gh pr view`, and `gh pr checks` use GraphQL. When GraphQL is
exhausted, the REST limit is separate and usually still has room:

- Read PR: `gh api repos/<owner>/<repo>/pulls/<n>`
- Read checks: `gh api repos/<owner>/<repo>/commits/<sha>/check-runs`

## Reviews and failures

Only act on checks and comments newer than the latest push. Verify every
reviewer or bot finding against the source before editing code.

- Fix real bugs and repo CI failures; distinguish them from infrastructure flakes.
- Keep the PR scoped to the user's goal. Decline scope-creep suggestions
  (unneeded tests, irrelevant edge guards, speculative abstractions) with a
  concise written reason and note them as follow-ups. Prefer fixes that narrow
  or delete code.
- If a review bot (e.g. CodeRabbit) is advisory, verify its findings like any
  other, but never block or wait on it.

## Base branch and merging

`watch_pull_request` reports conflicts only, not `BEHIND` state — check whether
the base branch moved before declaring a PR ready.

- If an overlapping PR makes this one obsolete, stop watching, report it, and
  ask before closing.
- If the PR branch is `BEHIND` or conflicting, rebase onto `origin/<base>`,
  resolve straightforward conflicts (abort and ask if conflicts are ambiguous),
  push with `--force-with-lease`, and wait for green again. Never force-push or
  rewrite `main`/`master` or shared branches.
- Merge only when the user explicitly requested it; otherwise unwatch and
  report that the PR is ready. Right before merging, run `git fetch` and confirm
  the PR is not `BEHIND` or `DIRTY` and checks are green on the latest head.
