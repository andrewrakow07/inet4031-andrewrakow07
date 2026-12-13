Control matrix

Each control has a test and the file that shows it works. Status says what is true today.

Control 1. Every change to master arrives by pull request. Test: read the ruleset, or try a direct push. Evidence: evidence/branch-protection.txt and week-8/ruleset.json. Status: in place.

Control 2. Three Deploy gate checks must pass before a merge: tofu fmt and validate, render the Prometheus chart, and security scan. Test: gh api on the master rules. Evidence: evidence/branch-protection.txt. Status: in place.

Control 3. Nobody can bypass the rules, including the owner. Test: the bypass list in the ruleset is empty. Evidence: week-8/ruleset.json. Status: in place.

Control 4. Dockerfiles are linted on every pull request. Test: a root Dockerfile turns hadolint red. Evidence: evidence/gate-runs.txt, pull request 33. Status: in place, advisory only.

Control 5. Shell scripts are linted on every pull request. Test: an unquoted variable turns shellcheck red. Evidence: evidence/gate-runs.txt, pull request 34. Status: in place, advisory only.

Control 6. The Dockerfile is scanned for security problems. Test: a root user turns trivy-scan red. Evidence: evidence/gate-runs.txt, pull request 33. Status: in place, advisory only.

Control 7. The cluster definition is scanned for missing limits and privilege escalation. Test: the security scan job runs Checkov on week-5. Evidence: evidence/gate-runs.txt. Status: in place and required.

Control 8. Speed is tested on every app change. Test: an impossible limit turns the performance smoke test red. Evidence: evidence/gate-runs.txt, pull request 35. Status: in place, advisory only because it has a paths filter.

Control 9. Mistakes are caught on my own computer before a commit. Test: a bad shell script is rejected by the hook. Evidence: evidence/pre-commit-reject.txt and evidence/pre-commit-clean.txt. Status: in place.

Control 10. The web container runs as a non-root user. Test: kubectl exec deploy/web -- id shows 10001. Evidence: the USER line in week-4/app/Dockerfile and pull request 28. Status: in place.

Control 11. Secrets stay out of git. Test: git ls-files shows no tfvars or tfstate files, only the example. Evidence: .gitignore and week-5/terraform.tfvars.example. Status: in place.

Control 12. Secret files are readable only by the owner. Test: ls -l week-5 shows mode 600 on tfvars and state. Evidence: README step 4 and the Week 8 README. Status: in place.

Control 13. Releases are versioned with annotated tags. Test: git tag -n shows v1.0.0 and v1.1.0. Evidence: evidence/release-v1.0.0.txt and evidence/release-v1.1.0.txt. Status: in place.

Control 14. Each release has a changelog entry listing merged pull requests. Test: read CHANGELOG.md. Evidence: capstone/devsecops-pm/CHANGELOG.md. Status: in place.

Control 15. A release can be rolled back in under five minutes. Test: the timed rehearsal. Evidence: evidence/rollback-rehearsal.txt. Status: in place.

Control 16. A deploy that would delete or replace anything waits for a person. Test: deploy.sh prints BLOCKED. Evidence: week-7/deploy.sh and the Week 8 README. Status: in place from Week 8.

Control 17. Only the web app and the exporter can reach the database. Test: a plain pod cannot connect on port 5432. Evidence: week-5/network.tf. Status: in place from Week 9.

Control 18. The database is backed up on a schedule and can be restored. Test: week-9/check.sh. Evidence: week-9/README.md and week-9/backup.sh. Status: in place from Week 9.
