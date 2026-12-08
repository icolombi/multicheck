# Stack inventory

<!-- Maintained by the stack-audit skill. Safe to edit by hand: keep the headings and the table columns. -->

- Last full audit: 2026-11-06
- Last audit: 2026-12-08 (incremental; `Dockerfile` (Alpine 3.25) and npm (kit 3.5.0, svelte 5.60.2) changed via Dependabot PRs #3 and #4; all lifecycle data, govulncheck, npm audit, trivy fs and image scans refreshed; found that `nginxinc/nginx-unprivileged` moved to `nginx/nginx-unprivileged`, which explains the missing 1.30.7/1.30.8 tags; applied: nginx image switch, npm patches/minors, Alpine 3.25 docs, release 1.6.19 (images scanned on GHCR), `image_tag` bumped, not applied to Azure yet)
- Commit audited: `1ebacff`

## Components

| Component | Category | In use | Declared in | Latest | Recommended | EOL | Status | Source | Checked |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Go | runtime | 1.27.4 | `go.mod:3`, `Dockerfile:1` (`golang:1.27`), CI via `go-version-file` | 1.27.4 | 1.27.4 (no LTS, newest stable) | none announced | OK (govulncheck clean) | endoflife.date, go.dev, govulncheck | 2026-12-08 |
| Node.js (`node:26-alpine`) | runtime / builder image | 26 (tag resolves to 26.14.0, Alpine 3.25.0, tag rebuilt 2026-12-04) | `frontend/Dockerfile:1`, `docker-compose.yml:40`, `.github/workflows/docker-publish.yml:63` | 26.14.0 | 26 (LTS) | eoas 2027-10-27, EOL 2029-04-30 | VULN (trivy 2026-12-08: 20 HIGH, all in the `tar` 7.5.22 bundled with npm; the Alpine findings are gone with 3.25; builder stage and dev compose service only, nothing ships) | endoflife.date, Docker Hub, trivy | 2026-12-08 |
| `golang:1.27` (Debian 13.8) | builder image | 1.27 | `Dockerfile:1` | 1.27.4 | 1.27 | Debian 13: 2030-06-30 | VULN (trivy 2026-12-08 on the 2026-12-01 tag: 271 HIGH/CRITICAL matches, 197 unique CVEs, 4 CRITICAL, 135 matches fixable, mostly `linux-libc-dev`; builder stage only, nothing ships) | endoflife.date, Docker Hub, trivy | 2026-12-08 |
| Alpine (backend runtime) | base image | 3.25 (Dependabot PR #3, shipped in 1.6.19) | `Dockerfile:23` | 3.25.0 (2026-12-03) | 3.25 | 2028-11-01 | OK (trivy 2026-12-08: 0 HIGH/CRITICAL) | endoflife.date, Docker Hub, trivy | 2026-12-08 |
| `nginx/nginx-unprivileged` | base image | 1.30-alpine (nginx 1.30.8, Alpine 3.24.4, tag rebuilt 2026-12-07) | `frontend/Dockerfile:13` | nginx 1.30.8 stable | 1.30 (stable, project policy) | none announced | OK (moved from `nginxinc/` on 2026-12-08: that Docker Hub repository is no longer maintained and stays at 1.30.6. The bare tag carries 1 HIGH in `busybox`, CVE-2026-140044, fixed by the build's `apk upgrade`) | endoflife.date, nginx.org CHANGES, Docker Hub repository description, GitHub README and issue #434, trivy | 2026-12-08 |
| `multicheck-frontend` published image | release image | 1.6.19 (released 2026-12-08, `terraform apply` pending: production still on 1.6.18) | `deploy/azure/terraform.tfvars:10` | 1.6.19 | 1.6.19 | n/a | OK (trivy 2026-12-08 on 1.6.19: 0 HIGH/CRITICAL; 1.6.18, still deployed, has 4 CRITICAL + 2 HIGH in `nginx` 1.30.6, in features the config does not use) | trivy on GHCR image | 2026-12-08 |
| `multicheck-backend` published image | release image | 1.6.19 (released 2026-12-08, `terraform apply` pending: production still on 1.6.18; stdlib go1.27.4, Alpine 3.25.0) | `deploy/azure/terraform.tfvars:10` | 1.6.19 | 1.6.19 | n/a | OK (trivy 2026-12-08 on 1.6.19: 0 HIGH/CRITICAL) | trivy on GHCR image | 2026-12-08 |
| Valkey | service | 9.1.4-alpine | `docker-compose.yml:13`, `deploy/azure/variables.tf:45` | 9.2.1 (2026-11-26); 9.1.4 still newest 9.1 (tag rebuilt 2026-12-05) | 9.1.4 (9.2 is a minor, optional) | 9.1: 2031-05-19 | VULN (trivy 2026-12-08: 1 HIGH, CVE-2026-140044 in `busybox`, 3 packages; it concerns the OpenRC httpd service of `busybox-extras-openrc`, which the container does not run; 9.2.1-alpine has it too, so wait for an upstream rebuild) | endoflife.date, GitHub releases, trivy | 2026-12-08 |
| SvelteKit | framework | 3.5.1 | `frontend/package.json` | 3.5.1 | 3.5.1 (peers TypeScript `^6.0.0 \|\| ^7.1.0` since 3.5.0) | not tracked | OK | npm | 2026-12-08 |
| Svelte | framework | 5.60.2 | `frontend/package.json` | 5.60.2 | 5.60.2 | none announced | OK | endoflife.date, npm | 2026-12-08 |
| Vite | build tool | 8.4.2 | `frontend/package.json` | 8.4.2 | 8.4.2 | not tracked | OK | npm | 2026-12-08 |
| Tailwind CSS | framework | 4.3.5 | `frontend/package.json` | 4.3.5 | 4.3.5 | none announced | OK | endoflife.date, npm | 2026-12-08 |
| TypeScript | toolchain | 6.0.3 | `frontend/package.json` | 7.0.2 | 6.0 (kit 3.5 accepts `^7.1.0`, but 7.1 is not released and typescript-eslint 8.75.0 still requires `<6.1.0`) | not tracked | OK (accepted) | npm | 2026-12-08 |
| ESLint | toolchain | 10.16.0 | `frontend/package.json` | 10.16.0 | 10 | none announced | OK | endoflife.date, npm | 2026-12-08 |
| `gorilla/mux` | library | 1.8.1 | `go.mod` | 1.8.1 | 1.8.1 | not tracked | OK (last push 2024-08, not archived) | GitHub | 2026-12-08 |
| `gomodule/redigo` | library | 1.9.3 | `go.mod` | 1.9.3 | 1.9.3 | not tracked | OK | GitHub | 2026-12-08 |
| `spf13/viper` | library | 1.21.0 | `go.mod` | 1.21.0 | 1.21.0 | not tracked | OK | Go proxy | 2026-12-08 |
| `dchest/validator` | library | 1.0.0 | `go.mod` | 1.0.0 | 1.0.0 | not tracked | OK | Go proxy | 2026-12-08 |
| `spf13/pflag` | library (indirect, linked) | 1.1.0 | `go.mod` | 1.1.0 | 1.1.0 | not tracked | OK | Go proxy | 2026-12-08 |
| `actions/checkout` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.0.1 | v7 | n/a | OK | GitHub | 2026-12-08 |
| `actions/setup-go` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.1.0 | v7 | n/a | OK | GitHub | 2026-12-08 |
| `actions/setup-node` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.2.0 | v7 | n/a | OK | GitHub | 2026-12-08 |
| `docker/setup-buildx-action` | CI | v4 | `.github/workflows/docker-publish.yml` | v4.4.1 | v4 | n/a | OK | GitHub | 2026-12-08 |
| `docker/login-action` | CI | v4 | `.github/workflows/docker-publish.yml` | v4.8.0 | v4 | n/a | OK | GitHub | 2026-12-08 |
| `docker/metadata-action` | CI | v6 | `.github/workflows/docker-publish.yml` | v6.2.0 | v6 | n/a | OK | GitHub | 2026-12-08 |
| `docker/build-push-action` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.4.0 | v7 | n/a | OK | GitHub | 2026-12-08 |
| GitHub runner | CI | `ubuntu-24.04` | `.github/workflows/docker-publish.yml` | 26.04 | 24.04 (actionlint 1.7.12, latest, still rejects `ubuntu-26.04`) | 2029-05-31 | OK | endoflife.date, actionlint | 2026-12-08 |
| Terraform CLI | IaC | >= 1.17.0 (local 1.17.3) | `deploy/azure/versions.tf:2` | 1.17.3 | 1.17 | none announced | OK | endoflife.date | 2026-12-08 |
| `hashicorp/azurerm` | IaC provider | 5.16.0 (5.15.0 via Dependabot PR #2, then 5.16.0, both 2026-12-03) | `deploy/azure/versions.tf` (`~> 5.16`), `.terraform.lock.hcl` | 5.16.0 (2026-12-03) | 5.16 | not tracked | OK (`terraform validate` clean; plan 2026-12-03 changes only the two image tags) | Terraform Registry, GitHub releases | 2026-12-08 |
| `azure/azapi` | IaC provider | 2.14.0 | `deploy/azure/versions.tf` (`~> 2.14`), `.terraform.lock.hcl` | 2.14.0 | 2.14 | not tracked | OK (`terraform validate` clean) | Terraform Registry | 2026-12-08 |
| `Microsoft.App/containerApps` API | managed service | 2026-07-01 | `deploy/azure/main.tf:188` | 2026-07-01 | 2026-07-01 | not announced | OK | azure-rest-api-specs | 2026-12-08 |

## Dependency groups

| Group | Manifest | Direct deps | Behind (major) | Vulnerable | Checked |
| --- | --- | --- | --- | --- | --- |
| npm | `frontend/package.json` | 23 | 1 (TypeScript, accepted); applied 2026-12-08: `@sveltejs/kit` 3.5.1, `vite` 8.4.2, `@lucide/svelte` 1.89.0, `typescript-eslint` 8.75.0 | 0 (`npm audit` and trivy fs clean, dev included) | 2026-12-08 |
| Go modules | `go.mod` | 4 | 0 | 0 (`govulncheck` on go1.27.4, trivy fs) | 2026-12-08 |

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
| `deploy/azure/variables.tf` | `7372eb4d369d` |
| `deploy/azure/versions.tf` | `c725664e73d4` |
| `docker-compose.yml` | `8e060dfedfee` |
| `frontend/Dockerfile` | `cddaa2092f51` |
| `frontend/package-lock.json` | `e8109f0b47ac` |
| `frontend/package.json` | `d8cafb1018e9` |
| `go.mod` | `9686d9a4965b` |
