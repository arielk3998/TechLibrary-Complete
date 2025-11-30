# npm to pnpm Transition Checklist

pnpm reduces install times and disk footprint, but requires deliberate rollout.

## Prerequisites
- Node.js ≥18 on all CI runners.
- Rebuild Docker images with `corepack enable` and pnpm pinned in `packageManager` field.
- Audit scripts for `npm`-specific commands (e.g., `npm ci`).

## Checklist
1. **Lockfile migration**
   - Run `pnpm import` to convert `package-lock.json` to `pnpm-lock.yaml`.
   - Commit both lockfiles during rollout to support developers still on npm.
2. **Workspace configuration**
   - Define workspaces in `pnpm-workspace.yaml` and ensure glob patterns exclude build outputs.
3. **Cache strategy**
   - Configure shared store on CI: `PNPM_HOME=/mnt/build-cache/pnpm-store`.
   - Enable `--prefer-offline` for deterministic installs.
4. **Script updates**
   - Replace `npm run` with `pnpm` (pnpm executes scripts without `run`).
   - Document equivalents for lifecycle hooks (preinstall/postinstall).
5. **CI validation**
   - Run `pnpm install --frozen-lockfile` and `pnpm exec` across Linux + Windows runners.
   - Monitor install duration and disk usage; expect 40–60% reduction.
6. **Deprecate npm**
   - After two weeks of green pipelines, remove `package-lock.json`, update onboarding docs, and archive old CI jobs.

## References
- pnpm Docs: https://pnpm.io/motivation
- Corepack Guide: https://nodejs.org/api/corepack.html
- GitHub Actions caching with pnpm: https://github.com/pnpm/action-setup
