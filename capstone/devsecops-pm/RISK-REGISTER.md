Risk register

Each score is likelihood times impact, both rated from 1 to 5.

Risk 1. A new required check never reports and nobody can merge. Likelihood 4, impact 5, score 20. Owner: Sam. Plan: add new checks as optional first, confirm they report on real pull requests, and keep a written way to remove a required check in the runbook.

Risk 2. There is not enough time before the December 13 deadline. Likelihood 5, impact 4, score 20. Owner: Andrew. Plan: follow the short plan, save evidence first, and commit every evening.

Risk 3. The rebuild fails because the secrets example file is missing. Likelihood 4, impact 4, score 16. Owner: Andrew. Plan: the file is restored and the rebuild will test it.

Risk 4. The old version is missing on a new machine, so a rollback has nothing to go back to. Likelihood 4, impact 4, score 16. Owner: Andrew. Plan: build and import both versions before any rollback test.

Risk 5. The protection rules are switched off without anyone noticing. Likelihood 3, impact 5, score 15. Owner: Elena. Plan: keep the rules file in git and record the required checks before and after.

Risk 6. Version tags are created but never pushed. Likelihood 3, impact 4, score 12. Owner: Andrew. Plan: push tags on purpose and check them with git ls-remote.

Risk 7. The local hooks are not installed on a fresh copy. Likelihood 4, impact 3, score 12. Owner: Andrew. Plan: the install step is in the README.

Risk 8. A check shows red on clean code and people learn to ignore it. Likelihood 3, impact 4, score 12. Owner: Marcus. Plan: tune false alarms with written reasons, as was done for shellcheck.

Risk 9. A hand change to the cluster is undone by the next deploy. Likelihood 3, impact 3, score 9. Owner: Sam. Plan: make every lasting change through OpenTofu and a pull request.

Risk 10. The evidence cannot be reproduced or contains made up output. Likelihood 2, impact 5, score 10. Owner: Elena. Plan: evidence files hold real command output only.
