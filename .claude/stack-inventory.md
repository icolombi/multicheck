# Stack inventory

<!-- Maintained by the stack-audit skill. Safe to edit by hand: keep the headings and the table columns. -->

- Last full audit: 2026-11-06
- Last audit: 2026-12-15 (incremental; no manifest changed; Dependabot PRs #5-#9 open (npm patches/minors, CI does not run on PRs); all lifecycle data, govulncheck, npm audit and image scans refreshed. Security releases since 1.6.19: Go 1.27.5 (2 stdlib vulns reachable from the backend), nginx 1.30.9, Valkey 9.1.5, Node 26.15.0. The local Manjaro toolchain reports `go1.27.4-X:nodwarf5` and makes `govulncheck` miss stdlib vulns: run it as `GOTOOLCHAIN=go1.27.x govulncheck ./...`; applied: npm patches/minors (superseding PRs #5-#9, closed by Dependabot), Go 1.27.5, Valkey 9.1.5, release 1.6.20 (images scanned on GHCR: 0 HIGH/CRITICAL, stdlib go1.27.5, nginx 1.30.9); `terraform plan` changes only the three images, apply pending)
- Commit audited: `56869bd`

## Components

| Component | Category | In use | Declared in | Latest | Recommended | EOL | Status | Source | Checked |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Go | runtime | 1.27.5 | `go.mod:3`, `Dockerfile:1` (`golang:1.27`), CI via `go-version-file` | 1.27.5 | 1.27.5 (no LTS, newest stable) | none announced | OK (`GOTOOLCHAIN=go1.27.5 govulncheck` clean; 1.27.4 had GO-2026-7038 and GO-2026-7052 reachable. The local Manjaro toolchain hides stdlib vulns, see Last audit) | endoflife.date, go.dev release history, vuln.go.dev, govulncheck | 2026-12-15 |
| Node.js (`node:26-alpine`) | runtime / builder image | 26 (tag resolves to 26.15.0, tag rebuilt 2026-12-09) | `frontend/Dockerfile:1`, `docker-compose.yml:40`, `.github/workflows/docker-publish.yml:63` | 26.15.0 (2026-12-07, security) | 26 (LTS) | eoas 2027-10-27, EOL 2029-04-30 | VULN (trivy 2026-12-15: 22 HIGH, all in the `tar` 7.5.22 bundled with npm, fix in tar 8.0.0; builder stage and dev compose service only, nothing ships) | endoflife.date, nodejs.org dist index, Docker Hub, trivy | 2026-12-15 |
| `golang:1.27` (Debian 13.8) | builder image | 1.27 | `Dockerfile:1` | 1.27.5 (tag rebuilt 2026-12-11) | 1.27 | Debian 13: 2030-06-30 | VULN (trivy 2026-12-15: 147 HIGH/CRITICAL matches, mostly without a Debian fix; builder stage only, nothing ships) | endoflife.date, Docker Hub, trivy | 2026-12-15 |
| Alpine (backend runtime) | base image | 3.25 (Dependabot PR #3, shipped in 1.6.19) | `Dockerfile:23` | 3.25.0 (2026-12-03) | 3.25 | 2028-11-01 | OK (trivy 2026-12-08: 0 HIGH/CRITICAL) | endoflife.date, Docker Hub, trivy | 2026-12-15 |
| `nginx/nginx-unprivileged` | base image | 1.30-alpine (tag rebuilt 2026-12-14, nginx 1.30.9) | `frontend/Dockerfile:13` | nginx 1.30.9 stable (2026-12-09, 5 security fixes) | 1.30 (stable, project policy) | none announced | OK (the bare tag carries 1 HIGH in `busybox`, CVE-2026-140044, fixed by the build's `apk upgrade`. Moved from the unmaintained `nginxinc/` repository on 2026-12-08) | endoflife.date, nginx.org CHANGES-1.30, Docker Hub, trivy | 2026-12-15 |
| `multicheck-frontend` published image | release image | 1.6.20 published (nginx 1.30.9); production still on 1.6.19 until apply | `deploy/azure/terraform.tfvars:10` | 1.6.20 | 1.6.20 | n/a | OK (trivy 2026-12-15 on 1.6.20: 0 HIGH/CRITICAL) | trivy on GHCR image | 2026-12-15 |
| `multicheck-backend` published image | release image | 1.6.20 published (stdlib go1.27.5, Alpine 3.25); production still on 1.6.19 until apply | `deploy/azure/terraform.tfvars:10` | 1.6.20 | 1.6.20 | n/a | OK (trivy 2026-12-15 on 1.6.20: 0 HIGH/CRITICAL, no stdlib CVEs) | trivy on GHCR image | 2026-12-15 |
| Valkey | service | 9.1.5-alpine | `docker-compose.yml:13`, `deploy/azure/variables.tf:45` | 9.2.2; 9.1.5 newest 9.1 | 9.1.5 (9.2 is a minor, optional) | 9.1: eoas 2029-05-19, EOL 2031-05-19 | OK (9.1.5 fixes 8 Valkey CVEs; trivy 2026-12-15: 0 HIGH/CRITICAL) | endoflife.date, GitHub release notes, trivy | 2026-12-15 |
| SvelteKit | framework | 3.5.3 | `frontend/package.json` | 3.5.3 | 3.5.3 | not tracked | OK | npm | 2026-12-15 |
| Svelte | framework | 5.61.1 | `frontend/package.json` | 5.61.1 | 5.61.1 | none announced | OK | endoflife.date, npm | 2026-12-15 |
| Vite | build tool | 8.4.4 | `frontend/package.json` | 8.4.4 | 8.4.4 | not tracked | OK | npm | 2026-12-15 |
| Tailwind CSS | framework | 4.3.5 | `frontend/package.json` | 4.3.5 | 4.3.5 | none announced | OK | endoflife.date, npm | 2026-12-15 |
| TypeScript | toolchain | 6.0.3 | `frontend/package.json` | 7.0.2 | 6.0 (kit 3.5 and svelte-check 4.8 accept `^7.1.0`, but 7.1 is not released and typescript-eslint 8.76.0 still requires `<6.1.0`) | not tracked | OK (accepted) | npm | 2026-12-15 |
| ESLint | toolchain | 10.17.0 | `frontend/package.json` | 10.17.0 | 10 | none announced | OK | endoflife.date, npm | 2026-12-15 |
| `gorilla/mux` | library | 1.8.1 | `go.mod` | 1.8.1 | 1.8.1 | not tracked | OK (last push 2024-08, not archived) | GitHub | 2026-12-15 |
| `gomodule/redigo` | library | 1.9.3 | `go.mod` | 1.9.3 | 1.9.3 | not tracked | OK | GitHub | 2026-12-15 |
| `spf13/viper` | library | 1.21.0 | `go.mod` | 1.21.0 | 1.21.0 | not tracked | OK | Go proxy | 2026-12-15 |
| `dchest/validator` | library | 1.0.0 | `go.mod` | 1.0.0 | 1.0.0 | not tracked | OK | Go proxy | 2026-12-15 |
| `spf13/pflag` | library (indirect, linked) | 1.1.0 | `go.mod` | 1.1.0 | 1.1.0 | not tracked | OK | Go proxy | 2026-12-15 |
| `actions/checkout` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.0.1 | v7 | n/a | OK | GitHub | 2026-12-15 |
| `actions/setup-go` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.1.0 | v7 | n/a | OK | GitHub | 2026-12-15 |
| `actions/setup-node` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.2.0 | v7 | n/a | OK | GitHub | 2026-12-15 |
| `docker/setup-buildx-action` | CI | v4 | `.github/workflows/docker-publish.yml` | v4.4.1 | v4 | n/a | OK | GitHub | 2026-12-15 |
| `docker/login-action` | CI | v4 | `.github/workflows/docker-publish.yml` | v4.8.0 | v4 | n/a | OK | GitHub | 2026-12-15 |
| `docker/metadata-action` | CI | v6 | `.github/workflows/docker-publish.yml` | v6.2.0 | v6 | n/a | OK | GitHub | 2026-12-15 |
| `docker/build-push-action` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.4.0 | v7 | n/a | OK | GitHub | 2026-12-15 |
| GitHub runner | CI | `ubuntu-24.04` | `.github/workflows/docker-publish.yml` | 26.04 | 24.04 (actionlint 1.7.12, latest, still rejects `ubuntu-26.04`) | 2029-05-31 | OK | endoflife.date, actionlint | 2026-12-15 |
| Terraform CLI | IaC | >= 1.17.0 (local 1.17.3) | `deploy/azure/versions.tf:2` | 1.17.3 | 1.17 | none announced | OK | endoflife.date | 2026-12-15 |
| `hashicorp/azurerm` | IaC provider | 5.16.0 (5.15.0 via Dependabot PR #2, then 5.16.0, both 2026-12-03) | `deploy/azure/versions.tf` (`~> 5.16`), `.terraform.lock.hcl` | 5.16.0 (2026-12-03) | 5.16 | not tracked | OK (`terraform validate` clean; plan 2026-12-03 changes only the two image tags) | Terraform Registry, GitHub releases | 2026-12-15 |
| `azure/azapi` | IaC provider | 2.14.0 | `deploy/azure/versions.tf` (`~> 2.14`), `.terraform.lock.hcl` | 2.14.0 | 2.14 | not tracked | OK (`terraform validate` clean) | Terraform Registry | 2026-12-15 |
| `Microsoft.App/containerApps` API | managed service | 2026-07-01 | `deploy/azure/main.tf:188` | 2026-07-01 | 2026-07-01 | not announced | OK | azure-rest-api-specs | 2026-12-15 |

## Dependency groups

| Group | Manifest | Direct deps | Behind (major) | Vulnerable | Checked |
| --- | --- | --- | --- | --- | --- |
| npm | `frontend/package.json` | 23 | 1 (TypeScript, accepted); applied 2026-12-15: kit 3.5.3, svelte 5.61.1, vite 8.4.4, eslint 10.17.0, eslint-config-prettier 10.2.0, svelte-check 4.8.1, postcss 8.5.35, typescript-eslint 8.76.0, @lucide/svelte 1.92.0, prettier 3.10.3 | 0 (`npm audit` clean, dev included) | 2026-12-15 |
| Go modules | `go.mod` | 4 | 0 (no updates per `go list -m -u`) | 0 (`GOTOOLCHAIN=go1.27.5 govulncheck`) | 2026-12-15 |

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
| `Dockerfile` | `650a53cd1cf1` |
| `deploy/azure/.terraform.lock.hcl` | `86fefc8dc053` |
| `deploy/azure/main.tf` | `d780ac1c2f0a` |
| `deploy/azure/outputs.tf` | `24fc4a8b07d8` |
| `deploy/azure/variables.tf` | `62e1e19b9811` |
| `deploy/azure/versions.tf` | `c725664e73d4` |
| `docker-compose.yml` | `9af13a290cd8` |
| `frontend/Dockerfile` | `cddaa2092f51` |
| `frontend/package-lock.json` | `a2469625aa42` |
| `frontend/package.json` | `3db8f7937a4e` |
| `go.mod` | `be6b54a452df` |
