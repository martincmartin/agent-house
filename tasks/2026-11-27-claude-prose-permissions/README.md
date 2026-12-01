# Claude prose permissions

This task separates Claude's permission to write public prose from the shared
writing practices. Read [PLAN.md](PLAN.md) for the alternatives and ranking.
The current installation rules are in
[harnesses.md](../../docs/harnesses.md#user-level-instructions).

The user clarified that an explicit first-draft request grants permission.
A general presentation request does not grant permission for speaker notes,
narration or an accompanying article.

## Implementation

The installer composes shared instructions with one policy source. Codex
keeps its existing shared instruction link. Claude Code gets the policy
without a condition; the other harnesses get a Claude-only condition.
The Slidev skill points to the model's user-level prose permissions.

The compositor uses Bash and the existing atomic writer. It migrates only
instruction links to the shared source and rewrites only owned generated
files. Unknown files and links remain unchanged. Generated instructions need
another installer run after either source changes.

The error summary now states that unowned files stay unchanged. The earlier
summary said nothing was replaced, although independent setup can still
update owned files after a failure. Its tests repeated that wording. The
updated assertions check the narrower ownership guarantee.

## Files

- [PLAN.md](PLAN.md): scope, evidence, options, ranking and validation plan
- [snapshot/](snapshot/): installer, test tools and source configuration used
  to reproduce the installer checks
- [evidence/check.txt](evidence/check.txt): complete canonical validation log
- [evidence/snapshot-install.txt](evidence/snapshot-install.txt): saved
  snapshot tested with macOS Bash and Python
- [evidence/timing.txt](evidence/timing.txt): validation timing comparison

The public-writing file in the snapshot comes from commit `f145fe4`.
The user's ongoing edits to that skill were not read, changed or copied.
The installer tests check skill discovery and links without interpreting
that skill's prose.

## Reproduce

From this task directory, run:

```bash
bash snapshot/tools/test-install
PATH="/usr/bin:$PATH" bash snapshot/tools/test-install /bin/bash
```

The second command uses macOS Bash and Python when they are available.
The tests use temporary homes and a fake Claude command. They never install
into the real harness directories or run a model.

No commit, publication or installation into the real home was performed.
Configuration tests do not establish that a model will follow the policy.

2026-11-30: The policy now also applies to ChatGPT, including Codex and GPT
models. Its source is `user/public-prose.md`. Codex receives generated
instructions; other multi-model harnesses receive a Claude-or-GPT condition.

## Results on 2026-11-27

- `tools/check` passed, including both installer test runs, Python checks,
  status-line tests, plugin checks and TypeScript checks.
- The saved snapshot passed with Bash 3.2 and Python 3.9.
- The Slidev skill passed its metadata validator.
- Source comparisons confirmed that the installer, tests, shared
  instructions, prose policy and Slidev skill match their saved copies.
- Full validation took 19.84 seconds before this change and 24.23 seconds
  after it in single sequential measurements. The added migration and
  failure tests account for the extra work. Bash file reads avoid separate
  `cat` processes when comparing generated content. All checks remain enabled.

2026-11-27: The user approved committing this task with the reviewed
public-writing updates and regenerating all five harness configurations.

2026-11-30: [The installed-source check](../2026-11-30-install-source-check/PLAN.md)
inspects generated headers before writes. A different checkout now stops the
whole installation before independent setup can change configuration.

2026-12-01: [Shared prose permissions](../2026-12-01-shared-prose-permissions/PLAN.md)
move the policy into `user/AGENTS.md` for every model and harness. The separate
`user/public-prose.md` source and model conditions are removed.
