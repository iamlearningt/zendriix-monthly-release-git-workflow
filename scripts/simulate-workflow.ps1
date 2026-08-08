$ErrorActionPreference = "Stop"

git init
git config user.name "Assignment User"
git config user.email "assignment@example.com"

git add .
git commit -m "Initial project baseline"
git branch -M main

git checkout -b develop

git checkout -b feature/authentication
Add-Content src/authentication.pseudo "# Feature implemented"
git add src/authentication.pseudo
git commit -m "Implement authentication feature"
git checkout develop
git merge --no-ff feature/authentication -m "Merge authentication feature"

git checkout -b feature/reporting
Add-Content src/reporting.pseudo "# Feature implemented"
git add src/reporting.pseudo
git commit -m "Implement reporting feature"
git checkout develop
git merge --no-ff feature/reporting -m "Merge reporting feature"

git checkout -b release/2026-08-25
"Release candidate validated for 25-Aug-2026" | Set-Content RELEASE_STATUS.txt
git add RELEASE_STATUS.txt
git commit -m "Stabilize August monthly release"

git checkout main
git merge --no-ff release/2026-08-25 -m "Release 2026-08-25"
git tag -a v2026.08.25 -m "Monthly production release - 25 Aug 2026"

git checkout develop
git merge --no-ff release/2026-08-25 -m "Merge release back to develop"

Write-Host "Simulation complete."
git log --graph --oneline --decorate --all
