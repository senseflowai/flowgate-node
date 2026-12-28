#!/usr/bin/env bash
# Package the release binaries on a Linux host with Podman. No emulation required.
set -euo pipefail
cd "$(dirname "$0")"
version=${1:-0.2.0}
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
mkdir -p dist
for arch in amd64 arm64; do
    binary="bin/flowgate-node-$arch"
    [[ -x "$binary" ]]
    tag="ghcr.io/senseflowai/flowgate-node:$version-$arch"
    podman build --format docker --platform "linux/$arch" --build-arg "TARGETARCH=$arch" \
        --label "org.opencontainers.image.version=$version" -t "$tag" .
    podman save --format docker-archive "$tag" | gzip -n > "dist/flowgate-node-$arch.tar.gz"
done
cd dist
sha256sum flowgate-node-{amd64,arm64}.tar.gz > SHA256SUMS
