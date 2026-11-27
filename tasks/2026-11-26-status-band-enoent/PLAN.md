# Missing transcript in the status band

The current read and refresh rules are in
[status-band.md](../../docs/status-band.md). This task adds evidence about
refreshes before the first message.

## Evidence

- The user reported `HooksError` with `ENOENT` after updating prices.
- The VS Code log on 2026-11-26 shows repeated `fs.stat` failures for new
  sessions whose transcript files do not exist.
- The price update adds two models. The price reader accepts the file.
- The 31 existing plugin tests pass. None starts a session without a
  transcript.
- A new test starts the real refresh hook with an absent transcript. Before
  the fix, it reports `HooksError` from `fs.stat`.

## Options, in rank order

1. Check whether the transcript exists before reading it. Keep its state
   until the next refresh. This adds one existence check per transcript and
   keeps the gauges and price check current. Other read failures remain
   visible. Chosen: it treats an expected lifecycle state explicitly.
2. Catch all transcript errors. This also keeps the gauges current, but it
   hides permission failures and other read problems. Rejected.
3. Delay the first refresh. This adds a wait, but no fixed delay guarantees
   that a transcript exists. Rejected.

## Validation

The regression test starts without a transcript, then makes it appear on
the next timer tick. It checks the gauges, error state and response cost.
It also checks that a later read failure remains visible.
Run the repository's canonical command, `tools/check`.
