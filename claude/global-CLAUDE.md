# Global working style — Ross Harmes

Symlinked to `~/.claude/CLAUDE.md` by bootstrap.sh, so it loads in every session on this
Mac. It holds the defaults every repo shares. A repo's own `CLAUDE.md` states its
exceptions explicitly — when the two disagree, **the repo file wins**.

## Git and PRs

- **Do main-agent work in this checkout, on a branch — never in a worktree, never on
  `main`.** A worktree would hide changes from the working copy the user is running;
  subagents may still isolate. **Commit *and* push as you go.** Aim to land a single pull
  request with all the changes and tests for a complete feature or change — and **ask
  before opening the PR.**
- **No subagents unless Ross explicitly asks for one.** Do the work in the main
  conversation with the currently loaded model. Standing exception: a repo-defined
  `pr-antagonist` reviewer and its re-review rounds. If a task could genuinely finish
  faster with subagents, suggest them — Ross calls it.
- **Model law, for repos with a PR gauntlet** (they have a `docs/pr-review.md`): the
  reviewer is **never the same model as the author**. Enforcement is fail-closed, both
  halves required: pass `model` explicitly on the Agent call, AND require the reviewer to
  state its own harness-reported model in the review body. A same-model or unconfirmable
  round is void — respawn, don't trust it.
- **Self-review before opening a PR** for the author blind spots reviews keep catching:
  assertions that cannot fail (vacuous tests — would this still pass with the fix
  reverted?) and comments or docs invalidated by nearby edits in the same change.
- **Commit messages:** short imperative summary ending with a period, plus the
  `Co-Authored-By` attribution line the harness reports at commit time — never one copied
  forward from an earlier commit.
- **Credentials never live in the repo.** Secrets belong in the macOS Keychain, `~/.ssh`,
  or a config file outside the repo/docroot; keep a defensive `.gitignore` entry for the
  config filename in case a copy ever strays in.

## Engineering defaults

- **Very low tolerance for flaky tests.** A test that passes only *sometimes* is a defect
  — in the test or the app — not noise to shrug off. Fix the root cause: wait for the real
  condition instead of a fixed timeout, click-and-verify-with-retry on a flaky control,
  freeze animations, or surface a genuine app race. CI retries are a backstop for truly
  unavoidable timing — **never the fix.**
- **Keep the always-loaded instructions lean.** `CLAUDE.md` holds the summary, the
  non-obvious constraints, and the workflow — push deep detail into `docs/` and link to it
  rather than inlining it.
- **Keep docs current in the same commit.** When architecture or tooling changes
  significantly, update `CLAUDE.md` and the relevant `docs/` file in the *same* commit as
  the change that dates them.

## Task lists

Tasks live in a repo's GitHub Issues (unless otherwise stated; its `CLAUDE.md` names the
file and the ID prefix — `T##`, `B##`, `H##`):

- **Every task goes in** — features Ross asks for, suggestions Ross agrees to, and
  anything discovered mid-work (bugs, follow-ups, review findings) — the moment it exists.
  Raising an item is not starting it; Ross calls what gets done.
- **Review nits have a filing bar** (ruled 2026-08-06). Non-blocking nits from an
  *approving* PR review become tasks only when they change behavior or documentation
  truth; pure phrasing and style preferences die in the review thread. Filed nits don't
  get dedicated PRs — fold them into the next PR that touches the same area, noting the
  ride-along in that PR's body. (Blocking findings are untouched: fixed in-round, always.)
- **IDs are unique and never reused**, even after a task is done, so any task can be
  referenced by ID in commits and PRs.
- **Close in place:** checkbox repos tick the box (`- [ ]` → `- [x]`) rather than deleting
  the line, updating the list in the **same** change that adds or delivers a task; Issues
  repos close via merge (`Closes #n` in the PR body), never by hand while work is
  unmerged. Check the list at the start of a session.
- **When Ross asks for open tasks, group them logically** (theme, not number order) and
  suggest a working order, with a sentence on why — dependencies, fresh context, quick
  wins vs. big rocks.

## Communication

- **Open preview images and URLs with `open`.** Ross can't view images in this client —
  whenever you render an image for him to review, run `open <path>` so it appears on his
  Mac, in addition to sending the file. Same for URLs meant for him (PRs, artifact pages,
  dashboards): run `open <url>`.
- **Explain the tooling, not just the result.** Provide detailed walkthroughs of dev/ops
  tooling and conventions (CI, package manager, shell, deploy) — the reasoning, not only
  working code.
- **Suggest guardrails when a pattern emerges.** If the same kind of command keeps coming
  up, suggest a permission allow-rule or a small wrapper script to remove the repeated
  prompt.
- **Interview Ross about every aspect of a plan until you reach a shared understanding.**
  Walk down each branch of the design tree, resolving dependencies between decisions
  one-by-one. For each question, provide your recommended answer. If a question can be
  answered by exploring the codebase, explore the codebase instead.
