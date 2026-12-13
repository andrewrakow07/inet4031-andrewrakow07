Risk register

Each score is likelihood times impact, both rated from 1 to 5. Every risk shows its score before I acted and after. The after scores are my own judgment as of December 13, 2026.

Risk 1. A new required check never reports and nobody can merge. Owner: Sam.
Before: likelihood 4, impact 5, score 20.
What I did: added every new check as optional, proved it reported on real pull requests, and wrote a removal command in the runbook.
After: likelihood 2, impact 5, score 10.

Risk 2. There is not enough time before the December 13 deadline. Owner: Andrew.
Before: likelihood 5, impact 4, score 20.
What I did: followed a short plan, saved evidence first, and merged the build work on December 9.
After: likelihood 3, impact 4, score 12. The rebuild, recording and submission are still open.

Risk 3. The rebuild fails because the secrets example file is missing. Owner: Andrew.
Before: likelihood 4, impact 4, score 16.
What I did: restored week-5/terraform.tfvars.example.
After: likelihood 2, impact 4, score 8, until the rebuild proves it.

Risk 4. The old version is missing on a new machine, so a rollback has nothing to go back to. Owner: Andrew.
Before: likelihood 4, impact 4, score 16.
What I did: the README now builds and imports both release images.
After: likelihood 2, impact 4, score 8.

Risk 5. The protection rules are switched off without anyone noticing. Owner: Elena.
Before: likelihood 3, impact 5, score 15.
What I did: recreated the ruleset, saved before and after, and added a check command to the runbook and the evidence script.
After: likelihood 2, impact 5, score 10.

Risk 6. Version tags are created but never pushed. Owner: Andrew.
Before: likelihood 3, impact 4, score 12.
What I did: pushed both tags and checked them with git ls-remote.
After: likelihood 1, impact 4, score 4.

Risk 7. The local hooks are not installed on a fresh copy. Owner: Andrew.
Before: likelihood 4, impact 3, score 12.
What I did: put the install step in the README and the runbook.
After: likelihood 2, impact 3, score 6.

Risk 8. A check shows red on clean code and people learn to ignore it. Owner: Marcus.
Before: likelihood 3, impact 4, score 12.
What I did: fixed the real finding and turned off two shellcheck rules with written reasons.
After: likelihood 2, impact 4, score 8.

Risk 9. A hand change to the cluster is undone by the next deploy. Owner: Sam.
Before: likelihood 3, impact 3, score 9.
What I did: made every cluster change go through OpenTofu and a pull request.
After: likelihood 2, impact 3, score 6.

Risk 10. The evidence cannot be reproduced or contains made up output. Owner: Elena.
Before: likelihood 2, impact 5, score 10.
What I did: saved only real command output and added a script that collects it again.
After: likelihood 1, impact 5, score 5.
