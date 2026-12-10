QA Report

Author and tester: Andrew Rakow
Date: December 10, 2026

Test cases, written before the work was finished

TC-01. A pull request with a Dockerfile that runs as root should turn hadolint red. Result: passed. It went red on pull request 33.

TC-02. A pull request with an unquoted shell variable should turn shellcheck red. Result: passed. It went red on pull request 34.

TC-03. The same root Dockerfile should turn trivy-scan red. Result: passed. It went red on pull request 33.

TC-04. A pull request with an impossible speed limit should turn the performance smoke test red. Result: passed. It went red on pull request 35.

TC-05. A bad commit should be rejected on my computer, and a clean run should exit with 0. Result: passed. See evidence/pre-commit-reject.txt and evidence/pre-commit-clean.txt.

TC-06. Rolling back from version 1.1.0 to 1.0.0 should take under 5 minutes. Result: passed. It took 71 seconds. See evidence/rollback-rehearsal.txt.

Success criteria verification
Criterion 1, new checks: done. Four new checks reported on five merged pull requests. See evidence/gate-runs.txt.
Criterion 2, checks catch problems without locking anyone out: done. Three bad pull requests went red and good ones merged. The three required checks are still required. No new check has been made required yet, on purpose. See evidence/branch-protection.txt.
Criterion 3, local hooks: done.
Criterion 4, releases: done. Tags v1.0.0 and v1.1.0 are pushed, the changelog exists, and the rollback is timed.
Criterion 5, stakeholder documents: done. Roadmap, RACI chart, risk register and status report are written.

Rebuild verification
Not done yet. The rebuild on a fresh VM is planned for December 11 and 12.

Deliverables verification
Everything in capstone/devsecops-pm and docs is committed except the rebuild gap log and the recorded demo.

Rework required
Fill in the rebuild results and the gap log after the fresh VM test.

Sign off
Andrew Rakow, author and tester.
