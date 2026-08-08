# Git Workflow Architecture

## Business Requirement
Zendriix Softwares must deploy a planned product release on the **25th of every month**.

## Architecture

```text
                       feature/login
                      /             \
develop -------------+---------------+---------   |                  feature/reporting         \
   |                                             \
   +---------> release/YYYY-MM-25 ----------------+----> main ----> Tag
                       |                              vYYYY.MM.25
                       |
                       +---- stabilization fixes

main ----> hotfix/critical-fix ----> main
                    \--------------> develop
```

## Branch Governance

| Branch | Purpose | Created From | Merges Into | Protection |
|---|---|---|---|---|
| `main` | Production baseline | N/A | N/A | PR + approval + CI |
| `develop` | Next-release integration | `main` | `release/*` | PR + CI |
| `feature/*` | Feature work | `develop` | `develop` | PR + review |
| `release/*` | Monthly stabilization | `develop` | `main`, `develop` | Freeze non-release work |
| `hotfix/*` | Emergency production correction | `main` | `main`, `develop` | Expedited PR + tests |

## Release Control

Recommended operational cadence:

- 1st-19th: normal feature development.
- 20th: feature freeze for the monthly release candidate.
- 20th-24th: release validation, bug fixes, regression testing, and approvals.
- 25th: merge approved release branch to `main`, create production tag, deploy.
- 26th: verify production and close the release branch.

The exact freeze window is a recommended implementation choice; the assignment itself only
requires the release to occur on the 25th.
