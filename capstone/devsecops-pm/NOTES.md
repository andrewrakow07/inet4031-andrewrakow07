# Notes
Problem: Harborlight's CTO wants fewer regressions on master, and the operations director cannot see what shipped, who owns it, or what could go wrong. Done means four new checks, pre-commit hooks, two tagged releases with a timed rollback, and plain-language planning documents.
Commit messages: plain, no prefixes.
New checks start non-required and are promoted only after they pass on real PRs.
The protect-master ruleset was missing at the start and was restored from week-8/ruleset.json.
