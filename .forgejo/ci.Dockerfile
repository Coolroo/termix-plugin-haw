# The plugin's CI image (home-server board T-363): Node 24 (.nvmrc), the registry's pinned
# image, with python3, make and g++. npm ci runs better-sqlite3's default `node-gyp rebuild`
# (the lockfile says hasInstallScript), and node-gyp needs them; the slim image has none.
# .forgejo/bin/ci-build --file reads it: every FROM pinned by tag and digest, a stage `ci`.
FROM registry:5443/docker.io/library/node:24.22.3-bookworm-slim@sha256:dc26ae92c9fb15cf6b1d63e20f0944b2efe0f115b20e00be48fb23fceb061c54 AS ci
RUN apt-get update \
 && apt-get install -y --no-install-recommends python3 make g++ \
 && rm -rf /var/lib/apt/lists/*
