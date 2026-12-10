# QA Report
Author and tester: Andrew Rakow
| ID | Test | Expected | Result |
|---|---|---|---|
| TC-01 | PR with a root Dockerfile | hadolint red | Pass: red on PR #33 |
| TC-02 | PR with an unquoted shell variable | shellcheck red | Pass: red on PR #34 |
| TC-03 | Same root Dockerfile PR | trivy-scan red | Pass: red on PR #33 |
| TC-04 | PR with an impossible k6 threshold | performance smoke test red | Pass: red on PR #35 |
| TC-05 | Bad commit, then clean run | hook rejects; run exits 0 | Pass: see evidence/pre-commit-reject.txt and pre-commit-clean.txt |
| TC-06 | Rollback v1.1.0 to v1.0.0 | under 5 minutes | Pass: 71 seconds, see evidence/rollback-rehearsal.txt |
Sign-off: Andrew Rakow, author and tester.
