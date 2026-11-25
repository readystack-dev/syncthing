# Syncthing: ReadyStack build kit

The offline build kit for the Docker image `readystack/syncthing:v2.1.7-CE-ubuntu24.04-r5`. It holds what the image is built from (upstream source, base images, toolchain, pinned dependencies) and the documents, so the image can be rebuilt with no network access (`docker build --network=none`).

- Release: [v2.1.7-CE-ubuntu24.04-r5](https://github.com/readystack-dev/syncthing/releases/tag/v2.1.7-CE-ubuntu24.04-r5)
- Image: [`docker.io/readystack/syncthing:v2.1.7-CE-ubuntu24.04-r5`](https://hub.docker.com/r/readystack/syncthing/tags), manifest digest `sha256:7bb28e315ee824754fee7ce189d955fab65d4448bf29f8e9d64b89685b00525b`
- Product page: https://readystack.dev/products/syncthing
- Defects: this repository's Issues (defects recorded from 25 November 2026 on) and https://readystack.dev/defects.html?product=syncthing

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
