# Provenance — Syncthing (`v2.1.7-CE-ubuntu24.04-r5`)

Every item below is copied from a record in this archive; the record is named in brackets.

## Source

- Upstream repository: https://github.com/syncthing/syncthing
- Revision built: `v2.1.7` (commit `d6d0181f7d466381c4b39ec8fd944c364f939b32`)
- Source tree: `29190459a024f777fe48e236b121a638068ac992896a82baae8543a2d669912d` over 945 files [`docs/provenance/SOURCE_TREE_HASH.json`]
- Community Edition only: enterprise code is removed or refused before the build (CE audit at acquire).

## Build

- Method: `source-rebuild-go`; base image `scratch + a chiselled Ubuntu 24.04 runtime (vendored/chisel/slices.txt, packages.tsv)`
- Compiled with `--network=none` from vendored source, dependencies and base images; BuildKit pinned to `moby/buildkit:v0.31.2` (shipped in `toolchain/`).
- SOURCE_DATE_EPOCH: `1795164602` [`SOURCE_DATE_EPOCH.txt`]
- Frozen inputs: [`docs/provenance/FREEZE_MANIFEST.json`], build recipe: [`docs/provenance/BUILD_RECIPE.json`].

## Output

- Published image: `readystack/syncthing:v2.1.7-CE-ubuntu24.04-r5` — index digest `sha256:1cf6e3d0a46209289f010946e65c419f56cc099cc6250f8ff29bcf4df20d9cff` [`docs/provenance/LOCKED_DIGEST.txt`]
- linux/amd64 image digest `sha256:7bb28e315ee824754fee7ce189d955fab65d4448bf29f8e9d64b89685b00525b` — reproduced from this archive before publishing [`docs/provenance/REPRO_VERIFICATION.json`].

## Attestations and signature

- SBOM + SLSA provenance attached to the image: attached: an SPDX SBOM and SLSA v1 provenance [`docs/provenance/SCOUT_VERDICT.json`]
- cosign signature by the ReadyStack release key: verified before publishing. Check it: `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/syncthing:v2.1.7-CE-ubuntu24.04-r5`

## Pinned inputs, and why

- 36 pinned inputs, each with where it came from, why this one, how it was checked and when it was decided: `docs/PINS.md` [`docs/provenance/PINS.json`] (upstream source 2, base and build images 3, image digests 2, dependency versions readystack sets 10, pins in the kit's dockerfiles 12, readystack's build engine 5, dependencies upstream chose 2).

## Build trail

- How this release passed through the ReadyStack harness, record by record (every chain, drive, stage, review round, defect and check, each naming the record it is copied from): `ReadyStack-syncthing-v2.1.7-CE-ubuntu24.04-r5.trail.json`, published beside this archive and signed with the release key (`ReadyStack-syncthing-v2.1.7-CE-ubuntu24.04-r5.trail.json.sigstore`), and readable at https://readystack.dev/products/syncthing/trail/v2.1.7-CE-ubuntu24.04-r5.

