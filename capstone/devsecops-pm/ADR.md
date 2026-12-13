Decision records

1. The track. I picked DevSecOps and IT Project Management because the repo already had a deploy gate, protection rules and a speed test.

2. New checks start optional. A required check that never reports blocks every merge, including mine. Hadolint and shellcheck are the best ones to promote later. Trivy and the speed test stay optional for now.

3. The security scan. I used Trivy on the Dockerfile because Checkov is already required. It found a real problem, a missing non-root user, and I fixed it.

4. False alarms. I turned off two shellcheck rules because those scripts do what I want on purpose. Real mistakes still fail.

5. What a release is. A release is a git tag plus the image version the cluster runs. Version 1.0.0 is image v2 and version 1.1.0 is image v3. Rolling back means pointing at the older image.

6. Commit messages. Plain, no prefixes. The changelog lists commit and pull request titles.

7. The missing rules. I found no protection rules on the repo when I started. I recreated them from the file in the repo and saved before and after records.
