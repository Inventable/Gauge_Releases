# Gauge Releases

Public distribution catalog for Inventable Gauge products.

Git contains small schemas, channel pointers, public verification material and
policy. Installers and firmware images are immutable GitHub Release assets and
are never committed to this repository.

## Channels

- `beta`: public development-partner releases, visible only when the Gauge
  Application is explicitly enrolled in Engineering beta.
- `stable`: customer releases. Stable publication is currently disabled and
  requires an explicit owner decision after partner evaluation.

Fresh installations of a `major.minor.patch-beta` Gauge Application enroll in
the beta channel. Existing installations are not silently changed.

Validate the repository with `eng/Test-ReleaseRepository.ps1`. The complete
procedure is in `docs/release-runbook.md`.

## Artifact identities

- `_O.hex`: PIC application Offset image for field update.
- `_C.hex`: PIC bootloader plus application Combined image for internal
  bring-up/manufacturing use. It is not listed to ordinary beta clients.

Filenames are labels only. Catalog manifests carry authoritative image type,
processor, address range, compatibility and SHA-256 fields.
