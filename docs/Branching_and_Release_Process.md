# Branching and Release Process

## Feature Development
```bash
git checkout develop
git checkout -b feature/authentication
# modify files
git add .
git commit -m "Add authentication pseudo code"
git checkout develop
git merge --no-ff feature/authentication
```

## Monthly Release
```bash
git checkout develop
git checkout -b release/2026-08-25
# stabilization fixes
git checkout main
git merge --no-ff release/2026-08-25
git tag -a v2026.08.25 -m "Monthly production release - 25 Aug 2026"
git checkout develop
git merge --no-ff release/2026-08-25
```

## Hotfix
```bash
git checkout main
git checkout -b hotfix/critical-notification-fix
# apply fix
git checkout main
git merge --no-ff hotfix/critical-notification-fix
git checkout develop
git merge --no-ff hotfix/critical-notification-fix
```
