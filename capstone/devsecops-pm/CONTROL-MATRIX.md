Control matrix

Each line is a control, how I check it, and where the proof is.

1. Every change to master goes through a pull request. Check: read the rules. Proof: evidence/branch-protection.txt.
2. Three checks must pass before a merge. Check: list the required checks. Proof: evidence/branch-protection.txt.
3. Nobody can skip the rules, including me. Check: the bypass list is empty. Proof: week-8/ruleset.json.
4. Dockerfiles are linted on every pull request. Check: a root Dockerfile turned hadolint red. Proof: evidence/gate-runs.txt, pull request 33.
5. Shell scripts are linted on every pull request. Check: an unquoted variable turned shellcheck red. Proof: evidence/gate-runs.txt, pull request 34.
6. The Dockerfile is scanned for security problems. Check: a root user turned trivy-scan red. Proof: evidence/gate-runs.txt, pull request 33.
7. The cluster setup is scanned for missing limits. Check: the security scan runs on every pull request. Proof: evidence/gate-runs.txt.
8. Speed is tested on app changes. Check: an impossible limit turned the speed test red. Proof: evidence/gate-runs.txt, pull request 35.
9. Mistakes are caught on my computer first. Check: a bad script was rejected. Proof: evidence/pre-commit-reject.txt and evidence/pre-commit-clean.txt.
10. The web app runs as a non-root user. Check: the container reports user 10001. Proof: the Dockerfile and pull request 28.
11. Secrets stay out of git. Check: only the example file is tracked. Proof: .gitignore and week-5/terraform.tfvars.example.
12. Secret files are private to me. Check: file mode 600. Proof: the Week 8 README.
13. Releases have version tags. Check: git tag shows both. Proof: evidence/release-v1.0.0.txt and evidence/release-v1.1.0.txt.
14. Each release has a changelog entry. Check: read CHANGELOG.md. Proof: capstone/devsecops-pm/CHANGELOG.md.
15. A release can be rolled back in under 5 minutes. Check: timed practice. Proof: evidence/rollback-rehearsal.txt.
16. A deploy that would delete something waits for a person. Check: the deploy script says BLOCKED. Proof: week-7/deploy.sh.
17. Only the web app and the exporter can reach the database. Check: a plain pod cannot connect. Proof: week-5/network.tf.
18. The database is backed up and can be restored. Check: the Week 9 check script. Proof: week-9/README.md.
