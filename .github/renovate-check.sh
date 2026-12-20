#!/usr/bin/env bash
# Checks run on each Renovate pull request by the Repair Renovate workflow (Node from the caller).
# Same as the audit job of .github/workflows/ci.yml: dependency audit, typecheck, unit and
# integration tests. The Playwright e2e job is left out (browser, visual baselines).
set -euo pipefail
# pnpm at the version package.json pins (packageManager), through corepack, without a global install.
export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
shims=$(mktemp -d)
corepack enable --install-directory "$shims" pnpm
export PATH="$shims:$PATH"
pnpm --version
pnpm install --frozen-lockfile
pnpm audit:full
