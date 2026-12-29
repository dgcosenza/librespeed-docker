# LibreSpeed for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/librespeed-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/librespeed-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/librespeed-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/librespeed-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/librespeed-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/librespeed-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/librespeed-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/librespeed-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/librespeed-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/librespeed-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/librespeed-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/librespeed-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18137/badge)](https://www.bestpractices.dev/projects/18137)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Flibrespeed%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/librespeed-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Flibrespeed%2Fsupply-chain.json)](https://github.com/dgcosenza/librespeed-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Flibrespeed%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/librespeed-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/librespeed-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/librespeed-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/librespeed-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/librespeed-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/librespeed-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/librespeed-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/librespeed-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/librespeed-docker?label=version&logo=github)](https://github.com/dgcosenza/librespeed-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/librespeed-docker?label=released&logo=github)](https://github.com/dgcosenza/librespeed-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/librespeed-docker?logo=github)](https://github.com/dgcosenza/librespeed-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/librespeed?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/librespeed)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/librespeed/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/librespeed)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/librespeed-docker/pkgs/container/librespeed)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/librespeed-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-LGPL--3.0--only-green?logo=opensourceinitiative&logoColor=white)](https://github.com/librespeed/speedtest-go/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/librespeed-docker?logo=github)](https://github.com/dgcosenza/librespeed-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [LibreSpeed](https://github.com/librespeed/speedtest-go) — self-hosted HTML5 network speedtest compiled as a static Go binary with embedded web assets. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/librespeed`](https://hub.docker.com/r/dgcosenza/librespeed)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/librespeed`](https://github.com/dgcosenza/librespeed-docker/pkgs/container/librespeed) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/librespeed`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/librespeed-docker`](https://github.com/dgcosenza/librespeed-docker)
- **Upstream Application:** [`librespeed/speedtest-go`](https://github.com/librespeed/speedtest-go) (`LGPL-3.0-only`)

---

## Overview

`dgcosenza/librespeed` compiles official `librespeed/speedtest-go` releases with a freshly patched Go toolchain on `linux/amd64` and `linux/arm64`:

- **Zero PHP/Apache attack surface:** Single static Go binary with embedded HTML5 frontend assets, running rootless (`USER librespeed`, `1000:1000`) under `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Privacy-first defaults:** Telemetry disabled (`database_type="none"`), IP redaction enabled, and no hardcoded default statistics password.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| LibreSpeed | `1.1.7` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 45.7 MB, arm64: 45.5 MB` |
| Last verified build (UTC) | `2026-12-29` |
| Published multi-arch digest | `dgcosenza/librespeed@sha256:d25a5a55c5c4760e8cd518f9669680c4f5982f2ac58d3d7d19bcec0adbae7873` |
| GHCR mirror | `ghcr.io/dgcosenza/librespeed@sha256:d25a5a55c5c4760e8cd518f9669680c4f5982f2ac58d3d7d19bcec0adbae7873` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/librespeed@sha256:d25a5a55c5c4760e8cd518f9669680c4f5982f2ac58d3d7d19bcec0adbae7873` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (21 upstream-unfixed) |

**Recent upstream changes:**
- 56ca7c49d428363640ed9a7e015e087f50f6ecb9 Explicit assets and server config example for docker image (#90)
- c1016b442311f0b2db459e97524dfcadcee5c7eb Minor fixes for stability test page (#91)
- 59cff12d1b95b3f80acd8a42b0156aa4fde440de chore: upgrade deps to fix dependabot vulnerabilities (#84)
- 84e771dc7775d55428ba6859b56bd2af69cc2642 ci: release from GitHub Actions on a manual trigger
- f6dc876f1896e92f481616e6338200ffee0626a6 docs: document MySQL tcp() DSN format (#12) (#86)

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-12064`, `CVE-2026-137717`, `CVE-2026-144713`, `CVE-2026-144715`, `CVE-2026-146838` (+11 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/librespeed`), **GHCR** (`ghcr.io/dgcosenza/librespeed`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/librespeed`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/librespeed-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `1.1.6-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `1.1.6`) | Moving | Latest Debian 13 rebuild of that LibreSpeed release. |
| `1` | Moving | Latest verified speedtest-go 1.x build. |
| `latest` | Moving | Latest verified LibreSpeed build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays — see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/librespeed:1.1.6@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/librespeed:1.1.6@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/librespeed:1.1.6@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (`/`, `/empty`, `/getIP` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (`/`, `/empty`, `/getIP` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name librespeed \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -p 8989:8989 \
  dgcosenza/librespeed:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/librespeed-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8989/tcp` | HTTP server | LibreSpeed HTML5 UI & backend endpoints (`/empty`, `/garbage`, `/getIP`) |
| `/etc/librespeed/settings.toml` | Read-only config file | Override by bind-mounting a custom TOML file |
| `/data` | Owner `librespeed:librespeed` (`1000:1000`) | Optional BoltDB/SQLite telemetry database directory |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8989/empty"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/librespeed-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/librespeed:latest

gh attestation verify oci://ghcr.io/dgcosenza/librespeed:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/librespeed-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/librespeed-docker.git
cd librespeed-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/librespeed:local \
  .

./tests/smoke.sh dgcosenza/librespeed:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/librespeed-docker/blob/main/LICENSE) — copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (LibreSpeed):** `LGPL-3.0-only` — see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/librespeed-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/librespeed/speedtest-go/blob/master/LICENSE).
