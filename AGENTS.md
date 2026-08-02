# Gauge Releases agent guidance

This repository is a public catalog, policy and verification surface. Do not
commit installers, archives or firmware images; those are immutable GitHub
Release assets.

- `channels/beta/current.json` may move only after its referenced assets have
  been uploaded and their downloaded SHA-256 values verified.
- Never replace an asset on an existing release. Publish a corrective beta.
- Do not create a stable catalog, stable tag or non-prerelease GitHub Release
  without explicit owner authorization.
- Run `eng/Test-ReleaseRepository.ps1` before committing channel changes.
