Architecture

The problem
Harborlight runs an incident tracker for its support desk. Marcus wants fewer bad changes going live. Dana is not technical and cannot see what shipped or what could go wrong. Sam needs merging to keep working, and Elena wants a record of who approved each change. I added automatic checks, local hooks, tagged releases with a quick rollback, and plain documents.

Diagram

    MY VM                                      GITHUB
    -----                                      ------
    local hooks catch mistakes
          |
          |  push a branch
          v
                                               pull request
                                                    |
                                                    v
                                               checks run
                                               (3 required, 4 extra)
                                                    |
                                                    v
                                               merge to master ----> release tags
                                                    |
    deploy script asks GitHub every 2 minutes       |
          ^-----------------------------------------+
          |
          v
    OpenTofu applies the change
          |
          v
    k3s cluster: web app, database, monitoring

Release flow
    build image -> import into k3s -> point web.tf at it -> pull request
    -> checks pass -> merge -> deploy script applies it -> check health -> tag
A rollback is the same path, pointed back at the older image.

What I changed and why
New checks for Dockerfiles, shell scripts and security, because only three checks guarded master. Proof: evidence/gate-runs.txt.
A speed test for the health page, because nothing watched it. Proof: pull requests 30 and 35.
A shellcheck settings file and a non-root user in the Dockerfile, because the new checks failed on my own files. Proof: pull requests 27 and 28.
Local hooks, to catch mistakes on my own computer. Proof: evidence/pre-commit-reject.txt.
The protection rules, recreated because they were missing. Proof: evidence/branch-protection.txt.
Tags 1.0.0 and 1.1.0 with a changelog, because releases used to be whatever was on master. Proof: the release files in evidence.
A rollback test of 71 seconds, because there was no tested way back. Proof: evidence/rollback-rehearsal.txt.
A roadmap, RACI chart, risk register and status report, so Dana can see progress and owners.
