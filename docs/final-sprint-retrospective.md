Final Sprint Retrospective

Sprint Goals
Checks on every pull request, local hooks, two tagged releases with a timed rollback, and planning documents for Dana.

What Went Well
Four new checks reported on real pull requests and three bad pull requests went red. The rollback took 71 seconds against a limit of 5 minutes. Adding checks as optional meant they never blocked a merge.

What Could Improve
I started the capstone late, so the work was squeezed into a few days. I should have checked at the start of the semester that the protection rules still existed.

Process Change
Check the protection rules and the environment before planning, and commit evidence on the same day it is produced.

Blockers
The protect-master rules were missing and had to be recreated. Several tools had no build for this arm64 VM, so I downloaded the arm64 versions. The Python venv package was missing and had to be installed first. Still ahead are the fresh VM rebuild and the recorded demo.

Metrics Achieved
Four new checks. Five merged pull requests with all checks recorded: 27, 28, 29, 30 and 32. Three bad pull requests that went red: 33, 34 and 35. Two annotated tags. A rollback in 71 seconds.

Team Communication
This is a solo project. Questions about what to submit went to the TA and professor by email.

Decisions Made
See capstone/devsecops-pm/ADR.md.

Team Contributions
All work was done by Andrew Rakow.

Individual Reflection
The most useful lesson was that a check which is red on clean code is a problem with the check, not the code. My first shellcheck and Trivy runs failed on my own files, and I had to decide which findings were real and which were on purpose before I could trust or promote anything. The second lesson was that protection settings live outside git. The rules I assumed were protecting master were gone, and only a saved before and after shows what was really in place. Next time I would record the protection state first and save evidence from the first day.
