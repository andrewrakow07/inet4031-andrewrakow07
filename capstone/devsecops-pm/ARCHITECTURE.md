Architecture

The problem
Harborlight Logistics runs statustracker, an incident tracker for its support desk. The CTO, Marcus Reyes, wants fewer bad changes reaching production. The Director of Operations, Dana Okafor, is not technical and cannot see what shipped, who owns it, or what could go wrong. The platform lead, Sam Whitfield, needs merging to keep working, and the compliance officer, Elena Brandt, wants a record of who approved each change. Done means automatic checks on every change, local hooks, two tagged releases with a rollback under five minutes, and plain planning documents, all proven by evidence files and possible to rebuild from the README.

Diagram

~~~mermaid
flowchart TB
  subgraph VM[Local VM]
    HOOKS[Local hooks]
    DEPLOY[deploy script run by cron]
    TOFU[OpenTofu]
    subgraph K3S[k3s cluster]
      WEB[web app]
      DB[database]
      EXP[db exporter]
      PROM[Prometheus]
    end
  end
  subgraph GH[GitHub]
    PR[Pull request]
    RULES[protect master rules]
    subgraph RUN[GitHub runners]
      GATE[Deploy gate checks]
      NEW[hadolint shellcheck trivy scan]
      PERF[performance smoke test]
    end
    TAGS[Release tags]
  end
  HOOKS --> PR
  PR --> GATE
  PR --> NEW
  PR --> PERF
  GATE --> RULES
  NEW --> RULES
  PERF --> RULES
  RULES --> DEPLOY
  DEPLOY --> TOFU
  TOFU --> WEB
  WEB --> DB
  EXP --> DB
  PROM --> WEB
  RULES --> TAGS
  TAGS -. rollback by new pull request .-> PR
~~~

How a release flows
I build the new image and import it into k3s. I point web.tf at it and open a pull request. The required checks run, I merge, and the deploy script applies the change. I check the health page, then tag the release. A rollback is the same path with web.tf pointed back at the older image.

What we changed and why
New checks in new-checks.yml, because only three checks guarded master. Evidence: evidence/gate-runs.txt.
A health page speed test in load-test.yml, because the health page had no speed limit. Evidence: pull requests 30 and 35 in evidence/gate-runs.txt.
A shellcheck settings file and a non-root user in the Dockerfile, because the new checks were red on clean code. Evidence: pull requests 27 and 28 in evidence/gate-runs.txt.
Local hooks, so mistakes are caught on my own computer. Evidence: evidence/pre-commit-reject.txt and evidence/pre-commit-clean.txt.
The protect-master rules were recreated, because they were missing and Sam needs protection to work. Evidence: evidence/branch-protection.txt.
Tags v1.0.0 and v1.1.0 with a changelog, because releases used to be whatever was on master. Evidence: evidence/release-v1.0.0.txt and evidence/release-v1.1.0.txt.
A timed rollback of 71 seconds, because there was no tested way to go back. Evidence: evidence/rollback-rehearsal.txt.
A roadmap, RACI chart, risk register and status report, because Dana could not see progress, owners or risks. Evidence: the four files in capstone/devsecops-pm.
