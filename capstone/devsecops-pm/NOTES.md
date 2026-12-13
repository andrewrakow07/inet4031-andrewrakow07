Notes

The problem
Harborlight keeps shipping bad changes, and Dana has no easy way to see what is going on. I set out to add more automatic checks, a way to go back to an older version, and plain documents she can read.

Commit messages
Plain, no prefixes.

Decisions
New checks start optional and only become required once they have proven themselves. The new security scan is Trivy, since Checkov is already required. I added a speed test for the health page because nothing was watching it.

What went wrong
The protect-master rules were missing when I started. I put them back from the file in the repo and saved before and after records.

Where things are
Proof is in capstone/devsecops-pm/evidence. Steps are in RUNBOOK.md.
