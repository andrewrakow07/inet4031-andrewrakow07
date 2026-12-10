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

1. Sign in and clone the repo. Run gh auth login, then gh repo clone andrewrakow07/inet4031-andrewrakow07.
2. Install the tools listed in capstone/devsecops-pm/TOOL-VERSIONS.txt. This VM is arm64. Run sudo apt-get install -y shellcheck python3.14-venv. Then run python3 -m venv ~/devsecops-pm-venv and ~/devsecops-pm-venv/bin/pip install -r capstone/devsecops-pm/requirements.txt. Download the arm64 builds of hadolint, trivy and git-cliff with gh release download using the project name and an arm64 file pattern, then sudo install them into /usr/local/bin. k3s, OpenTofu, Helm and k6 are installed as in the Week 4 to 10 READMEs.
3. Turn on the local hooks with ~/devsecops-pm-venv/bin/pre-commit install.
4. Create the secrets file. Run cp week-5/terraform.tfvars.example week-5/terraform.tfvars, fill in real values, then chmod 600 week-5/terraform.tfvars.
5. Build and import both release images. Build v2 from the v1.0.0 tag with git worktree add /tmp/v1.0.0 v1.0.0 and docker build -t week-4-web:v2 /tmp/v1.0.0/week-4/app. Build v3 from master with docker build -t week-4-web:v3 week-4/app. For each of v2 and v3, run docker save week-4-web:v2 -o /tmp/web-v2.tar and sudo k3s ctr images import /tmp/web-v2.tar, then the same for v3.
6. Deploy with ./week-7/deploy.sh, then add the deploy and backup cron lines from week-7/README.md and week-9/README.md.
7. Confirm the ruleset exists with gh api repos/{owner}/{repo}/rulesets. If it is missing, recreate it with gh api --method POST repos/{owner}/{repo}/rulesets --input week-8/ruleset.json.
8. Check it works. pre-commit run --all-files should exit with 0, git tag -n should show v1.0.0 and v1.1.0, and the web Service health page should return status ok. Rollback steps are in capstone/devsecops-pm/RUNBOOK.md.
