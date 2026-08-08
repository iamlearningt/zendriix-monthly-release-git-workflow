# Zendriix Softwares - Monthly Release Git Workflow

## Case Study Objective
Zendriix Softwares must release its product on the **25th of every month**.  
This repository simulates a controlled Git workflow using long-lived, short-lived,
release, and emergency-fix branches.

## Recommended Branching Model

- `main` - production-ready code only.
- `develop` - integration branch for the next monthly release.
- `feature/*` - individual feature development.
- `release/YYYY-MM-25` - stabilization branch created before the monthly release.
- `hotfix/*` - urgent production fixes branched from `main`.

## Monthly Release Flow

1. Developers create `feature/*` branches from `develop`.
2. Completed features are merged into `develop` after review/testing.
3. A monthly release branch is created from `develop` several days before the 25th.
4. Only bug fixes, release notes, and stabilization changes are allowed on `release/*`.
5. On the 25th, the release branch is merged into `main`.
6. `main` is tagged with a version such as `v2026.08.25`.
7. The release branch is merged back into `develop`.
8. Emergency production defects use `hotfix/*`, then merge to both `main` and `develop`.

## Repository Contents

- `src/` - pseudo-code files representing the product.
- `docs/` - architecture and assignment solution.
- `scripts/` - shell/PowerShell commands to reproduce the workflow.
- `.github/workflows/` - sample CI/CD release workflow.
- `evidence/` - checklist for screenshots and GitHub repository URL.

## Suggested GitHub Repository Name

`zendriix-monthly-release-git-workflow`

## Submission

After pushing this repository to GitHub, paste the repository URL into:
`evidence/GITHUB_REPOSITORY_LINK.txt`
