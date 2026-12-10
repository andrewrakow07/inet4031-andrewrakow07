#!/usr/bin/env bash
# Collects read-only evidence for the DevSecOps capstone into a dated folder.
# Usage: ./capstone/devsecops-pm/collect-evidence.sh
set -u

REPO_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$REPO_DIR" || exit 1
export KUBECONFIG="${KUBECONFIG:-$HOME/.kube/config}"

STAMP="$(date +%Y%m%d-%H%M%S)"
OUT="capstone/devsecops-pm/evidence/collected-$STAMP"
mkdir -p "$OUT"

run() {
  name="$1"
  shift
  {
    echo "Command: $*"
    echo "Time: $(date)"
    echo
    "$@" 2>&1
    rc=$?
    echo
    echo "Exit code: $rc"
  } > "$OUT/$name.txt"
  echo "saved $OUT/$name.txt"
}

run tool-versions bash -c 'git --version; gh --version | head -1; "$HOME/devsecops-pm-venv/bin/pre-commit" --version; shellcheck --version | head -2; hadolint --version; trivy --version | head -1; k6 version; git-cliff --version; tofu version | head -1'
run rulesets gh api 'repos/{owner}/{repo}/rulesets'
run required-checks bash -c 'gh api repos/{owner}/{repo}/rules/branches/master --jq ".[] | select(.type == \"required_status_checks\") | .parameters.required_status_checks[].context"'
run local-tags git tag -n
run remote-tags git ls-remote --tags origin
for n in 27 28 29 30 32 33 34 35; do
  run "pr-$n-checks" gh pr checks "$n"
done
run pre-commit-all "$HOME/devsecops-pm-venv/bin/pre-commit" run --all-files
run cluster-pods kubectl get pods -n default -o wide
run web-image kubectl get deploy web -o "jsonpath={.spec.template.spec.containers[0].image}"
run health bash -c 'curl -s "http://$(kubectl get service web -o jsonpath="{.spec.clusterIP}"):8080/health"'
run deploy-log tail -5 "$HOME/deploy.log"
run cron-lines crontab -l

echo "Done. Evidence saved in $OUT"
