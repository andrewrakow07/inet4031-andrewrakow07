Runbook

How I check, run and recover the checks and releases for statustracker.

Where things are

Required checks: the protect-master ruleset. week-8/ruleset.json is the copy in git.
New checks: .github/workflows/new-checks.yml and .github/workflows/load-test.yml.
Local hooks: .pre-commit-config.yaml, .yamllint and .shellcheckrc.
Changelog: capstone/devsecops-pm/CHANGELOG.md. Rebuild it with:
    git-cliff --config capstone/devsecops-pm/cliff.toml -o capstone/devsecops-pm/CHANGELOG.md
Evidence: capstone/devsecops-pm/evidence.

Check that things are healthy
    kubectl get pods -n default
    curl -s http://$(kubectl get service web -o jsonpath='{.spec.clusterIP}'):8080/health
    gh api repos/{owner}/{repo}/rulesets --jq '.[] | "\(.id) \(.name) \(.enforcement)"'
The ruleset must exist and require three checks: tofu fmt and validate, render the Prometheus chart, and security scan.

Turn on the local hooks
Do this on every fresh copy, because hooks are not stored in git.
    ~/devsecops-pm-venv/bin/pre-commit install

Remove a broken required check
- If a required check never reports and merging is stuck, put the original rules back as the repo owner:
    RID=$(gh api repos/{owner}/{repo}/rulesets --jq '.[] | select(.name=="protect-master") | .id')
    gh api --method PUT repos/{owner}/{repo}/rulesets/$RID --input capstone/devsecops-pm/evidence/ruleset-before.json
Then fix week-8/ruleset.json in a pull request so git matches GitHub. If the ruleset is gone completely, recreate it:
    gh api --method POST repos/{owner}/{repo}/rulesets --input week-8/ruleset.json
Never add a bypass.

Make a new check required
- Only after it has run on at least three real pull requests and is green on clean code. Add its name to week-8/ruleset.json and send it with the same PUT command, using week-8/ruleset.json as the input. Never require a check that has a paths filter.

Cut a release
- Build the new image and import it into k3s:
    docker build -t week-4-web:vN week-4/app
    docker save week-4-web:vN -o /tmp/web.tar
    sudo k3s ctr images import /tmp/web.tar
- Point week-5/web.tf at it on a branch, open a pull request, and merge when the required checks pass. Pull master, let the deploy script run, check the health page, then tag it:
    git tag -a vX.Y.Z -m "Release X.Y.Z"
    git push origin vX.Y.Z
Keep the old image imported.

Roll back a release
- A rollback goes through a pull request. The old image must still be in k3s.
    git switch -c rollback-to-vOLD
    sed -i 's#week-4-web:vNEW#week-4-web:vOLD#' week-5/web.tf
    git commit -am "Roll back web image to vOLD"
    git push -u origin rollback-to-vOLD
    gh pr create --title "Roll back web image to vOLD" --body "Rollback."
Merge when the checks pass, run the deploy script, and check the health page. I practiced this on December 10, 2026 from 1.1.0 to 1.0.0 and it took 71 seconds. See evidence/rollback-rehearsal.txt.

Collect fresh evidence
    ./capstone/devsecops-pm/collect-evidence.sh
It only reads, and saves results into a new dated folder in the evidence folder.

Good to know
- The deploy script skips while the folder is on a branch other than master, so switch back after every merge.
- The deploy script stops with BLOCKED if a plan would delete something. Read the plan before approving it.
- The protection rules were missing on December 10, 2026 and I recreated them from week-8/ruleset.json.
