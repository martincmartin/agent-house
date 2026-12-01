# Detect a different installation source

This task records why the installer checks installed sources before writes.
Read it when revisiting source ownership or the handling of another checkout.
The alternatives and ranking are in [PLAN.md](PLAN.md). The current rules are
in [harnesses.md](../../docs/harnesses.md#installed-source-checkout).

The installer reads generated headers and symlink destinations in the selected
installation paths. If any identified source differs, it reports all sources
and exits before configuration writes or plugin commands. A single existing
source gets a command that is quoted for the shell. Mixed sources require
conflict resolution. A missing installer requires restoration or path repair.

## Cause and prevention

The ownership checks treated each file independently. This preserved unowned
files, but hid the common cause and allowed independent writes before failure.
Earlier tests covered file conflicts within one source checkout. They did not
install from a second checkout and then rerun the original installer.

The new check and regression tests prevent this case. They cover generated
instructions and agents, legacy instruction links, skills, harness files,
relative links, mixed and removed sources, harness selection, and overrides.
They also check destination modification times and fake plugin-command logs.
The correction needs no new instruction or watchlist entry.

## Evidence and reproduction

- [evidence/check.txt](evidence/check.txt): successful `tools/check` log
- [evidence/check-baseline.txt](evidence/check-baseline.txt): successful checks
  from a temporary copy with the original installer and tests
- [evidence/local.stderr.txt](evidence/local.stderr.txt): the new diagnostic
  from this worktree against the real installed configuration; exit status 1
- [evidence/local.stdout.txt](evidence/local.stdout.txt): empty installation
  output from that check
- [evidence/snapshot-install.txt](evidence/snapshot-install.txt): saved
  snapshot regression results with macOS Bash and Python
- [snapshot/](snapshot/): installer, regression tools and source configuration
  used for the saved checks

From this directory, run:

```bash
bash snapshot/tools/test-install
PATH="/usr/bin:$PATH" bash snapshot/tools/test-install /bin/bash
```

The tests use temporary homes and a fake Claude command. They do not change
the real harness configuration or run a model. The direct worktree invocation
also stopped before writes and before Claude plugin commands.

## Results on 2026-11-30

`tools/check` passed, including Bash 5.3/Python 3.15 and Bash 3.2/Python 3.9
installer tests, Python checks, status-line tests, plugin checks and TypeScript
checks. No checks were removed or reduced.

Full validation took 25.84 seconds before this change and 28.15 seconds after
it in single sequential measurements. The difference is 2.31 seconds (about
9 percent), including the new regression cases and the read-only source pass.
The initial sandboxed baseline attempt could not access caches or downloads;
the saved measurements both used the required access and passed.

The change was not committed, published or installed into the real home.

2026-11-30: The user approved committing and pushing this task with linear
history through `main`.
