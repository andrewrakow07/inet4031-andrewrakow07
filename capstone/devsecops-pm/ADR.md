Decision records

Decision 1, the track. I chose DevSecOps and IT Project Management. The repo already had the deploy gate, the protect-master rules and a k6 test, so I started with part of the pipeline built.

Decision 2, how new checks roll out. New checks start as optional and none has been made required yet. A required check that never reports blocks every merge, including mine. Hadolint and shellcheck are the best candidates because they are fast and run on every pull request. Trivy and the performance check stay optional. Trivy can flag new advisories without any change from me, and the performance check has a paths filter and depends on runner speed. The way to promote and the way to remove a check are in the runbook.

Decision 3, the security scan. I used the Trivy config scan on week-4/app, because Checkov is already required and does not count. It found a real problem, no non-root user, which pull request 28 fixed.

Decision 4, false alarms. I turned off shellcheck rules SC2016 and SC2012 instead of rewriting the backup and database scripts. The single quotes are on purpose so variables expand inside the database pod, and ls with the time option picks the newest backup. Real problems such as unquoted variables still fail, as pull request 34 showed.

Decision 5, what a release is. A release is a git tag plus the image version in week-5/web.tf. Version 1.0.0 is week-4-web:v2 and version 1.1.0 is week-4-web:v3. Rolling back means pointing web.tf at the older version, so the old image must stay imported in k3s.

Decision 6, commit messages and the changelog. I use plain commit messages. The changelog lists commit and pull request titles through a custom cliff.toml. It has no grouped sections, but every merged pull request is listed.

Decision 7, the missing rules. I found no protect-master ruleset on December 10, 2026 and recreated it from week-8/ruleset.json. The track requires the three Deploy gate jobs to stay required. The before and after are in evidence/branch-protection.txt.
