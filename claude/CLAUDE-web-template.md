<!-- Template for a new web project's CLAUDE.md. Copy into the repo root as CLAUDE.md,
     fill the <placeholders>, and delete the sections that don't apply (e.g. Database
     changes for a static site). Distilled from sano and harm.es — the deploy rules in
     particular are lessons those repos learned live. -->

# <Project> — <one-line description>

A web app: plain HTML/CSS/JS frontend, **no build step** (`index.html`, `css/`, `js/`,
`fonts/`), plus <a small PHP/MySQL API in `api/` | no server-side code>. Source on GitHub
(`rharmes/<repo>`); deployed to <domain> (<host>) via `tools/deploy.sh` over the `<alias>`
ssh alias. Primary test target: <Safari on iPhone (iOS PWA) | desktop browsers>.

The global `~/.claude/CLAUDE.md` defaults apply (branch flow, no subagents, flaky-test
rule, task-list mechanics). This file holds what's specific to this repo.
<!-- If this repo diverges from a global default — e.g. commits straight to main — say so
     HERE, explicitly, so the two files never silently conflict. -->

## Reference docs (load with `@` at session start instead of scanning the code)

- **`@docs/architecture.md`** — file + function map and control flow. Create as the code
  takes shape; keep current in the same commit as the change it describes.
- **`@docs/data-model.md`** — data shapes, localStorage keys, DB schema.
- `docs/style-guide.md` — visual tokens + components, the design source of truth. When a
  change alters a shared style, mirror it here in the same change.

## Non-negotiable constraints

- **No external requests at runtime.** Fonts are self-hosted woff2; icons are an inline
  SVG sprite; no analytics, no CDN, no third-party anything. The only network calls are
  same-origin `fetch()`es to `api/`. Outbound `<a href>` links are fine — user-initiated
  navigation, not page loads. Verify with a headless load asserting the external-request
  count is 0; don't eyeball it.
- **Secrets live outside the docroot.** The PHP config (`<name>-config.php`: DSN, user,
  pass, API keys) sits one level above the web root — on the server and for local dev —
  read at runtime, never committed. Defensive `.gitignore` entry for the filename.
- **Respect `prefers-reduced-motion`** — suppress decorative motion under it.
- **Light and dark theme tokens stay in sync** — the tokens live in one place with a light
  block and a dark `@media` block; change **both**.

## Workflow for every code change

1. Edit, then `tools/format.sh` (Prettier over HTML/CSS/JS/PHP; `--check` is the CI form).
   If the backend is PHP, **pin `phpVersion` in `.prettierrc` to the server's PHP** — the
   plugin otherwise normalizes to newer syntax that parses locally and 500s live.
2. `node tools/stamp-version.mjs` — rewrites the `?v=` content-hash stamps. Run **after**
   formatting; never hand-edit a stamp.
3. `tools/test.sh` — full suite (tiers: `--static/--unit/--data/--api/--ui`).
4. **Every new user-facing feature gets a one-click scenario in `tools/dev-seed.html`** —
   features gated behind progress/state won't show on a fresh localhost. Pure refactors
   with nothing to demo can skip it.
5. Serve locally (`php -S 127.0.0.1:8000` from the repo root; `python3 -m http.server`
   for frontend-only checks) and **ask Ross to review before committing.** Screenshots in
   both light and dark mode; pixel-diff anything visual.
6. Commit per the global conventions. **Push and deploy only when Ross asks.**

## Testing (the non-obvious bits)

- `node:test` for pure logic + data integrity; Playwright for HTTP + browser e2e.
- `php -S` is single-threaded — set `PHP_CLI_SERVER_WORKERS` in the Playwright
  `webServer`, or parallel browsers starve it and pages never settle.
- Freeze animations for e2e (inline `!important`; `{ force: true }` on clicks where
  pseudo-element animation can't be frozen); stub `Math.random` with a seeded PRNG if the
  app makes random draws, or type-specific assertions flake.
- Drive `prefers-reduced-motion` with `page.emulateMedia`.

## Deployment

- **`tools/deploy.sh`** rsyncs to the `<alias>` ssh alias — host, user, and key live only
  in `~/.ssh/config`, never in the repo. Bare run = dry run; `--go` ships.
- **The transfer is an allowlist, and that's the security boundary.** Only the public
  runtime files are named; a trailing `--exclude '*'` drops everything else. A deny-list
  fails open — a new repo file would ship silently. `CLAUDE.md`, `.git/`, `.claude/`,
  `docs/`, `tools/`, `tests/` must never reach a public webserver. A new public asset is
  added to the allowlist deliberately.
- **Never `rsync -a`, never `--delete`.** rsync applies source permissions to files it
  creates (macOS ships openrsync — no `--chmod`), so a `600` local file becomes a live
  403; chmod server-side, registered as an **EXIT trap** so it still runs when rsync dies
  partway. `--delete` would remove server-only files (host diagnostics, cron scripts);
  the flip side: stale remote files are cleaned up by hand over ssh, never automatically.
- **Post-deploy checks are assertions, not information.** Every public asset returns 200;
  internal paths (`/tests/`, `/docs/`, `/tools/`) are unreachable; exit non-zero on
  either failure.
- **Merging to `main` does not ship anything.** Deploying is a separate, explicit step —
  say so plainly rather than implying a merge went live.
- **Cache contract:** HTML is `Cache-Control: no-cache`; stamped css/js are
  `max-age=…, immutable` (busted by `?v=`); `api/` responses are `no-store`. Check live
  with `curl -sI` after deploying.

## Database changes (if the app has one)

- **Live schema changes go through a one-off idempotent `tools/migrate-*.php`** — never
  re-apply the full schema to an existing DB. A new column the code SELECTs is migrated
  **before** the code deploys. Fold the change back into the canonical schema file so a
  fresh DB matches.
