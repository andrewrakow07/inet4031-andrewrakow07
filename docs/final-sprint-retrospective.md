Final Sprint Retrospective

Sprint Goals
Checks on every pull request, local hooks, two tagged releases with a timed rollback, and planning documents for Dana.

What Went Well
The four new checks worked, and the three bad pull requests all went red. The rollback took 71 seconds. Adding checks as optional meant they never blocked a merge.

What Could Improve
I started late and squeezed the work into a few days. I should have checked at the start of the semester that the protection rules still existed.

Process Change
Check the protection rules and the environment first, and save evidence the same day.

Blockers
The protection rules were missing and I had to recreate them. Some tools had no build for this arm64 VM. The VM clock was three days behind until I installed a time service.

Metrics Achieved
Four new checks. Five merged pull requests with results recorded. Three bad pull requests that went red. Two tags. A rollback in 71 seconds.

Team Communication
Solo project. I emailed the TA and professor with questions about what to submit.

Decisions Made
See capstone/devsecops-pm/ADR.md.

Team Contributions
All work by Andrew Rakow.

Individual Reflection
A check that is red on clean code is a problem with the check, not the code. My first runs failed on my own files, and I had to sort problems from things I did on purpose before I could trust anything. The other lesson was that protection settings live outside git. The rules I thought were protecting master were gone, and only my saved before and after records show what was really in place. Next time I would check that first and keep evidence from day one.
