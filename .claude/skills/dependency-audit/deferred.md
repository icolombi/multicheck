# Deferred upgrades

Work the dependency-audit skill found but did not apply. The skill reads this
file in Phase 0, **re-verifies every item against current data** (versions,
EOL dates and peer ranges below are a snapshot), and deletes an entry once it
has been applied or is no longer relevant.

Snapshot date: 2026-12-22 (project at v1.6.21). All npm trials were run in
throwaway copies of `frontend/`: `npm run check`, `lint` and `build` only. Dev
server and runtime behaviour were not exercised.

## Major upgrades (frontend)

None pending. The SvelteKit 3 family (kit 3.0.0, adapter-static 4.0.0,
adapter-auto 8.0.0) was applied on 2026-10-01 on branch `chore/sveltekit-3`:
config moved into `vite.config.ts`, `$lib` -> `#lib` via a `package.json`
`imports` map, `tsconfig.json` extends `$app/tsconfig` and needs its own
`include`/`exclude` (the base no longer has them, so `svelte-check` otherwise
scans `build/`), and the `cookie` override was removed. Verified with `check`,
`lint`, `build`, `vite dev` smoke test and `docker build`.

Still open from earlier rounds:

- **TypeScript is held at `~6.0.3` on purpose**: `typescript-eslint` (8.77.0 on
  2026-12-22) still requires `<6.1.0`, so installing TypeScript 7.1.2 fails with
  ERESOLVE. It is the only blocker left: `@sveltejs/kit` 3.6.0 and `svelte-check`
  4.8.2 accept `^7.1.0`. Re-check that peer range before moving.

Node moved from 24 to 26 (Active LTS since 2026-10-28) on 2026-10-29 on branch
`chore/deps-2026-10-29`, in `frontend/Dockerfile`, `docker-compose.yml`, the CI
`node-version` and the docs. Verified under `node:26-alpine` with `npm ci`
(lockfile unchanged), `check`, `lint`, `build`, `vite dev` smoke test and an
image build.

## Optional, postponed (last re-checked 2026-12-22)

- **Valkey**: moved from 9.1.5 to `9.2.2-alpine` on 2026-12-22. Keep dev
  (`docker-compose.yml`) and production (`deploy/azure/variables.tf`) pinned to
  the same tag.
- **`.nvmrc`** pinning the CI Node line for local work was declined.
- **`node:26-alpine`** is a bare-major tag (`frontend/Dockerfile`,
  `docker-compose.yml`); pinning to `node:26.13-alpine` was declined (again on 2026-11-04).
- **Dependabot `docker-compose` ecosystem** (the `docker` ecosystem does not read
  `docker-compose.yml`, so its Valkey and Node tags are never bumped) was declined.

## Not done in the last run

- **nginx runtime CVEs**: `RUN apk upgrade --no-cache` in the nginx stage of
  `frontend/Dockerfile` covers them, but on 2026-11-06 v1.6.13 shipped the
  `libexpat` of v1.6.12 (4 HIGH) because the step was served from the CI layer
  cache while a local build scanned clean. Fixed in v1.6.14 by the `APK_REFRESH`
  build arg; `ghcr.io/icolombi/multicheck-frontend:1.6.14` on 2026-11-06: 0
  HIGH/CRITICAL (upstream `nginx-unprivileged:1.30-alpine`, Alpine 3.24.2, showed
  1 CRITICAL and 7 HIGH, all fixable). **Scan the image published on GHCR, not a
  local build**, and drop the `apk upgrade` only if it ever breaks a build.
- **No image scan in CI**: nothing scans an image before it is published, which is
  how v1.6.13 went out. Adding trivy to the `build` job was proposed on 2026-11-06,
  not done yet.
- **`govulncheck`** is at `/usr/bin/govulncheck` (on `PATH`). Run it as
  `GOTOOLCHAIN=go<version in go.mod> govulncheck ./...`: the Manjaro toolchain
  hides stdlib vulnerabilities. Go 1.27.5 on 2026-12-22: `No vulnerabilities found.`
- **Local Node** is 26.10.0 on 2026-11-04, the same line as CI, so lockfile
  changes can run on the host. Behind the corporate TLS proxy, containers
  running npm need
  `-e NODE_EXTRA_CA_CERTS=/ca.pem -v /etc/ssl/certs/netskope.pem:/ca.pem:ro`.
- Indirect Go modules with newer versions (`testify`, `go-cmp`, `go-internal`,
  `golang.org/x/tools`, `x/mod`, `x/sync`; re-checked 2026-12-22) were left alone:
  they are not in the compiled binary. The linked ones (list them with
  `go list -deps -f '{{with .Module}}{{.Path}} {{.Version}}{{end}}' . | sort -u`)
  do get updated: `mapstructure`, `afero`, `cast`, `x/sys` and `x/text` were on
  2026-12-22.
- `github.com/gorilla/mux` (last release v1.8.1, 2023-10) and
  `github.com/dchest/validator` (single maintainer) are maintenance-risk
  notes, not findings; no replacement was proposed.
- `node:26-alpine` (builder only; scanned 2026-11-06, image built 2026-11-05)
  has no HIGH/CRITICAL in its Alpine packages. Six HIGH CVEs sit in npm's own
  bundled packages (`undici` 6.28.0, `brace-expansion` 5.0.9) under
  `/usr/local/lib/node_modules/npm`; nothing from that stage ships, so not
  actionable (same picture as `node:24-alpine` before it).
