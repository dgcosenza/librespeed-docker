# Changelog

All notable changes to `dgcosenza/librespeed` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [1.1.6] - 2026-12-14

### Automated Daily Build
- Verified components: LibreSpeed `1.1.6`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (13 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/librespeed@sha256:65cf570c756a626f69a6168047ea6657b9886708437de0f0d8c0f319e39cd518` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
