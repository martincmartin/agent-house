# Antigravity CLI support

## Scope and new evidence

Read [the harness rules](../../docs/harnesses.md) before this analysis.
They define individual links, source checks, generated-file ownership, and
the limits of subagent permissions. Antigravity is the new subject here.

Add Antigravity CLI (`agy`) to the installer. Keep its configuration separate
from the live installation until the branch reaches `main`.

Google's documentation, checked on 2026-11-25, gives these paths:

- [Skills](https://antigravity.google/docs/skills/):
  `~/.gemini/config/skills/<name>/SKILL.md`, with YAML metadata and Markdown.
  Project skills use `.agents/skills/<name>/SKILL.md`.
- [Rules](https://antigravity.google/docs/rules/):
  `~/.gemini/config/AGENTS.md` is an always-active Markdown instruction file.
  Other accepted global files include `~/.gemini/AGENTS.md` and `GEMINI.md`.
  Rules accumulate, so install only one copy of our instruction file.
- [Subagents](https://antigravity.google/docs/subagents/):
  `~/.gemini/config/agents/<name>.md`, with YAML metadata and a Markdown body.
  Tool names differ from Claude Code. Models use Antigravity's own tiers.
- [Discovery](https://antigravity.google/docs/customization-discovery/):
  personal customizations use `~/.gemini/config/`. The documented paths do
  not establish global discovery from `~/.agents/skills`.
- [Status line](https://antigravity.google/docs/cli/statusline/):
  the CLI can run a command, but its session JSON needs a separate adapter.

The installed CLI reports version `1.5.17`. Our shared instructions and all
six current skills are below Google's documented 24,000-byte rule limit.
Skill metadata uses the standard `name` and `description` fields.

## Ranked installation options

1. **Individual links in the documented directory; generated subagents.**
   Reuse the installer checks. Add no manifest, dependency, or settings edit.
   Add one skill destination beside the two existing destinations.
   This follows the existing design and is the chosen option.
2. **A discovery manifest that points at the shared skill directory.**
   One manifest can expose all skills. However, it adds another generated
   format and must coexist with a manifest that the user can already own.
3. **An Antigravity plugin.**
   Plugins can bundle rules, skills, and agents. They also add a manifest,
   installation state, and plugin command handling. These add no necessary
   capability for the current shared files.

Do not link an entire configuration or skills directory. The harness needs
to keep its own files beside ours.

## Ranked subagent options

1. **Convert metadata and express tool limits as instructions.**
   Reuse the same capability descriptions as Codex. This supports all ten
   existing capability groups without guessing Antigravity tool names.
   Restrictions are instructions, not enforced permissions. Document this.
2. **Translate native tool allowlists.**
   This can enforce some limits. It needs a verified mapping for all ten
   groups and a rule for `disallowedTools`, which is not an allowlist.
   Google's tool schemas and defaults differ between its SDK and CLI docs.
   Do not claim this enforcement before a separate execution test.
3. **Link Claude Code agent files unchanged.**
   Reject this option. Claude tool names and model names have other meanings.

Use Antigravity's inherited model. Check agent discovery before choosing the
command execution policy. Never use `eager` to make a probe pass.

## Implementation and checks

- Add `--harness antigravity` and include it in the default installation.
- Link instructions, skills, and files from `user/antigravity/` individually.
- Generate Antigravity agents through the existing atomic-write mechanism.
- Cover fresh installation, selection, conflicts, idempotence, and conversion.
- Update current docs and instructions; preserve historical task evidence.
- Run `tools/check`, including Bash 3.2 and Python 3.9 installer checks.
- Use CLI discovery and plugin validation where possible. These checks do
  not prove that a model follows instructions or obeys a tool restriction.
- Do not install this worktree into the user's real harness directories.
- Do not commit until the user approves the commit.
