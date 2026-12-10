# Risk Register

Score = likelihood (1-5) x impact (1-5).

| # | Risk | L | I | Score | Owner | Mitigation |
|---|---|---|---|---|---|---|
| R1 | A new required check never reports and nobody can merge | 4 | 5 | 20 | Sam Whitfield | Add checks as non-required first, confirm on real PRs, keep a written removal command in the runbook |
| R2 | Not enough time before the Dec 13 deadline | 5 | 4 | 20 | Andrew | Follow the compressed plan, protect evidence files first, commit every evening |
| R3 | Rebuild fails because the tfvars example file is missing | 4 | 4 | 16 | Andrew | Restore the example file and test it in the rebuild |
| R4 | Old release image missing on a new machine, so rollback has nothing to go back to | 4 | 4 | 16 | Andrew | Build and import both image tags before the rollback test |
| R5 | Release tags created but never pushed | 3 | 4 | 12 | Andrew | Push tags explicitly and check with git ls-remote --tags |
| R6 | Local hooks not installed on a fresh clone | 4 | 3 | 12 | Andrew | pre-commit install is in the README run section |
| R7 | A check is red on clean code and trains people to ignore it | 3 | 4 | 12 | Marcus Reyes | Tune false alarms with documented exceptions, as done for shellcheck |
| R8 | A hand change to the cluster is silently undone by the next deploy | 3 | 3 | 9 | Sam Whitfield | All lasting changes go through OpenTofu and pull requests |
| R9 | The protection rules are removed without anyone noticing | 3 | 5 | 15 | Elena Brandt | Keep the ruleset file in git and record the required checks before and after |
| R10 | Evidence cannot be reproduced or contains invented output | 2 | 5 | 10 | Elena Brandt | Evidence files hold real command output only |
