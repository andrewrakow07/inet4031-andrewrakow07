Notes

The problem
Harborlight wants fewer bad changes reaching production, and Dana cannot tell what has shipped, who owns it, or what could go wrong. Before this project only three checks guarded master and releases were whatever happened to be on master. Done means four more automatic checks, hooks on my own computer, two tagged releases with a tested rollback, and plain planning documents.

Commit messages
Plain messages with no prefixes. The changelog lists commit and pull request titles.

Decisions
New checks start as optional and only become required after they have run on real pull requests. The new security scan is Trivy, because Checkov is already required. The new speed test covers the health page, which the old test did not.

Why I changed the k6 test
The old smoke test only covers the home page, so the health page had no speed limit. The health page is what the probes and the rollback test depend on. The new test fails if most requests to it take longer than 200 milliseconds or if any request fails.

What went wrong
The protect-master rules were missing when I started. I recreated them from week-8/ruleset.json and saved the before and after in the evidence folder.

Commands that worked
The saved output is in capstone/devsecops-pm/evidence and the steps are in RUNBOOK.md.
