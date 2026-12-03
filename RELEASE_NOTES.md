# Syncthing v2.1.7 — ReadyStack release `v2.1.7-CE-ubuntu24.04-r6`

Generated 2026-12-03 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/syncthing:v2.1.7-CE-ubuntu24.04-r6` (linux/amd64). Index digest `sha256:90828dd81d3314f99749e258c5a4c2fb020125d414a39fb954518fd1f2ee45fb` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:26cb79729dfc8256399a55d8795b0b68bbcf084e3f675f5bc38d5c1c68d05849` [`TARGET_DIGEST.txt`].
- **Upstream:** Syncthing v2.1.7 built from source at `v2.1.7` of https://github.com/syncthing/syncthing — upstream notes: https://github.com/syncthing/syncthing/releases/tag/v2.1.7 [`docs/provenance/BUILD_RECIPE.json`].
- **Base image:** none (`FROM scratch`): a chiselled Ubuntu 24.04 runtime, the files Canonical's chisel cut from Ubuntu's own packages (`vendored/chisel/slices.txt`, `vendored/chisel/packages.tsv`); runtime user `syncthing`.
- **Build:** `source-rebuild-go`, compiled offline with `--network=none`.
- **Supersedes:** ReadyStack release `v2.1.7-CE-ubuntu24.04-r5`.

## What changed in this release

- Upstream version unchanged (v2.1.7); ReadyStack rebuild.
- Minimum dependency versions ReadyStack enforces on top of upstream (raised only where upstream's own version was lower); shipped versions from the SBOM [`docs/sbom/SBOM.json`]:
  - `golang.org/x/crypto` at least `v0.56.0`: not raised, upstream already pins `v0.57.0` (shipped: `v0.58.0`)
  - `golang.org/x/net` raised from upstream's `v0.60.0` to at least `v0.62.0` (shipped: `v0.62.0`)
  - `github.com/quic-go/quic-go` at least `v0.60.0`: not raised, upstream already pins `v0.63.0` (shipped: `v0.63.0`)
  - `golang.org/x/sys` at least `v0.46.0`: not raised, upstream already pins `v0.48.0` (shipped: `v0.49.0`)
  - `golang.org/x/text` at least `v0.38.0`: not raised, upstream already pins `v0.42.0` (shipped: `v0.43.0`)
- Syncthing v2.1.7 is unchanged from the release this supersedes (v2.1.7-CE-ubuntu24.04-r5); this release rebuilds it. Changes: the image is rebuilt on the current ubuntu:24.04 image (sha256:261d8cb462e9…), which its maintainers updated after v2.1.7-CE-ubuntu24.04-r5 was built on sha256:9c7f200c07e3…. Settings, ports and data volumes are those of v2.1.7-CE-ubuntu24.04-r5: replace the container with this image on the same volumes.

## Security status at release (measured 2026-12-03)

- **Docker Scout:** 0 fixable critical/high vulnerabilities; runs as `syncthing` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/syncthing:v2.1.7-CE-ubuntu24.04-r6` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.
- **Before exposing this service:** The GUI password is set on first start (SYNCTHING_GUI_PASSWORD, or generated into /var/syncthing/config/initial_gui_password). A config volume from an earlier release keeps the GUI authentication it had: if it has none, set a GUI user and password (Actions > Settings > GUI) before exposing port 8384.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:26cb79729dfc8256399a55d8795b0b68bbcf084e3f675f5bc38d5c1c68d05849`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 13 of 13 use cases passed (13 authored) against the running image [`docs/validation/test-results.json`].

## Known issues

- Open review finding about the release notes of `v2.1.6-CE-ubuntu24.04-r1`, carried to this release because nothing shows it no longer applies: The image's EXPOSE metadata lists 21027/tcp and no UDP port, so `docker run -P` publishes neither 22000/udp (QUIC) nor 21027/udp (local discovery). [`RSD-syncthing-7ac26c29d1`]

## Defects fixed

- 8 problems found before release and fixed before it shipped (8 by review); each is listed in `docs/defects/defects.json`.

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/syncthing:v2.1.7-CE-ubuntu24.04-r6
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

