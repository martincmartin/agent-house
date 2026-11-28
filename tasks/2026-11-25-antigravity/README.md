# Antigravity CLI support

This task records the addition of Antigravity CLI as a fifth harness.
Read [PLAN.md](PLAN.md) for the options, ranking, sources, and scope.
The current rules are in [harnesses.md](../../docs/harnesses.md#antigravity-cli).

## Decision

Use individual links in Antigravity's documented personal configuration
directory. Convert subagent metadata; express tool limits as instructions.
Keep Antigravity's inherited model and default command policy.
Do not install the Claude Code status line or status-band plugin there.

The installer includes `antigravity` by default and accepts it separately
through `--harness`. It preserves files that it does not own.
No commit, publication, or installation into the real home was performed.

## Files

- [PLAN.md](PLAN.md): sources, alternatives, ranking, and validation scope
- [snapshot/](snapshot/): installer, helpers, tests, and source configuration
  used for these checks
- [inputs/probe.md](inputs/probe.md): a Claude-format subagent with tool and
  model fields that must not pass unchanged to Antigravity
- [inputs/convert-agent-before.py](inputs/convert-agent-before.py): the
  converter before this change, from commit `5923d5f`
- [probe.sh](probe.sh): isolated installation, strict plugin validation, and
  CLI agent discovery; it does not run a model
- [compare-converters.py](compare-converters.py): byte comparisons for the
  two existing generated formats
- [evidence/check.txt](evidence/check.txt): successful canonical validation
- [evidence/antigravity.txt](evidence/antigravity.txt): CLI version, isolated
  installation output, JSON validation result, and agent discovery
- [evidence/converters.txt](evidence/converters.txt): byte comparison result

## Results on 2026-11-25

- `tools/check` passed, including Bash 5.3 with Python 3.15 and Bash 3.2 with
  Python 3.9. It also ran Ruff, mypy, 31 status-line tests, plugin validation,
  plugin tests, and the TypeScript checks.
- The installer tests cover Antigravity selection, default installation,
  skills, generated agents, per-harness files, conflicts, unrelated files,
  and a silent second run. Shared tests cover source failures and ownership.
- `agy 1.5.17` strict plugin validation accepted six skills and one converted
  agent. Its only finding was an informational note about the probe's logo.
- Agent discovery found the converted probe after its temporary copy became
  selectable. The generated installed form has `mainAgent: false`, so it
  does not appear in `agy agent` output.
- Ten conversions across Codex and OpenCode produced byte-identical output
  before and after the shared helper refactor.
- An initial sandboxed full check could not use tool caches. A complete run
  outside the sandbox passed.

No model ran. These checks establish configuration compatibility and discovery,
not model adherence or native enforcement of the generated tool instructions.

## Reproduce

Run these commands from this task directory:

```bash
bash snapshot/tools/test-install
PATH="/usr/bin:$PATH" bash snapshot/tools/test-install /bin/bash
python3 compare-converters.py
bash probe.sh
```

The second command checks macOS's Bash and Python when they are available.
The CLI probe needs `agy` and permission to open a localhost socket.
It uses a temporary home and removes it when it exits.

2026-11-27: [Claude prose permissions](../2026-11-27-claude-prose-permissions/PLAN.md)
changes Antigravity's instruction file from a shared link to composed
instructions with a Claude-only condition. Skill and subagent paths stay the same.
