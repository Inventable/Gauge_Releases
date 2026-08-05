# Publication policy

1. Build a release candidate once from a clean, pinned source commit.
2. Verify required tests and evidence against exact artifact hashes.
3. Upload immutable assets and download them again to verify SHA-256.
4. Commit the beta catalog only after uploaded assets verify.
5. Promotion never rebuilds or substitutes an artifact.
6. `stable` is disabled until explicitly authorized by the repository owner.
7. Correcting a beta creates a new prerelease version; published assets are not
   replaced.
8. Beta versions use exactly `major.minor.patch-beta`. Corrections advance the
   patch field by default; minor and major changes require explicit owner
   instruction. Numeric suffixes after `beta` are prohibited.
