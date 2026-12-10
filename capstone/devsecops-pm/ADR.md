# Architecture Decision Records

## ADR-001: Specialization
Decision: DevSecOps and IT Project Management track.
Context: The repo already had the deploy gate, the protect-master ruleset and a k6 test.
Consequence: Work started on gates and releases, not new infrastructure.

## ADR-002: Staged rollout of new checks
Decision: New checks start non-required. None of the four has been promoted yet.
Context: A required check that never reports blocks every merge, including mine. Hadolint and shellcheck are the candidates: both are fast, deterministic and run on every pull request. Trivy and the performance check stay non-required because Trivy can flag new advisories without any change from me, and the performance check has a paths filter and depends on runner speed.
Consequence: Gates warn but do not block. The promotion command and the removal plan are in the runbook.

## ADR-003: Security scan choice
Decision: Trivy config scan of week-4/app.
Context: Checkov is already required, so it cannot be the new scan.
Consequence: It found a real finding (no non-root user), fixed in PR #28.

## ADR-004: Tuning false alarms
Decision: Disable shellcheck rules SC2016 and SC2012 in .shellcheckrc instead of rewriting the backup and database scripts.
Context: The single quotes are intentional so variables expand inside the db pod, and ls -1t picks the newest backup by time.
Consequence: Real findings such as unquoted variables still fail (PR #34).

## ADR-005: Release identity
Decision: A release is a git tag plus the web image tag in week-5/web.tf. v1.0.0 is week-4-web:v2 and v1.1.0 is week-4-web:v3.
Consequence: Rollback means pointing web.tf back at the older tag. The old image must stay imported in k3s.

## ADR-006: Commit messages and changelog
Decision: Plain commit messages. The changelog lists commit and pull request titles through a custom cliff.toml.
Consequence: No grouped sections, but every merged pull request is listed.

## ADR-007: Protection rules restored
Decision: Recreate the protect-master ruleset from week-8/ruleset.json after finding none active on December 10, 2026.
Context: The track requires the three Deploy gate jobs to stay required.
Consequence: The before and after are recorded in evidence/branch-protection.txt.
