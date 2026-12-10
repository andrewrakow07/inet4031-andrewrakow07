# Architecture

## The problem in my own words
Harborlight Logistics runs statustracker, an incident tracker for its support desk. The CTO, Marcus Reyes, wants fewer bad changes reaching production. The Director of Operations, Dana Okafor, is not technical and cannot see what shipped, who owns it, or what could go wrong. The platform lead, Sam Whitfield, needs merging to keep working, and the compliance officer, Elena Brandt, wants a record of who approved each change. Done means automatic checks on every change, local hooks, two tagged releases with a rollback under five minutes, and plain-language planning documents, all proven by evidence files and rebuildable from the README.

## Diagram
```mermaid
flowchart TB
  subgraph VM["Local VM (Ubuntu in VirtualBox)"]
    HOOKS["pre-commit hooks: shellcheck, yamllint, hadolint"]
    DEPLOY["deploy.sh, cron every 2 minutes"]
    TOFU["OpenTofu, week-5"]
    subgraph K3S["k3s cluster"]
      WEB["web, Flask, image v2 or v3"]
      DB["db, PostgreSQL"]
      EXP["db-exporter"]
      PROM["Prometheus"]
    end
  end
  subgraph GH["GitHub"]
    PR["Pull request"]
    RUL["protect-master ruleset"]
    subgraph RUN["GitHub runners"]
      GATE["Deploy gate: tofu fmt and validate, render the Prometheus chart, security scan"]
      NEW["New checks: hadolint, shellcheck, trivy-scan"]
      PERF["Performance smoke test: k6 smoke-test and health-test"]
    end
    TAGS["Tags v1.0.0 and v1.1.0"]
  end
  HOOKS --> PR
  PR --> GATE
  PR --> NEW
  PR --> PERF
  GATE --> RUL
  RUL -->|"merge to master"| DEPLOY
  DEPLOY --> TOFU
  TOFU --> WEB
  WEB --> DB
  EXP --> DB
  PROM --> WEB
  RUL --> TAGS
```

## Release flow
```mermaid
flowchart LR
  A["Build image vN"] --> B["Import into k3s"]
  B --> C["Point web.tf at vN, open PR"]
  C --> D["Required checks pass"]
  D --> E["Merge to master"]
  E --> F["deploy.sh applies the plan"]
  F --> G["Check /health"]
  G --> H["Tag and push vX.Y.Z"]
  H -. "rollback: new PR points web.tf at the old tag" .-> C
```

## What we changed and why
| Change | Problem it serves | Evidence |
|---|---|---|
| new-checks.yml: hadolint, shellcheck, trivy-scan | Only three checks guarded master (Marcus) | evidence/gate-runs.txt |
| week-10/health-test.js added to load-test.yml | /health, used by probes and the rollback proof, had no speed threshold | PR #30 and PR #35 in evidence/gate-runs.txt |
| .shellcheckrc and a non-root USER in week-4/app/Dockerfile | Checks were red on clean code: two intentional shell patterns and a real missing user | PR #27 and PR #28 in evidence/gate-runs.txt |
| .pre-commit-config.yaml, .yamllint | Catch mistakes on the developer's machine | evidence/pre-commit-reject.txt, evidence/pre-commit-clean.txt |
| protect-master ruleset recreated | The ruleset was missing at the start; Sam requires protection to work | evidence/branch-protection.txt |
| Tags v1.0.0 (image v2) and v1.1.0 (image v3) with CHANGELOG.md | Releases were whatever is on master (Marcus) | evidence/release-v1.0.0.txt, evidence/release-v1.1.0.txt |
| Timed rollback, 71 seconds | No tested way to go back | evidence/rollback-rehearsal.txt |
| ROADMAP, RACI, RISK-REGISTER, STATUS-REPORT | Dana could not see progress, owners or risks; Elena wants an audit trail | the four files in capstone/devsecops-pm/ |
