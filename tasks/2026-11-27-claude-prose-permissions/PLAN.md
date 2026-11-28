# Claude's permission to write public prose

## Scope

Add a Claude-only permission rule for public prose. Preserve the user's
ongoing edits to `user/skills/public-writing/SKILL.md`. Do not read or edit
that file for this task. Do not commit, publish or install this change.

The rule applies to Claude models, including those reached through a
provider such as OpenRouter. It must be unconditional in Claude Code and
conditional in OpenCode, Pi and Antigravity. Codex must receive no such rule.

The user clarified that Claude may write a first draft when explicitly
requested. A general request to build or improve a presentation is not
permission to draft its speaker notes, narration or accompanying article.

## Read first and evidence

- [Harness configuration](../../docs/harnesses.md) describes the shared
  skill directory and the installer's ownership and source checks.
- [The earlier file-tree decision](../2026-10-24-per-harness-files/PLAN.md)
  uses individual links so that harnesses can keep their own files nearby.
- [Antigravity support](../2026-11-25-antigravity/PLAN.md) extends that
  layout to the fifth harness.
- `install` currently links one instruction source into every harness.
  Codex, OpenCode and Pi share one skill directory.
- `work1`, `main` and `origin/main` started at `f145fe4`. Git refused a
  redundant rebase because the user has unstaged edits. Those edits were
  neither stashed nor changed. The checkout already has the latest main.

New work here separates model permissions from the shared writing practices.
It does not change skill discovery or create copies of the skill bodies.

## Options and ranking

1. **Compose user-level instructions, keep skills shared. Chosen.** One
   policy source supplies three forms: unconditional, absent and conditional.
   The existing Bash installer can compose them without another runtime.
   A global rule also applies when no writing skill was loaded. Generated
   instructions require another install after their sources change.
2. **Compose separate skill versions.** Common bodies could remain sources,
   but each affected skill would need three generated forms. The shared
   discovery directory also needs a new arrangement to distinguish Codex
   from OpenCode and Pi. This is more machinery for the same permission.
3. **Put a conditional rule in the shared instructions.** This needs the
   least code, but also shows Claude's restriction to Codex. It does not meet
   the requested separation.

The ranking favours one policy source, unchanged skill discovery and the
existing installer checks. The policy is an instruction to a model, not a
filesystem permission or a guarantee of model compliance.

## Implementation and validation

- Keep the Codex instruction link. Compose the other instruction files from
  `user/AGENTS.md` and one Claude prose-policy source.
- Migrate only links that point to the shared instruction source. Rewrite
  only files that the installer generated from that source.
- Keep atomic writes, source checks, independent setup and silent repeat
  runs. Retain Bash 3.2 compatibility and the current Python requirements.
- Add a shared Slidev reminder to check model-specific prose permissions.
- Test all three policy forms, legacy-link migration, source updates,
  conflicts, unreadable sources and failed-write preservation.
- Run `tools/check`. Save the relevant tools and source inputs with this
  task, excluding the user's public-writing edits.
