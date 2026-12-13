Runbook

This explains how to check, operate and recover the checks and release process for statustracker. Commands are indented.

Where things live
The required checks are set by the protect-master ruleset. The file week-8/ruleset.json holds the copy in git and GitHub holds the live one.
The new checks are in .github/workflows/new-checks.yml, which has hadolint, shellcheck and trivy-scan. The performance smoke test is in .github/workflows/load-test.yml and runs smoke-test.js and health-test.js.
The local hooks are set up by .pre-commit-config.yaml, .yamllint and .shellcheckrc.
The changelog is capstone/devsecops-pm/CHANGELOG.md. To rebuild it run:
    git-cliff --config capstone/devsecops-pm/cliff.toml -o capstone/devsecops-pm/CHANGELOG.md
Evidence files are in capstone/devsecops-pm/evidence.
Commit messages are plain with no prefixes.

Check that everything is healthy
    kubectl get nodes
    kubectl get pods -n default
    curl -s http://$(kubectl get service web -o jsonpath='{.spec.clusterIP}'):8080/health
    tail -5 ~/deploy.log
    gh api repos/{owner}/{repo}/rulesets --jq '.[] | "\(.id) \(.name) \(.enforcement)"'
    gh api repos/{owner}/{repo}/rules/branches/master --jq '.[] | select(.type == "required_status_checks") | .parameters.required_status_checks[].context'
The last command must list tofu fmt and validate, render the Prometheus chart, and security scan.

Turn on the local hooks
Do this on every fresh copy of the repo, because hooks are not stored in git.
    ~/devsecops-pm-venv/bin/pre-commit install
    ~/devsecops-pm-venv/bin/pre-commit run --all-files

Remove a broken required check
Use this if a required check never reports and merging is stuck. Run it as the repo owner.
    RID=$(gh api repos/{owner}/{repo}/rulesets --jq '.[] | select(.name=="protect-master") | .id')
    gh api --method PUT repos/{owner}/{repo}/rulesets/$RID --input capstone/devsecops-pm/evidence/ruleset-before.json
That file holds the original ruleset with only the three Deploy gate jobs. After that, fix week-8/ruleset.json in a pull request so git matches GitHub. If the ruleset is missing completely, recreate it:
    gh api --method POST repos/{owner}/{repo}/rulesets --input week-8/ruleset.json
Never delete the ruleset without recreating it and never add a bypass.

Make a new check required
Only do this after the check has run on at least three real pull requests and is green on clean code. Confirm its name with gh pr checks and a pull request number. Add the name to week-8/ruleset.json and send it:
    gh api --method PUT repos/{owner}/{repo}/rulesets/$RID --input week-8/ruleset.json
A check with a paths filter must never be required, because it will not run on every pull request.

Cut a release
    docker build -t week-4-web:vN week-4/app
    docker save week-4-web:vN -o /tmp/web.tar
    sudo k3s ctr images import /tmp/web.tar
    sudo k3s crictl images | grep week-4-web
Point week-5/web.tf at the new version on a branch. Run tofu plan in week-5 and check it says 1 to change and 0 to destroy. Open a pull request and merge it when the required checks pass. Then switch back to master and pull. Wait for deploy.sh to run, or run it by hand. Check the health page, then tag and push:
    git tag -a vX.Y.Z -m "Release X.Y.Z"
    git push origin vX.Y.Z
Never overwrite a version that is running, and keep the old version imported.

Roll back a release
A rollback goes through a pull request, because the ruleset allows nothing else. The old version must still be in k3s.
    git switch master
    git pull
    git switch -c rollback-to-vOLD
    sed -i 's#week-4-web:vNEW#week-4-web:vOLD#' week-5/web.tf
    git commit -am "Roll back web image to vOLD"
    git push -u origin rollback-to-vOLD
    gh pr create --title "Roll back web image to vOLD" --body "Rollback."
Merge when the required checks pass, then run deploy.sh until the deployment shows the old version, and check the health page. I rehearsed this on December 10, 2026 from 1.1.0 to 1.0.0 and it took 71 seconds. See evidence/rollback-rehearsal.txt. An image rollback does not touch the database.

Things to know
deploy.sh skips a deploy while the folder is on a branch other than master, so run git switch master and git pull after every merge.
deploy.sh stops with BLOCKED if a plan would delete or replace anything. Read the plan with tofu plan in week-5 before approving it.
The shellcheck rules SC2016 and SC2012 are turned off in .shellcheckrc on purpose. The variables must expand inside the database pod, and ls with the time option picks the newest backup.
The protect-master ruleset was missing on December 10, 2026 and was recreated from week-8/ruleset.json.

Collect fresh evidence
Run ./capstone/devsecops-pm/collect-evidence.sh from the repo folder. It only reads. It saves tool versions, the ruleset, the required checks, the tags, the check results for the recorded pull requests, the hook run, the cluster state and the health page into a new dated folder under capstone/devsecops-pm/evidence.
