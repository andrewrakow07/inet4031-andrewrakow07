QA Report

Author and tester: Andrew Rakow

Test cases, written before the work was finished

TC-01. A root Dockerfile should turn hadolint red. Passed. Red on pull request 33.
TC-02. An unquoted shell variable should turn shellcheck red. Passed. Red on pull request 34.
TC-03. The same root Dockerfile should turn trivy-scan red. Passed. Red on pull request 33.
TC-04. An impossible speed limit should turn the speed test red. Passed. Red on pull request 35.
TC-05. A bad commit should be rejected on my computer, and a clean run should exit 0. Passed. See evidence/pre-commit-reject.txt and evidence/pre-commit-clean.txt.
TC-06. Rolling back from 1.1.0 to 1.0.0 should take under 5 minutes. Passed. It took 71 seconds. See evidence/rollback-rehearsal.txt.

Success criteria
1. New checks: done. Four new checks ran on five merged pull requests.
2. Checks catch problems without locking anyone out: done. Three bad pull requests went red, good ones merged, and the three required checks are still required.
3. Local hooks: done.
4. Releases: done. Two tags, a changelog and a timed rollback.
5. Stakeholder documents: done. Roadmap, RACI chart, risk register and status report.

Rebuild
Not done. See REBUILD-GAPS.md.

Rework required
Run the rebuild on a fresh VM and fix the README steps it finds.

Sign off
Andrew Rakow, author and tester.
