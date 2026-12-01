# Where each harness reads its user-level configuration

**Covers:** each harness's configuration paths, the files for one harness, the
source, installed-checkout and generated-file checks in `install`, the composition
of model-specific prose permissions, its Claude Code plugin step, and the facts
behind these rules.
**Read before** you change `install`, `tools/convert-agent.py` or
`user/public-prose.md`, add a harness, move a link, add a subagent key, or add a
file to `user/<harness>/`.
**Tasks:** `tasks/2026-10-24-per-harness-files/` (the files for one harness);
`tasks/2026-11-25-antigravity/` (Antigravity CLI support);
`tasks/2026-11-27-claude-prose-permissions/` (model-specific prose permissions);
`tasks/2026-11-30-install-source-check/` (installed-checkout check).

The paths below are the defaults. Where an override is listed, `install`
honours it. The text says how each fact was found. Harnesses change their search
paths often, so check again before you rely on an old fact.

| Harness     | Directory (override)                     | Instructions | Skills              | Subagents                                          |
| ----------- | ---------------------------------------- | ------------ | ------------------- | -------------------------------------------------- |
| Claude Code | `~/.claude` (`CLAUDE_CONFIG_DIR`)        | `CLAUDE.md`  | `~/.claude/skills/` | `agents/<name>.md`, linked                         |
| Codex       | `~/.codex` (`CODEX_HOME`)                | `AGENTS.md`  | `~/.agents/skills/` | `agents/<name>.toml`, generated                    |
| OpenCode    | `~/.config/opencode` (`XDG_CONFIG_HOME`) | `AGENTS.md`  | `~/.agents/skills/` | `agents/<name>.md`, generated                      |
| Pi          | `~/.pi/agent` (`PI_CODING_AGENT_DIR`)    | `AGENTS.md`  | `~/.agents/skills/` | `agents/<name>.md`, linked (no built-in subagents) |
| Antigravity CLI | `~/.gemini/config` (no override used) | `AGENTS.md` | `~/.gemini/config/skills/` | `agents/<name>.md`, generated |

`install` links each skill and each subagent one by one. It does not link a
whole `skills/` or `agents/` directory. This is not an oversight: the harnesses
write their own files there (Codex `skills/.system/`, Claude Code
`skills/synced/`).

Each directory that `install` writes into must be a directory of its own.
Its parents can be links. Trailing slashes on a harness directory do not change
this check; `/` stays `/`.

## Installed source checkout

Before any writes or plugin commands, `install` checks the selected harnesses'
instruction files, skills, agents and destinations for files in `user/<harness>/`.
It also checks shared skills when a selected harness uses them.
Generated headers and symlink destinations identify installed source checkouts.
A symlink counts only if that checkout has `install` and `user/AGENTS.md`.
An ownership header still counts when its source checkout is gone.
Relative links are resolved from their destination directories. Existing checkout
directories are compared by physical path, so aliases identify the same source.

If any identified checkout differs from this installer, it lists the sources
and exits with status 1 before changing configuration or plugins.
For one existing source, it gives the command to run that source's installer.
For mixed sources or a missing installer, it asks the user to resolve the paths.
This does not require Git metadata or a directory named `main`.

The check reads known installation destinations. It does not search harness
sessions or follow skill-directory links. Unidentified conflicts and unreadable
headers remain subject to the ordinary checks below.

## Source validation

Before it installs configuration, `install` checks its sources once.
The `user/skills/` and `user/agents/` directories must allow reading and
searching. Empty directories are valid. The instruction file, each agent file,
and each skill's `SKILL.md` must resolve to readable regular files.
The prose-policy source is checked once. Every harness needs it, including
a Codex-only installation.
Source files can be links. If a source check fails, `install` reports it,
skips what depends on that source, and exits with status 1.
It continues with independent configuration and does not repair sources.

## User-level instructions

`user/AGENTS.md` holds the shared instructions. `user/public-prose.md` holds
Claude's and ChatGPT's permission rules for public prose. Keep that policy
in this one source, separate from shared writing practices.

- **Claude Code and Codex:** `install` composes the shared instructions and
  the policy into each instruction file. The policy applies without a model
  condition.
- **OpenCode, Pi and Antigravity:** `install` composes the same sources, with
  a condition that the policy applies only to Claude and OpenAI GPT models
  (ChatGPT or Codex). This includes access through a provider such as
  OpenRouter. OpenRouter is not an additional installer harness.

These are user instructions, not enforced tool permissions. The shared
Slidev skill reminds the model to apply its prose restrictions to speaker
notes, narration and accompanying articles. No skill variant is needed.

A generated instruction file starts with an ownership comment that names
the shared source. `install` updates it atomically and only when its content
changes. It also replaces an existing instruction link when that link points
to the same shared source. A failed write preserves the previous file or link.
Other files and links are reported and left unchanged.

Run `install` again after you change either source. Skills and harness files
still follow their source links. Generated instruction files and generated
subagents update only when the installer runs.

## Files for one harness

A file in `user/<harness>/` (`claude`, `codex`, `opencode`, `pi` or
`antigravity`) reaches that harness only. `install` links it to the same path
in the harness's directory. For example, `user/claude/statusline.py` becomes
`~/.claude/statusline.py`. A harness can have no such directory.

- **One file at a time.** `install` makes each subdirectory a directory of its
  own and links the files in it, as for skills: the harness can write its own
  files beside them.
- **What stays in the repo:** hidden files, backups (`*~`), tests (`test_*`)
  and `__pycache__`. Put a file's tests beside it, named `test_*`.
- **The same checks as the other sources.** Each directory must allow reading
  and searching. Each file must resolve to a readable regular file. A link
  whose source is gone is reported as dangling.
- **A skill for one harness** goes in `user/<harness>/skills/<name>/`, for
  example `user/claude/skills/statusline-legend/`. Its text says which
  harness it is for. OpenCode also reads `~/.claude/skills`, so it sees a skill
  for Claude Code too.
- **`install` writes no harness's settings file.** A harness writes its own
  settings file, so `install` does not own it. When a file needs a settings
  entry to work, its doc gives the entry, and you add it by hand (for example,
  [`statusline.md`](statusline.md)). The one exception is a harness's own
  command that changes its settings, as for the plugins below: then the
  harness writes the file.
- **A Claude Code plugin is not in `user/claude/`.** Claude Code loads a
  plugin only when it is installed, not from a file in `~/.claude/`, so a link
  does nothing for it. It goes in `plugins/`, and the repo is its plugin
  source. See [Claude Code plugins](#claude-code-plugins).

Use it only when the harnesses' interfaces differ too much for one shared file.
A status line is the first case: Claude Code runs a command, Pi a TypeScript
extension, and Codex only shows its own built-in items
(`tasks/2026-10-24-per-harness-files/`).

## Skills: one shared directory, and harness directories

Codex, OpenCode and Pi all read `~/.agents/skills`, the path of the Agent
Skills standard. Claude Code gets `~/.claude/skills`. Antigravity gets its
documented personal skills directory, listed below. This gives each harness
one copy of each skill:

- **Codex** reads `~/.agents/skills` and `~/.codex/skills`, and lists a skill
  that is in both twice (codex-cli 0.163.0, `codex debug prompt-input`,
  2026-10-21). Its docs name only `~/.agents/skills`.
- **OpenCode** reads `~/.agents/skills`, `~/.config/opencode/skills` and
  `~/.claude/skills`, and keeps one skill for each name: the `~/.agents` copy
  wins (OpenCode 1.19.3, `opencode debug skill`, 2026-10-21). It also loads the
  claude.ai skills in `~/.claude/skills/synced/`, which name tools that only
  Claude Code has. `OPENCODE_DISABLE_CLAUDE_CODE_SKILLS=1` turns off
  `~/.claude/skills` ([rules docs](https://opencode.ai/docs/rules/)).
- **Pi** reads `~/.agents/skills` and `~/.pi/agent/skills`, and keeps the first
  skill of each name, with a warning
  ([skills docs](https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/skills.md),
  2026-10-21; not tested, because Pi lists its skills only through a model).
- **Antigravity CLI** uses its own personal skills directory. See
  [Antigravity CLI](#antigravity-cli) for paths and formats.

So `install` reports a link to one of our skills in `~/.codex/skills`,
`~/.config/opencode/skills` or `~/.pi/agent/skills`: that is the old layout,
and Codex and Pi would see the skill twice.

Codex and OpenCode both load a skill with Claude Code's own keys
(`disable-model-invocation`, `paths`, `allowed-tools`, `model`,
`argument-hint`), with no warning (2026-10-21). This was a test of loading,
not of use with a model. If a harness ever rejects a skill key, give that skill
a generated variant, as for subagents.

## Subagents: Claude Code's format, converted

There is no shared format. The files in `user/agents/` are Claude Code
subagents. `install` links them for Claude Code and Pi, and
`tools/convert-agent.py` writes them for Codex, OpenCode and Antigravity.
A comment in the first two lines of a generated file names its source.
`install` reports a file with that name that it did not write, or whose source
is gone, and leaves it.
If it cannot read a generated-file comment, it reports the failed check,
leaves the file unchanged, checks the other entries, and exits with status 1.

Conversion reads only flat fields, each with a single-line string: plain,
single-quoted (two single quotes for one quote), or double-quoted without
escapes. Write a tool list as one string, with commas between the tools. The
converter refuses anything else, and names its line, before it writes output.
`parse_agent` and `scalar_text` in `tools/convert-agent.py` hold the exact
rules. If a plain value is refused, quote it.

Python 3.9 or later is needed only when a source subagent needs conversion
(`AGENTS.md` says why 3.9). Without source subagents, `install` still checks
for stale generated files and temporary files.

- **The limits** come from Claude Code's `tools` (an allowlist) and
  `disallowedTools`. `CAPABILITIES` in `tools/convert-agent.py` lists each
  thing that a subagent can be kept from doing, with its Claude Code tools and
  its OpenCode permission. A tool that the list does not know is an error: add
  it to the list.
- **Codex** reads TOML: `name`, `description`, `developer_instructions`. It has
  no per-agent permissions. A custom agent runs in the sandbox of the session
  that starts it, and its `sandbox_mode` does not override that
  ([subagents docs](https://learn.chatgpt.com/docs/agent-configuration/subagents),
  2026-10-21). So the limits become the last sentence of
  `developer_instructions`: "Use tools only to read files or …" for a `tools`
  allowlist, else "Do not edit or write files, …". Nothing enforces it.
- **OpenCode** gives `tools:` and `model:` other meanings: `tools` is a map of
  tool to `true` or `false` (and deprecated for `permission:`), and `model` is
  `provider/model-id`. It passes keys that it does not know to the model
  provider as options, and a strict provider can refuse them
  ([agents docs](https://opencode.ai/docs/agents/)). So the OpenCode copy has
  only `description`, `mode: subagent` and `permission:`. `model` is left out:
  then the subagent uses the model of the agent that calls it.
- **OpenCode's `permission:`** enforces the limits. This OpenCode calls its
  shell permission `bash`, and its `edit` covers editing and writing files.
  It allows each tool that no rule denies, MCP tools too, and the last
  matching rule wins. So a `tools` allowlist becomes `"*": deny`, then an
  `allow` for each capability in the list. This also turns off OpenCode's
  default `ask` before it reads a `.env` file. Without a `tools` list, each
  capability that `disallowedTools` names gets a `deny`. (Checked with
  `opencode debug agent`, which shows the rules and the tools that they turn
  on, 2026-10-21.)
- **Antigravity** gets tool limits as instructions, as Codex does. See
  [Antigravity CLI](#antigravity-cli) for its generated metadata and limits.
- **The limits block tools, not actions,** in every harness. A subagent that
  keeps its shell (a reviewer keeps it, to read and run checks) can still
  write files and use the network through it. So "do not write files" is an
  instruction there, not a guarantee. For a hard limit, use the sandbox of the
  session that starts the subagent.

## Antigravity CLI

`install --harness antigravity` writes into `~/.gemini/config`. A default
installation includes it too. No directory override is used: the current
documentation does not establish one for personal customizations.

- **Instructions:** `AGENTS.md`, plural, is plain Markdown without frontmatter.
  `install` generates it as described in [User-level instructions](#user-level-instructions).
  Antigravity also accepts global
  `GEMINI.md` files and instruction files directly in `~/.gemini`.
  It combines their contents, so do not add another copy of our instructions.
  See Google's [rules documentation](https://antigravity.google/docs/rules/).
- **Skills:** `skills/<name>/SKILL.md` uses YAML frontmatter and a Markdown
  body. `description` is required; `name` defaults to the folder name.
  Scripts and other resources can sit beside it. `install` links each shared
  skill directory here. It does not also create `~/.agents/skills` for an
  Antigravity-only installation. See Google's
  [skills documentation](https://antigravity.google/docs/skills/).
- **Project configuration:** use the project's `AGENTS.md` and
  `.agents/skills/<name>/SKILL.md`. Antigravity reads the working folder and
  its parents up to the repository root. It does not automatically load
  instruction files below that working folder. See Google's
  [discovery documentation](https://antigravity.google/docs/customization-discovery/).
- **Subagents:** `agents/<name>.md` has YAML frontmatter and a Markdown prompt.
  The converter emits Antigravity's name, description, inherited model,
  subagent flag, and default `sandbox` command policy. It disables selection
  as a main agent. Claude model names and tool keys are not copied.
  Tool restrictions become explicit instructions in the prompt. They are
  not native tool permissions. See Google's
  [subagent documentation](https://antigravity.google/docs/subagents/).
- **Files for this harness:** `user/antigravity/<path>` links to
  `~/.gemini/config/<path>`, under the same ownership rules as other harnesses.
  CLI settings live separately in `~/.gemini/antigravity-cli/settings.json`.
  The installer does not change that file.
- **Status line and plugins:** these need separate implementations. The
  Claude Code status line and status-band plugin are specific to Claude Code.
  Antigravity supports a command status line with its own session JSON; see
  Google's [status line documentation](https://antigravity.google/docs/cli/statusline/).

Checked against Google's documentation and `agy 1.5.17` on 2026-11-25.
The task holds isolated discovery probes and validation evidence.
`agy agent` lists selectable main agents; it does not list files whose
`mainAgent` field is false. No model-execution test is implied by discovery
or by plugin validation. In the CLI, use `/skills`, `/agents`, and `/context`
to inspect the loaded configuration.

## Claude Code

- **The instructions are `CLAUDE.md`, not `AGENTS.md`.** Claude Code reads
  `~/.claude/CLAUDE.md` as user instructions in every session, also in the cloud.
  It reads an `AGENTS.md` only in the working directory and the directories
  above it, and only when no `CLAUDE.md` is there. A `~/.claude/AGENTS.md` loads
  only because `$HOME` is above most working directories. Then it is a project
  file, and a repo with a `CLAUDE.md` turns it off. So `install` reports a
  `~/.claude/AGENTS.md` as a problem. Checked in the
  [memory docs](https://code.claude.com/docs/en/memory#agents-md), 2026-10-21.
- **Cloud sessions** get nothing from your laptop's `~/.claude`. The cloud
  environment's setup script runs `install --harness claude --no-plugins`
  before Claude Code starts ([README](../README.md#claude-code-cloud-sessions)).
  Checked in the
  [cloud environment docs](https://code.claude.com/docs/en/cloud-environments#what-carries-over-from-your-setup),
  2026-10-21. A cloud session has no VS Code panel for the status band, so it
  needs no plugins.
- **`skills/synced/`** holds the skills of your claude.ai account. Claude Code
  writes it. Do not name a skill `synced`.

## Claude Code plugins

For the `claude` harness, `install` runs `tools/install-plugins.py`, which
uses Claude Code's own commands. `--no-plugins` skips it.

- **The marketplace.** If Claude Code has no marketplace with the name in
  `.claude-plugin/marketplace.json`, it runs
  `claude plugin marketplace add <this checkout>`. If one with that name is
  there from another source or path, it reports it, changes nothing, and does
  not check the plugins. This check also detects another checkout's marketplace
  when the configuration files do not identify a source checkout.
- **The plugins.** It runs `claude plugin install <plugin>@<marketplace>` for
  each plugin in the marketplace that is not installed. It leaves an
  installed plugin as it is, also a disabled one: to disable a plugin is the
  user's choice.
- **What it needs.** The `claude` command and `python3`. If either is
  missing, `install` reports it and goes on with the rest.
- **What it reads.** The output of `claude plugin marketplace list --json` and
  `claude plugin list --json`, not their text for people. The helper prints
  one line for each thing, `done ...` or `problem ...`, and `install` prints
  or reports it.
- **The tests** use a fake `claude` command, first on `PATH`, so that they
  never run the real one (`tools/test-install`).
