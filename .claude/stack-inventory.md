# Stack inventory

<!-- Maintained by the stack-audit skill. Safe to edit by hand: keep the headings and the table columns. -->

- Last full audit: 2026-11-06
- Last audit: 2026-12-03 (incremental; only `deploy/azure/.terraform.lock.hcl` changed, via Dependabot PR #2 (azurerm 5.15.0, `terraform validate` clean, merged); lifecycle data reused from 2026-11-22/28; image tags, providers, Valkey, nginx, npm and Go modules refreshed; govulncheck, npm audit, trivy fs and image scans rerun: new Alpine CVEs in openssl and busybox; applied: backend `apk upgrade`, npm patches/minors, azurerm 5.16.0, release 1.6.18 (images scanned on GHCR; `terraform plan` ready, not applied))
- Commit audited: `37e6dfb`

## Components

| Component | Category | In use | Declared in | Latest | Recommended | EOL | Status | Source | Checked |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Go | runtime | 1.27.4 | `go.mod:3`, `Dockerfile:1` (`golang:1.27`), CI via `go-version-file` | 1.27.4 | 1.27.4 (no LTS, newest stable) | none announced | OK (govulncheck clean) | endoflife.date, go.dev, govulncheck | 2026-11-22 |
| Node.js (`node:26-alpine`) | runtime / builder image | 26 (tag resolves to 26.14.0, Alpine 3.24, tag rebuilt 2026-12-01) | `frontend/Dockerfile:1`, `docker-compose.yml:40`, `.github/workflows/docker-publish.yml:63` | 26.14.0 | 26 (LTS) | eoas 2027-10-27, EOL 2029-04-30 | VULN (trivy 2026-12-03: npm bundle findings gone; 26 HIGH in Alpine `libssl3`/`libcrypto3` (CVE-2026-107494, CVE-2026-124709), `busybox` (CVE-2026-140044) and `tar`, all with fixes in Alpine; builder stage only, nothing ships) | endoflife.date, Docker Hub, trivy | 2026-12-03 |
| `golang:1.27` (Debian 13.8) | builder image | 1.27 | `Dockerfile:1` | 1.27.4 | 1.27 | Debian 13: 2030-06-30 | VULN (trivy 2026-11-28, tag rebuilt again 2026-12-01, not rescanned: 128 HIGH/CRITICAL matches, 57 unique CVEs, 1 CRITICAL (`openssh-client`, no fix), 1 fixable; builder stage only, nothing ships) | endoflife.date, Docker Hub, trivy | 2026-11-28 |
| Alpine (backend runtime) | base image | 3.24 | `Dockerfile:23` | 3.24.4 (tag last rebuilt 2026-11-08) | 3.24 | 2028-06-01 | OK (the bare tag carries 7 HIGH in `libssl3`/`libcrypto3` and `busybox`, fixed in the 3.24 repos; since 1.6.18 the backend Dockerfile runs `apk upgrade` keyed on `APK_REFRESH`, and the built image scans clean) | endoflife.date, Docker Hub, trivy | 2026-12-03 |
| `nginxinc/nginx-unprivileged` | base image | 1.30-alpine (nginx 1.30.6, Alpine 3.24.2, tag last rebuilt 2026-10-19) | `frontend/Dockerfile:11` | nginx 1.30.8 stable (2026-11-23, fixes `ssl_early_data` CPU DoS); upstream repo moved stable to 1.30.8 on 2026-11-23 but Docker Hub tags still 1.30.6 / 1.31.7 (2026-10-19), checked 2026-12-03 | 1.30 (stable, project policy) | none announced | VULN (trivy 2026-11-28: 6 in `nginx` 1.30.6 fixed only in 1.30.7+, not reachable by `apk upgrade` (the image uses nginx.org's package, not Alpine's 1.30.8-r0); the Alpine package findings are fixed by the build's `apk upgrade`) | endoflife.date, nginx.org CHANGES, GitHub, Docker Hub, trivy, pkgs.alpinelinux.org | 2026-12-03 |
| `multicheck-frontend` published image | release image | 1.6.18 built 2026-12-03 (production still on 1.6.17, revision `--0000010`, until `image_tag` is applied) | `deploy/azure/terraform.tfvars:10` | 1.6.18 | next release on nginx 1.30.8, when the base tag ships it | n/a | VULN (trivy 2026-12-03 on 1.6.18: 4 CRITICAL + 2 HIGH, all in `nginx` 1.30.6-r1 (HTTP/2, HTTP/3, mail, resolver, TLS: none used by `frontend/nginx/*.conf*`); the Alpine openssl/busybox HIGH of 1.6.17 are fixed by the rebuild) | trivy on GHCR image, pkgs.alpinelinux.org | 2026-12-03 |
| `multicheck-backend` published image | release image | 1.6.18 built 2026-12-03 (stdlib go1.27.4, Alpine 3.24.4 + `apk upgrade`; production still on 1.6.17, which carries 7 HIGH in openssl/busybox) | `deploy/azure/terraform.tfvars:10` | 1.6.18 | 1.6.18 | n/a | OK (trivy 2026-12-03 on 1.6.18: 0 HIGH/CRITICAL) | trivy on GHCR image | 2026-12-03 |
| Valkey | service | 9.1.4-alpine | `docker-compose.yml:13`, `deploy/azure/variables.tf:45` | 9.2.1 (2026-11-26, urgency MODERATE, bug fixes only, still latest 2026-12-03); 9.1.4 still newest 9.1 | 9.1.4 (9.2 is a minor, optional) | 9.1: 2031-05-19 | OK (trivy 2026-11-28: 0 HIGH/CRITICAL) | endoflife.date, GitHub releases, trivy | 2026-11-28 |
| SvelteKit | framework | 3.4.1 | `frontend/package.json` | 3.4.1 | 3.4 (still peers TypeScript `^6.0.0`) | not tracked | OK | npm | 2026-11-28 |
| Svelte | framework | 5.60.0 | `frontend/package.json` | 5.60.0 | 5.60.0 | none announced | OK | endoflife.date, npm | 2026-12-03 |
| Vite | build tool | 8.4.1 | `frontend/package.json` | 8.4.1 | 8.4.1 | not tracked | OK | npm | 2026-12-03 |
| Tailwind CSS | framework | 4.3.5 | `frontend/package.json` | 4.3.5 | 4.3.5 | none announced | OK | endoflife.date, npm | 2026-11-22 |
| TypeScript | toolchain | 6.0.3 | `frontend/package.json` | 7.0.2 | 6.0 (kit 3.4.0 still peers `^6.0.0`, typescript-eslint 8.73.0 `<6.1.0`) | not tracked | OK (accepted) | npm | 2026-11-22 |
| ESLint | toolchain | 10.16.0 | `frontend/package.json` | 10.16.0 | 10 | none announced | OK | endoflife.date, npm | 2026-11-28 |
| `gorilla/mux` | library | 1.8.1 | `go.mod` | 1.8.1 | 1.8.1 | not tracked | OK (last push 2024-08, not archived) | GitHub | 2026-11-22 |
| `gomodule/redigo` | library | 1.9.3 | `go.mod` | 1.9.3 | 1.9.3 | not tracked | OK | GitHub | 2026-11-22 |
| `spf13/viper` | library | 1.21.0 | `go.mod` | 1.21.0 | 1.21.0 | not tracked | OK | Go proxy | 2026-11-22 |
| `dchest/validator` | library | 1.0.0 | `go.mod` | 1.0.0 | 1.0.0 | not tracked | OK | Go proxy | 2026-11-22 |
| `spf13/pflag` | library (indirect, linked) | 1.1.0 | `go.mod` | 1.1.0 | 1.1.0 | not tracked | OK | Go proxy | 2026-11-22 |
| `actions/checkout` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.0.1 | v7 | n/a | OK | GitHub | 2026-11-22 |
| `actions/setup-go` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.1.0 | v7 | n/a | OK | GitHub | 2026-11-22 |
| `actions/setup-node` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.1.0 | v7 | n/a | OK | GitHub | 2026-11-22 |
| `docker/setup-buildx-action` | CI | v4 | `.github/workflows/docker-publish.yml` | v4.4.1 | v4 | n/a | OK | GitHub | 2026-11-22 |
| `docker/login-action` | CI | v4 | `.github/workflows/docker-publish.yml` | v4.8.0 | v4 | n/a | OK | GitHub | 2026-11-22 |
| `docker/metadata-action` | CI | v6 | `.github/workflows/docker-publish.yml` | v6.2.0 | v6 | n/a | OK | GitHub | 2026-11-22 |
| `docker/build-push-action` | CI | v7 | `.github/workflows/docker-publish.yml` | v7.4.0 | v7 | n/a | OK | GitHub | 2026-11-22 |
| GitHub runner | CI | `ubuntu-24.04` | `.github/workflows/docker-publish.yml` | 26.04 | 24.04 (actionlint 1.7.12, latest, still rejects `ubuntu-26.04`) | 2029-05-31 | OK | endoflife.date, actionlint | 2026-11-22 |
| Terraform CLI | IaC | >= 1.17.0 (local 1.17.2) | `deploy/azure/versions.tf:2` | 1.17.2 | 1.17 | none announced | OK | endoflife.date | 2026-11-22 |
| `hashicorp/azurerm` | IaC provider | 5.16.0 (5.15.0 via Dependabot PR #2, then 5.16.0, both 2026-12-03) | `deploy/azure/versions.tf` (`~> 5.16`), `.terraform.lock.hcl` | 5.16.0 (2026-12-03) | 5.16 | not tracked | OK (`terraform validate` clean; plan 2026-12-03 changes only the two image tags) | Terraform Registry, GitHub releases | 2026-12-03 |
| `azure/azapi` | IaC provider | 2.14.0 | `deploy/azure/versions.tf` (`~> 2.14`), `.terraform.lock.hcl` | 2.14.0 | 2.14 | not tracked | OK (`terraform validate` clean) | Terraform Registry | 2026-12-03 |
| `Microsoft.App/containerApps` API | managed service | 2026-07-01 | `deploy/azure/main.tf:188` | 2026-07-01 | 2026-07-01 | not announced | OK | azure-rest-api-specs | 2026-11-25 |

## Dependency groups

| Group | Manifest | Direct deps | Behind (major) | Vulnerable | Checked |
| --- | --- | --- | --- | --- | --- |
| npm | `frontend/package.json` | 23 | 1 (TypeScript, accepted); `@lucide/svelte` 1.83.0, `@sveltejs/kit` 3.4.1, `eslint` 10.16.0, `eslint-config-prettier` 10.1.9, `postcss` 8.5.34, `vite` 8.4.0 applied 2026-11-28; `@lucide/svelte` 1.87.0, `svelte` 5.60.0, `vite` 8.4.1, `@sveltejs/vite-plugin-svelte` 7.3.3, `globals` 17.15.0, `prettier` 3.10.2, `svelte-check` 4.7.9 applied 2026-12-03 | 0 (`npm audit` and trivy fs clean, dev included) | 2026-12-03 |
| Go modules | `go.mod` | 4 | 0 | 0 (`govulncheck` on go1.27.4, trivy fs) | 2026-12-03 |

## Accepted exceptions

Deliberate choices the audit should keep showing but not re-propose. Remove a row when it no longer applies.

Decisions were carried over from `.claude/skills/dependency-audit/deferred.md`; the review dates were set by the 2026-11-06 audit.

| Component | Stay on | Reason | Decided | Review by |
| --- | --- | --- | --- | --- |
| TypeScript | 6.0 | `@sveltejs/kit` peers `^6.0.0` and `typescript-eslint` requires `<6.1.0` | 2026-11-04 | 2027-02-06 |
| `node:26-alpine` tag | bare major | Pinning to a minor was declined | 2026-11-04 | 2027-05-06 |
| `.nvmrc` | not added | Declined | 2026-11-04 | 2027-05-06 |
| Dependabot `docker-compose` ecosystem | not configured | Declined; compose tags are bumped during audits | 2026-11-04 | 2027-05-06 |

## Manifests

Fingerprints used by `scan-manifests.sh --check` to detect changes.

| Path | Hash |
| --- | --- |
| `.github/dependabot.yml` | `adfd07108e3f` |
| `.github/workflows/docker-publish.yml` | `024ddf5837e6` |
| `Dockerfile` | `a0757eeb71e0` |
| `deploy/azure/.terraform.lock.hcl` | `86fefc8dc053` |
| `deploy/azure/main.tf` | `d780ac1c2f0a` |
| `deploy/azure/outputs.tf` | `24fc4a8b07d8` |
| `deploy/azure/variables.tf` | `7372eb4d369d` |
| `deploy/azure/versions.tf` | `c725664e73d4` |
| `docker-compose.yml` | `8e060dfedfee` |
| `frontend/Dockerfile` | `a3094d2fbdd7` |
| `frontend/package-lock.json` | `8dda872c9b19` |
| `frontend/package.json` | `301ab36cddeb` |
| `go.mod` | `9686d9a4965b` |
