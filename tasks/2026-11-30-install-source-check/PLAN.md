# Detect a different installation source

The installer reports each ownership mismatch separately. Running a worktree's
installer against configuration from another checkout can therefore produce
dozens of errors. Independent setup can also write files before it fails.

Read [harnesses.md](../../docs/harnesses.md) for the existing ownership rules.
This task adds a check before writes; it does not transfer ownership.

## Options, in rank order

1. Inspect generated headers and symlink destinations before writes. Report
   every detected checkout and stop if any differs from this installer.
   This works without Git and prevents partial installation. It adds a
   read-only pass over the selected installation destinations.
2. Add a source-directory hint after the existing errors. This requires less
   code, but retains repeated errors and permits partial installation.
3. Require a directory or branch named `main`. This is simple, but rejects
   supported cloud installations and copies without Git metadata.

Choose option 1. Inspect only the selected harnesses and their shared skills.
Use known source layouts; do not treat an arbitrary user symlink as evidence.
Generated headers identify a source even when that checkout has been removed.
For symlinks, require the candidate checkout's installer and shared instructions
to exist. Leave unidentified conflicts to the existing checks.

## Validation

Use temporary homes and the existing fake Claude command. Cover headers,
symlinks, relative links, mixed sources, removed sources, harness selection,
directory overrides, no writes, and no plugin calls on failure. Keep the
existing fresh-install, ownership and idempotence checks.

Run `tools/check`, compare its duration with the unchanged checkout, and save
the results and a runnable snapshot here. Do not install into the real home.
