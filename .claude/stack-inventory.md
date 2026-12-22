# Stack inventory

<!-- Maintained by the stack-audit skill. Safe to edit by hand: keep the headings and the table columns. -->

- Last full audit: 2026-11-06
- Last audit: 2026-12-22 (incremental, after release 1.6.21; Dependabot PR #10 merged, no open PRs; lifecycle data, registries, `GOTOOLCHAIN=go1.27.5 govulncheck`, `npm audit` and image scans refreshed. Applied: npm patches/minors, linked indirect Go modules, Valkey 9.2.2, gitleaks pre-commit hook. Release 1.6.21 rebuilt the images to pick up the `busybox` fixes for CVE-2026-124747 and CVE-2026-38754; deployed 2026-12-22, revision `--0000014`). Scan base images with `trivy image --image-src remote`: a stale local copy of the tag is otherwise scanned instead.
- Commit audited: `28cf020`

## Components

| Component | Category | In use | Declared in | Latest | Recommended | EOL | Status | Source | Checked |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Go | runtime | 1.27.5 | `go.mod:3`, `Dockerfile:1` (`golang:1.27`), CI via `go-version-file` | 1.27.5 | 1.27.5 (no LTS, newest stable) | none announced | OK (`GOTOOLCHAIN=go1.27.5 govulncheck` clean; the local Manjaro toolchain hides stdlib vulns, so always set `GOTOOLCHAIN`) | endoflife.date, go.dev release history, vuln.go.dev, govulncheck | 2026-12-22 |
| Node.js (`node:26-alpine`) | runtime / builder image | 26 (tag resolves to 26.15.1, image built 2026-12-17) | `frontend/Dockerfile:1`, `docker-compose.yml:40`, `.github/workflows/docker-publish.yml:63` | 26.15.1 (2026-12-17) | 26 (LTS) | eoas 2027-10-27, EOL 2029-04-30 | VULN (trivy 2026-12-22: 26 HIGH, 23 in `tar` and `promzard` bundled with npm, 3 in `busybox`; builder stage and dev compose service only, nothing ships) | endoflife.date, nodejs.org dist index, Docker Hub, trivy | 2026-12-22 |
| `golang:1.27` (Debian 13.8) | builder image | 1.27 | `Dockerfile:1` | 1.27.5 (image built 2026-12-19) | 1.27 | Debian 13: 2030-06-30 | VULN (trivy 2026-12-22: 151 HIGH/CRITICAL matches, none with a Debian fix; builder stage only, nothing ships) | endoflife.date, Docker Hub, trivy | 2026-12-22 |
| Alpine (backend runtime) | base image | 3.25 (Dependabot PR #3, shipped in 1.6.19) | `Dockerfile:23` | 3.25.1 (2026-12-15) | 3.25 | 2028-11-01 | OK (the bare tag carries 1 HIGH in `busybox`, CVE-2026-124747, fixed by the build's `apk upgrade`) | endoflife.date, Docker Hub, trivy | 2026-12-22 |
| `nginx/nginx-unprivileged` | base image | 1.30-alpine (image built 2026-12-21, nginx 1.30.9) | `frontend/Dockerfile:13` | nginx 1.30.9 stable (2026-12-09, 5 security fixes) | 1.30 (stable, project policy) | none announced | OK (the bare tag carries 3 HIGH in `busybox`, CVE-2026-140044, CVE-2026-38754 and CVE-2026-124747, fixed by the build's `apk upgrade`. Moved from the unmaintained `nginxinc/` repository on 2026-12-08) | endoflife.date, nginx.org CHANGES-1.30, Docker Hub, trivy | 2026-12-22 |
| `multicheck-frontend` published image | release image | 1.6.21 (nginx 1.30.9; deployed 2026-12-22, revision `--0000014`, `/api/health` reports v1.6.21) | `deploy/azure/terraform.tfvars:10` | 1.6.21 | 1.6.21 | n/a | OK (trivy 2026-12-22 on 1.6.21: 0 HIGH/CRITICAL) | trivy on GHCR image | 2026-12-22 |
| `multicheck-backend` published image | release image | 1.6.21 (deployed 2026-12-22; stdlib go1.27.5, Alpine 3.25) | `deploy/azure/terraform.tfvars:10` | 1.6.21 | 1.6.21 | n/a | OK (trivy 2026-12-22 on 1.6.21: 0 HIGH/CRITICAL) | trivy on GHCR image | 2026-12-22 |
| Valkey | service | 9.2.2-alpine | `docker-compose.yml:13`, `deploy/azure/variables.tf:45` | 9.2.2 | 9.2.2 | 9.2: eoas 2029-11-19, EOL 2031-11-19 | OK (trivy 2026-12-22: 0 HIGH/CRITICAL; the compose instance listens on loopback only) | endoflife.date, GitHub release notes, trivy | 2026-12-22 |
| SvelteKit | framework | 3.6.0 | `frontend/package.json` | 3.6.0 | 3.6.0 | not tracked | OK | npm | 2026-12-22 |
| Svelte | framework | 5.63.0 | `frontend/package.json` | 5.63.0 | 5.63.0 | none announced | OK | endoflife.date, npm | 2026-12-22 |
| Vite | build tool | 8.4.5 | `frontend/package.json` | 8.4.5 | 8.4.5 | not tracked | OK | npm | 2026-12-22 |
| Tailwind CSS | framework | 4.3.5 | `frontend/package.json` | 4.3.5 | 4.3.5 | none announced | OK | endoflife.date, npm | 2026-12-22 |
| TypeScript | toolchain | 6.0.3 | `frontend/package.json` | 7.1.2 | 6.0 (kit 3.6 and svelte-check 4.8 accept `^7.1.0`, but typescript-eslint 8.77.0 still requires `<6.1.0`) | not tracked | OK (accepted) | npm | 2026-12-22 |
| ESLint | toolchain | 10.17.0 | `frontend/package.json` | 10.17.0 | 10 | none announced | OK | endoflife.date, npm | 2026-12-22 |
| `gorilla/mux` | library | 1.8.1 | `go.mod` | 1.8.1 | 1.8.1 | not tracked | OK (last push 2024-08, not archived) | GitHub | 2026-12-22 |
| `gomodule/redigo` | library | 1.9.3 | `go.mod` | 1.9.3 | 1.9.3 | not tracked | OK | GitHub | 2026-12-22 |
| `spf13/viper` | library | 1.21.0 | `go.mod` | 1.21.0 | 1.21.0 | not tracked | OK | Go proxy | 2026-12-22 |
| `dchest/validator` | library | 1.0.0 | `go.mod` | 1.0.0 | 1.0.0 | not tracked | OK | Go proxy | 2026-12-22 |
| `spf13/pflag` | library (indirect, linked) | 1.1.0 | `go.mod` | 1.1.0 | 1.1.0 | not tracked | OK | Go proxy | 2026-12-22 |
| `actions/checkout` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.0.1 | v7 | n/a | OK | GitHub | 2026-12-22 |
| `actions/setup-go` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.1.0 | v7 | n/a | OK | GitHub | 2026-12-22 |
| `actions/setup-node` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.2.0 | v7 | n/a | OK | GitHub | 2026-12-22 |
| `docker/setup-buildx-action` | CI | v4 | `.github/workflows/docker-publish.yml` | v4.4.1 | v4 | n/a | OK | GitHub | 2026-12-22 |
| `docker/login-action` | CI | v4 | `.github/workflows/docker-publish.yml` | v4.8.0 | v4 | n/a | OK | GitHub | 2026-12-22 |
| `docker/metadata-action` | CI | v6 | `.github/workflows/docker-publish.yml` | v6.2.0 | v6 | n/a | OK | GitHub | 2026-12-22 |
| `docker/build-push-action` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.4.0 | v7 | n/a | OK | GitHub | 2026-12-22 |
| GitHub runner | CI | `ubuntu-24.04` | `.github/workflows/docker-publish.yml` | 26.04 | 24.04 (actionlint 1.7.12, latest, still rejects `ubuntu-26.04`) | 2029-05-31 | OK | endoflife.date, actionlint | 2026-12-22 |
| `gitleaks` pre-commit hook | CI / git hook | v8.30.1 | `.pre-commit-config.yaml` | v8.30.1 | v8.30.1 | n/a | OK (Dependabot has no coverage configured for pre-commit hooks) | GitHub | 2026-12-22 |
| Terraform CLI | IaC | >= 1.17.0 (local 1.17.3) | `deploy/azure/versions.tf:2` | 1.17.3 | 1.17 | none announced | OK | endoflife.date | 2026-12-22 |
| `hashicorp/azurerm` | IaC provider | 5.16.0 (5.15.0 via Dependabot PR #2, then 5.16.0, both 2026-12-03) | `deploy/azure/versions.tf` (`~> 5.16`), `.terraform.lock.hcl` | 5.16.0 (2026-12-03) | 5.16 | not tracked | OK (`terraform validate` clean; plan 2026-12-03 changes only the two image tags) | Terraform Registry, GitHub releases | 2026-12-22 |
| `azure/azapi` | IaC provider | 2.14.0 | `deploy/azure/versions.tf` (`~> 2.14`), `.terraform.lock.hcl` | 2.14.0 | 2.14 | not tracked | OK (`terraform validate` clean) | Terraform Registry | 2026-12-22 |
| `Microsoft.App/containerApps` API | managed service | 2026-07-01 | `deploy/azure/main.tf:188` | 2026-07-01 | 2026-07-01 | not announced | OK | azure-rest-api-specs | 2026-12-22 |

## Dependency groups

| Group | Manifest | Direct deps | Behind (major) | Vulnerable | Checked |
| --- | --- | --- | --- | --- | --- |
| npm | `frontend/package.json` | 23 | 1 (TypeScript, accepted); applied 2026-12-22: kit 3.6.0, svelte 5.63.0, vite-plugin-svelte 7.4.0, vite 8.4.5, adapter-static 4.0.2, svelte-check 4.8.2, typescript-eslint 8.77.0, globals 17.15.1, @lucide/svelte 1.95.0 | 0 (`npm audit` clean, dev included) | 2026-12-22 |
| Go modules | `go.mod` | 4 | 0; linked indirect modules updated 2026-12-22: mapstructure 2.6.0, afero 1.16.1, cast 1.11.0, x/sys 0.51.0, x/text 0.45.0 | 0 (`GOTOOLCHAIN=go1.27.5 govulncheck`) | 2026-12-22 |

## Accepted exceptions

Deliberate choices the audit should keep showing but not re-propose. Remove a row when it no longer applies.

Decisions were carried over from `.claude/skills/dependency-audit/deferred.md`; the review dates were set by the 2026-11-06 audit.

| Component | Stay on | Reason | Decided | Review by |
| --- | --- | --- | --- | --- |
| TypeScript | 6.0 | `typescript-eslint` requires `<6.1.0`; `@sveltejs/kit` accepts `^7.1.0` since 3.5.0, but not 7.0 | 2026-11-04 | 2027-02-06 |
| `node:26-alpine` tag | bare major | Pinning to a minor was declined | 2026-11-04 | 2027-05-06 |
| `.nvmrc` | not added | Declined | 2026-11-04 | 2027-05-06 |
| Dependabot `docker-compose` ecosystem | not configured | Declined; compose tags are bumped during audits | 2026-11-04 | 2027-05-06 |

## Manifests

Fingerprints used by `scan-manifests.sh --check` to detect changes.

| Path | Hash |
| --- | --- |
| `.github/dependabot.yml` | `9a0bb2c06a42` |
| `.github/workflows/docker-publish.yml` | `024ddf5837e6` |
| `.pre-commit-config.yaml` | `b6d0097de8ae` |
| `Dockerfile` | `650a53cd1cf1` |
| `deploy/azure/.terraform.lock.hcl` | `86fefc8dc053` |
| `deploy/azure/main.tf` | `d780ac1c2f0a` |
| `deploy/azure/outputs.tf` | `24fc4a8b07d8` |
| `deploy/azure/variables.tf` | `7b454a207a9e` |
| `deploy/azure/versions.tf` | `c725664e73d4` |
| `docker-compose.yml` | `693ad009bcfd` |
| `frontend/Dockerfile` | `cddaa2092f51` |
| `frontend/package-lock.json` | `888fe06e642a` |
| `frontend/package.json` | `d82eb68deb96` |
| `go.mod` | `ae0f38d80ae8` |
