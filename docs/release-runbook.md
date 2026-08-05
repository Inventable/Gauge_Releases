# Beta release runbook

The source of every release is one clean commit in
`Inventable/Gauge_Product_Family`. Run from that checkout:

```powershell
.\eng\gauge.ps1 package -Version 2026.8.6-beta
```

The command runs the pinned doctor and test gates, compiles the PIC Offset
image, creates and semantically verifies Combined, publishes the Windows app,
builds the installer, and stages assets/catalog/checksums beneath `out/release`.

Release and application versions contain exactly three numeric fields followed
by `-beta`; numeric suffixes after `beta` are not permitted. Corrections advance
the patch field by default. Minor and major fields change only on explicit owner
instruction.

Publication order is fixed:

1. Create a GitHub prerelease named for the exact `v<version>` tag.
2. Upload staged assets once; never replace them.
3. Download every asset and verify it against staged `SHA256SUMS.txt`.
4. Validate `current.json`, then commit it as `channels/beta/current.json`.
5. Verify the raw catalog URL and application download path from a clean
   machine.

Promotion to stable is deliberately absent. Partner approval will authorize a
separate promotion design; it must reuse exact candidate bytes and evidence.
