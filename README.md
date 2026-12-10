# Week 6, GitHub Actions and Observability

## What this does
- A GitHub Actions workflow (`.github/workflows/opentofu-checks.yml`) that runs `tofu fmt -check`, `tofu init`, and `tofu validate` on every pull request that changes `week-5/`.
- Prometheus on the local k3s cluster, installed with Helm from the `prometheus` chart, plus `pq.sh`, a small script that asks it questions.

## Requirements
- Helm
- The Week 5 stack running on k3s
- `gh` signed in with the `workflow` scope, to push workflow files

## Install Prometheus
```
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install prometheus prometheus-community/prometheus \
  --version 29.35.0 \
  --namespace monitoring \
  --create-namespace \
  --values week-6/prometheus-values.yaml
```

## Ask it a question
```
kubectl port-forward --namespace monitoring service/prometheus-server 9090:80
./week-6/pq.sh 'up'
```
Run the port-forward in its own terminal and the script in another.

## Remove it
```
helm uninstall prometheus --namespace monitoring
```

## Known limitation
Prometheus keeps its data on temporary storage, so restarting its pod erases the history. It has no login, which is why the port-forward listens only on the VM's loopback address.

## How to run this
1. Sign in and clone: gh auth login, then gh repo clone andrewrakow07/inet4031-andrewrakow07
2. Install the tools listed in capstone/devsecops-pm/TOOL-VERSIONS.txt. This VM is arm64: sudo apt-get install -y shellcheck python3.14-venv, then python3 -m venv ~/devsecops-pm-venv and ~/devsecops-pm-venv/bin/pip install -r capstone/devsecops-pm/requirements.txt. Download the arm64 builds of hadolint, trivy and git-cliff with gh release download --repo <owner/project> --pattern '<arm64 file>' and sudo install them into /usr/local/bin. k6, k3s, OpenTofu and Helm are installed as in the Week 4 to 10 READMEs.
3. Turn on the local hooks: ~/devsecops-pm-venv/bin/pre-commit install
4. Create the secrets file: cp week-5/terraform.tfvars.example week-5/terraform.tfvars, fill in real values, chmod 600 week-5/terraform.tfvars
5. Build and import both release images. v2 is built from the v1.0.0 tag and v3 from master:
   git worktree add /tmp/v1.0.0 v1.0.0 && docker build -t week-4-web:v2 /tmp/v1.0.0/week-4/app
   docker build -t week-4-web:v3 week-4/app
   for t in v2 v3; do docker save week-4-web:$t -o /tmp/web-$t.tar && sudo k3s ctr images import /tmp/web-$t.tar; done
6. Deploy: ./week-7/deploy.sh, then add the deploy and backup cron lines from week-7/README.md and week-9/README.md.
7. Confirm the ruleset exists: gh api repos/{owner}/{repo}/rulesets. If it is missing, recreate it: gh api --method POST repos/{owner}/{repo}/rulesets --input week-8/ruleset.json
8. Proof of life: pre-commit run --all-files exits 0, git tag -n shows v1.0.0 and v1.1.0, and curl on the web Service /health returns {"status":"ok"}. Rollback steps are in capstone/devsecops-pm/RUNBOOK.md.
