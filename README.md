# Syncthing: ReadyStack build kit

The offline build kit for the Docker image `readystack/syncthing:v2.1.7-CE-ubuntu24.04-r5`. It holds what the image is built from (upstream source, base images, toolchain, pinned dependencies) and the documents, so the image can be rebuilt with no network access (`docker build --network=none`).

- Release: [v2.1.7-CE-ubuntu24.04-r5](https://github.com/readystack-dev/syncthing/releases/tag/v2.1.7-CE-ubuntu24.04-r5)
- Image: [`docker.io/readystack/syncthing:v2.1.7-CE-ubuntu24.04-r5`](https://hub.docker.com/r/readystack/syncthing/tags), manifest digest `sha256:7bb28e315ee824754fee7ce189d955fab65d4448bf29f8e9d64b89685b00525b`
- Product page: https://readystack.dev/products/syncthing
- Source and build recipe: https://readystack.dev/products/syncthing/recipe
- Build trail: https://readystack.dev/products/syncthing/trail/v2.1.7-CE-ubuntu24.04-r5
- Defects: this repository's Issues (defects recorded from 25 November 2026 on) and https://readystack.dev/defects.html?product=syncthing

## The image

Single container running syncthing (pure-Go, CGO-free) as the non-root syncthing user (uid 999); syncthing's own monitor process is PID 1 and runs the syncthing worker. Continuous peer-to-peer file synchronization. State lives under STHOMEDIR (/var/syncthing/config): config.xml, the device identity (cert.pem/key.pem), the GUI HTTPS certificate, and the folder indexes in an embedded pure-Go SQLite database under index-v2/ (main.db plus one folder.*.db per folder). No external database server, no docker-compose, no Kubernetes. The image is the complete running instance.

## Who uses Syncthing and why

Individuals and small teams who want files synced between their own computers without a cloud service in between.

Syncthing continuously synchronises files between two or more computers in real time over encrypted, authenticated connections, with no central server that stores the data.

A typical use: A photographer edits on a desktop at home and travels with a laptop. Syncthing keeps the project folders on both in sync whenever the two can reach each other, so the latest edits are on whichever machine is at hand, and the files are never stored on anyone else's server.

From the upstream project's own description: https://github.com/syncthing/syncthing, https://syncthing.net/.

## This release

- Docker Scout policy grade at release: **A** (94%), graded 2026-11-20 with `docker scout policy` (CLI 1.26.0, docker-default configuration).
  - Docker Scout counts 15 packages with copyleft licences (GPL, LGPL, MPL), all of them operating-system packages (it counts only packages whose licence it can read; the SBOM lists every component).
- Signed with ReadyStack's release key (fingerprint `04daa92344a52dbc`): https://readystack.dev/keys/cosign.pub.
- Runs as a non-root user (`syncthing`).
- Attestations on the image: an SPDX SBOM and SLSA provenance v1.
- Rebuilt from this kit with network egress blocked on 2026-11-20; the rebuilt image digest is the published one.
- Base: Ubuntu 24.04.

The current grade, measured again every day, is on https://readystack.dev/products/syncthing.

Syncthing is distributed under its upstream licence (MPL-2.0); the kit contains upstream's source under that licence, and each vendored component under its own.

## Download

From the [v2.1.7-CE-ubuntu24.04-r5 release](https://github.com/readystack-dev/syncthing/releases/tag/v2.1.7-CE-ubuntu24.04-r5): `ReadyStack-syncthing-v2.1.7-CE-ubuntu24.04-r5.tar.gz` (477.7 MB), SHA-256 `c6059ce2922214490f4a93ed42ab2b7c1df12addd44d68c824cdbba8f1a2e979`.

```sh
sha256sum --check --ignore-missing SHA256SUMS
```

## Verify and rebuild

The rebuild statement is signed with the ReadyStack release key. Check the signature before you rely on it:

```sh
cosign verify-blob --key https://readystack.dev/keys/cosign.pub \
  --bundle ReadyStack-syncthing-v2.1.7-CE-ubuntu24.04-r5.rebuild.json.sigstore ReadyStack-syncthing-v2.1.7-CE-ubuntu24.04-r5.rebuild.json
```

Unpack with `-p` so file modes are kept, then follow the kit's own README.md and docs/REBUILD.md:

```sh
tar -xpzf ReadyStack-syncthing-v2.1.7-CE-ubuntu24.04-r5.tar.gz
cd v2.1.7-CE-ubuntu24.04-r5
less README.md docs/REBUILD.md
```

The build trail (`ReadyStack-syncthing-v2.1.7-CE-ubuntu24.04-r5.trail.json`, signed the same way, and its Markdown copy) records how this release was built and checked.

## This repository

`recipe/` holds the kit's recipe files (Dockerfiles, build scripts, pins) as published at https://readystack.dev/products/syncthing/recipe. The complete kit is the release download. Each release is a tag here.

— ReadyStack · https://readystack.dev
