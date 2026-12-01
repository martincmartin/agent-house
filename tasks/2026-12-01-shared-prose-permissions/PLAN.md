# Shared permission rules for public prose

The user requests the same public-prose permissions for every model and
harness. Preserve the existing permission text and remove model conditions.

Read [harnesses.md](../../docs/harnesses.md#user-level-instructions) and
[the earlier task](../2026-11-27-claude-prose-permissions/PLAN.md) first.
The earlier task separated the policy because its scope depended on the model.
This change removes that distinction.

## Options, ranked

1. Move the policy into `user/AGENTS.md`. Chosen: one instruction source
   reaches all five harnesses. Remove the separate source and composition
   logic. Keep generated-file ownership, atomic writes and link migration.
2. Keep two sources and remove only the model conditions. This meets the
   permission requirement but retains a separate source and validation path
   without a difference in scope.
3. Restore instruction symlinks. This also removes composition, but needs
   another migration for existing generated files. It adds unrelated work.

## Validation

- Check each harness's full generated instructions against the shared source.
- Check migration from the previous composed files, source updates,
  idempotence, conflicts, source failures and failed writes.
- Run `tools/check`, including Bash 3.2 and Python 3.9 installer checks.
- Save the installer inputs and validation evidence in this task.

This task changes `work1` only. Installer tests use temporary homes.
