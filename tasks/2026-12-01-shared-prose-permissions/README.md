# Shared permission rules for public prose

The public-prose permissions now live in `user/AGENTS.md` and apply to every
model and harness. The permission text is unchanged. The separate
`user/public-prose.md` source and model conditions are removed.

The installer generates each instruction file from the shared source. It
keeps ownership checks, atomic writes, legacy-link migration and silent
repeat runs. The Slidev reminder now refers to the shared permissions.

## Files

- [PLAN.md](PLAN.md): scope, options, ranking and validation plan
- [snapshot/](snapshot/): installer, test helpers and user configuration
- [evidence/check.txt](evidence/check.txt): successful canonical validation

## Validation on 2026-12-01

`PATH="/opt/homebrew/bin:$PATH" tools/check` passed. This includes the
installer checks with Bash 5.3 and Python 3.15, and Bash 3.2 and Python 3.9.
Python lint, formatting, types, 31 status-line tests, plugin checks and
TypeScript checks also passed.

The installer tests compare every generated instruction body with the
complete shared source. They check replacement of old conditional content,
source updates, idempotence, conflicts, source failures and failed writes.

An initial sandboxed run could not write to the tool cache. The successful
run used the required cache access. Tests use temporary homes and a fake
Claude command. They do not establish model compliance with instructions.

To reproduce the saved installer checks from this directory:

```bash
bash snapshot/tools/test-install
PATH="/usr/bin:$PATH" bash snapshot/tools/test-install /bin/bash
```

No commit or real-home installation was performed.

2026-12-01: The user approved committing the change, fast-forwarding `main`,
installing from that checkout and pushing to origin.
