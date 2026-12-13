Risk register

Score is likelihood times impact, each from 1 to 5. The after scores are my own judgment as of December 13.

1. A new required check never reports and nobody can merge. Owner: Sam. Before 4 x 5 = 20. After 2 x 5 = 10. I added checks as optional first and wrote down how to remove one.

2. Not enough time before the deadline. Owner: Andrew. Before 5 x 4 = 20. After 3 x 4 = 12. The build was done early. The rebuild and demo are the open part.

3. The rebuild fails because the secrets example file is missing. Owner: Andrew. Before 4 x 4 = 16. After 2 x 4 = 8. I restored the file.

4. The old version is missing on a new machine, so a rollback has nothing to go back to. Owner: Andrew. Before 4 x 4 = 16. After 2 x 4 = 8. The README builds both versions.

5. The protection rules get switched off without anyone noticing. Owner: Elena. Before 3 x 5 = 15. After 2 x 5 = 10. I restored them and added a check to the runbook.

6. Version tags are made but never pushed. Owner: Andrew. Before 3 x 4 = 12. After 1 x 4 = 4. Both tags are on GitHub.

7. Local hooks are not installed on a fresh copy. Owner: Andrew. Before 4 x 3 = 12. After 2 x 3 = 6. The install step is in the README.

8. A check is red on clean code and people learn to ignore it. Owner: Marcus. Before 3 x 4 = 12. After 2 x 4 = 8. I fixed the real problem and tuned the false alarms.

9. A hand change to the cluster gets undone by the next deploy. Owner: Sam. Before 3 x 3 = 9. After 2 x 3 = 6. Every change goes through a pull request.

10. The evidence cannot be reproduced. Owner: Elena. Before 2 x 5 = 10. After 1 x 5 = 5. Evidence is real output, and a script collects it again.
