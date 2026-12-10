# Final Sprint Retrospective

## Sprint Goals
Gated pull requests, local hooks, two tagged releases with a timed rollback, and stakeholder documents.

## What Went Well
- Four new checks reported on real pull requests, and three deliberately bad pull requests went red.
- The rollback took 71 seconds against a five-minute limit.
- The staged approach caught real findings without ever blocking a merge.

## What Could Improve
- I started the capstone late, so the work was compressed into a few days.
- I should have checked that the ruleset still existed at the start of the semester.

## Process Change
Check the protection rules and the environment before planning, and commit evidence the same day it is produced.

## Blockers
- The protect-master ruleset was missing at the start and was recreated.
- Several tools had no x86 build for this arm64 VM, so I downloaded the arm64 builds.
- The Python venv package was missing and had to be installed first.

## Metrics Achieved
- 4 new checks, 5 merged pull requests with all checks recorded (27, 28, 29, 30, 32), 3 bad pull requests red (33, 34, 35)
- 2 annotated tags, 71-second rollback

## Team Communication
Solo project. Questions about what to submit went to the TA and professor by email.

## Decisions Made
See capstone/devsecops-pm/ADR.md.

## Team Contributions
All work by Andrew Rakow.

## Individual Reflection (Local VM only)
The most useful lesson was that a gate which is red on clean code is a bug in the gate, not in the code. The first run of shellcheck and Trivy failed on my own scripts, and I had to decide which findings were real and which were intentional before any check could be trusted or promoted. The second lesson was that protection settings live outside git. The ruleset I assumed was protecting master was gone, and only a recorded before and after shows what was actually in place. Next time I would record the protection state first and keep evidence files from the first day.
