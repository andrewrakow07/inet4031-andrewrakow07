# QA Report
Author and tester: Andrew Rakow
| ID | Test | Expected | Result |
|---|---|---|---|
| TC-01 | PR with a root Dockerfile | hadolint red | TBD |
| TC-02 | PR with an unquoted shell variable | shellcheck red | TBD |
| TC-03 | Same root Dockerfile PR | trivy-scan red | TBD |
| TC-04 | PR with an impossible k6 threshold | performance smoke test red | TBD |
| TC-05 | Bad commit, then clean run | hook rejects; run exits 0 | TBD |
| TC-06 | Rollback v1.1.0 to v1.0.0 | under 5 minutes | TBD |
Sign-off: Andrew Rakow, author and tester.
