# Runbook

How to operate, check and recover the gated pipeline and release process for statustracker.

## Where things live
- Required checks: protect-master ruleset, file week-8/ruleset.json (GitHub holds the live copy)
- New checks: .github/workflows/new-checks.yml (hadolint, shellcheck, trivy-scan) and .github/workflows/load-test.yml (performance smoke test, runs smoke-test.js and health-test.js)
- Local hooks: .pre-commit-config.yaml, .yamllint, .shellcheckrc
- Changelog: capstone/devsecops-pm/CHANGELOG.md, regenerate with: git-cliff --config capstone/devsecops-pm/cliff.toml -o capstone/devsecops-pm/CHANGELOG.md
- Evidence: capstone/devsecops-pm/evidence/
- Commit messages: plain, no prefixes. The changelog lists commit and pull request titles.

## Check that everything is healthy
    kubectl get nodes
    kubectl get pods -n default
    curl -s http://$(kubectl get service web -o jsonpath='{.spec.clusterIP}'):8080/health
    tail -5 ~/deploy.log
    gh api repos/{owner}/{repo}/rulesets --jq '.[] | "\(.id) \(.name) \(.enforcement)"'
    gh api repos/{owner}/{repo}/rules/branches/master --jq '.[] | select(.type == "required_status_checks") | .parameters.required_status_checks[].context'
The last command must list: tofu fmt and validate, render the Prometheus chart, security scan.

## Turn on local hooks (every fresh clone)
    ~/devsecops-pm-venv/bin/pre-commit install
    ~/devsecops-pm-venv/bin/pre-commit run --all-files

## Remove or undo a broken required check
Use this if a required check never reports and merging is stuck. Run it from the repo folder, as the repo owner.
    RID=$(gh api repos/{owner}/{repo}/rulesets --jq '.[] | select(.name=="protect-master") | .id')
    gh api --method PUT repos/{owner}/{repo}/rulesets/$RID --input capstone/devsecops-pm/evidence/ruleset-before.json
That file holds the original ruleset with only the three Deploy gate jobs. Then fix week-8/ruleset.json through a pull request so git matches GitHub. If the ruleset is missing entirely, recreate it:
    gh api --method POST repos/{owner}/{repo}/rulesets --input week-8/ruleset.json
Never delete the ruleset without recreating it, and never add a bypass.

## Promote a new check to required
Only after it reports on at least three real pull requests and is green on clean code. Check the name with gh pr checks <number>, add the job name to week-8/ruleset.json, then send it with gh api --method PUT repos/{owner}/{repo}/rulesets/$RID --input week-8/ruleset.json. Checks with a paths filter must never be required.

## Cut a release
    docker build -t week-4-web:vN week-4/app
    docker save week-4-web:vN -o /tmp/web.tar && sudo k3s ctr images import /tmp/web.tar && rm /tmp/web.tar
    sudo k3s crictl images | grep week-4-web
Point week-5/web.tf at week-4-web:vN on a branch, run (cd week-5 && tofu plan) and confirm 1 to change and 0 to destroy, open a pull request, merge when the required checks pass, then git switch master && git pull. Wait for ./week-7/deploy.sh (cron, or run it by hand). Verify, then tag and push:
    git tag -a vX.Y.Z -m "Release X.Y.Z: web image week-4-web:vN"
    git push origin vX.Y.Z
Never overwrite a tag that is running, and keep the old image imported.

## Roll back a release
Rollback goes through a pull request, because the ruleset allows nothing else. The old image must still be in k3s (sudo k3s crictl images | grep week-4-web).
    git switch master && git pull
    git switch -c rollback-to-vOLD
    sed -i 's#week-4-web:vNEW#week-4-web:vOLD#' week-5/web.tf
    git commit -am "Roll back web image to vOLD"
    git push -u origin rollback-to-vOLD
    gh pr create --title "Roll back web image to vOLD" --body "Rollback."
Merge when the required checks pass, then run ./week-7/deploy.sh until the deployment shows the old image, and check /health. Rehearsed on December 10, 2026: v1.1.0 to v1.0.0 took 71 seconds (evidence/rollback-rehearsal.txt). An image rollback does not change the database.

## Known behavior
- deploy.sh skips deploying while the folder is on a branch other than master. After each merge run git switch master && git pull.
- deploy.sh stops with BLOCKED if a plan would delete or replace anything. Read it with (cd week-5 && tofu plan) before approving.
- shellcheck rules SC2016 and SC2012 are disabled in .shellcheckrc on purpose (variables expand inside the db pod, and ls -1t picks the newest backup).
- The protect-master ruleset was found missing on December 10, 2026 and was recreated from week-8/ruleset.json.
