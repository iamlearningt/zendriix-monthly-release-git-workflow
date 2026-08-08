# Case Study Solution - Git Workflow

## Problem Statement
The organization has difficulty controlling product releases and requires a release on the
25th of every month.

## Proposed Solution
Use a GitFlow-style monthly release model with protected `main` and `develop` branches,
short-lived `feature/*` branches, monthly `release/*` branches, and `hotfix/*` branches.

## Why This Model Fits the Requirement
The `release/*` branch separates stabilization from active development. This lets the team
continue preparing future work in `develop` while the monthly release candidate is tested
and corrected before the 25th.

## Simulated Scenario
1. Start from `main`.
2. Create `develop`.
3. Create feature branches for authentication and reporting.
4. Merge completed feature work into `develop`.
5. Create `release/2026-08-25`.
6. Apply a release stabilization change.
7. Merge the release branch into `main`.
8. Tag the production commit `v2026.08.25`.
9. Merge release changes back into `develop`.
10. Demonstrate an optional `hotfix/critical-notification-fix` path.

## GitHub Submission
Push all branches and tags to GitHub and provide the repository URL in the assignment.
