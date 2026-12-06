# Security

The repo has been public since the first commit, so everything in it has to be safe for anyone to read. It holds code and documentation only. Account IDs, email addresses, variable files and unredacted screenshots live in a separate private repo. Nothing here depends on that repo, and CI never reads it.

## Repository

- **Contributions**: only the owner can push, open issues and pull requests, or create tags and releases.
- **`main`**: protected by a ruleset.
  - Changes only through pull requests.
  - Squash merges only, linear history.
  - No force pushes, no deletion.
- **Releases**: release tags can't be moved or deleted. Published releases are immutable.
- **Secrets**: GitHub push protection on the server, gitleaks as a pre-commit hook locally.
- **Identifiers**: CI and a pre-commit hook reject anything that looks like an AWS account ID or an email address.
- **Dependencies**: Dependabot alerts and security updates. CodeQL scans the workflow files.
- **Vulnerabilities**: report privately through the Security tab.

## CI/CD

- **Triggers**: pull requests to `main`, pushes to `main`, published releases. Nothing else runs.
- **Forks**: workflows from outside contributors need manual approval.
- **Actions**: GitHub's own and explicitly allowed ones only, pinned to a commit SHA.
- **Token**: the default workflow token is read-only. Jobs request extra permissions one by one.
- **Apply**: only on a published release, in a protected environment with manual approval.
- **AWS credentials**: short-lived, through OIDC. No access keys stored anywhere.
