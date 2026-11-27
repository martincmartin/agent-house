# Status-band ENOENT fix

[PLAN.md](PLAN.md) records the evidence, options and validation. The fix
checks whether a transcript exists before reading it. A missing file keeps
its current state until the next refresh.

The cause was an assumption that every session already has a transcript.
The existing tests covered transcript contents and rendering, but not the
first refresh. A regression test now covers that lifecycle.

The `snapshot/` folder preserves the plugin files and API declarations.
From that folder, run:

```bash
claude plugin test plugins/status-band
```

The test uses synthetic data and needs no session logs.

Validation on 2026-11-26: all 32 plugin tests passed. `tools/check` passed,
including TypeScript, Python and both installer test runs. The snapshot
matches the tested plugin files byte for byte.
