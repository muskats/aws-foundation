# aws-foundation

A multi-account AWS foundation built with Terraform. This is a public portfolio project.

Setup AWS for a small team from day one: separate accounts, single sign-on for people, short-lived credentials for CI, guardrails at the organization level, and everything in code.

**Status:** in progress.

## Overview

### Accounts

- Organization root
  - `management`: Organizations, Identity Center, billing
  - Security OU
    - `security-tooling`: IAM Access Analyzer admin
    - `log-archive`: organization CloudTrail logs
  - Infrastructure OU
    - `identity`: IAM Identity Center admin
    - `infra`: Terraform state, CI roles
  - Workloads OU
    - `dev`
    - `prod`

### Access

- Interactive (human) sign in through IAM Identity Center with passkey MFA. 
  - No IAM users.
- Workloads (GitHub Actions) access AWS through OIDC. Pull requests get a read-only role. Changes are applied only from a release, after approval.

### Guardrails

- **Service control policies (SCP)**: manage member accounts.
  - Keep accounts in the approved regions.
  - Prevent them from leaving the organization.
  - Prevent the accounts turning off CloudTrail.
  - Block root user actions.
  - Block new IAM access keys.
- **CloudTrail trail**: Organisational setup that sends logs to the `log-archive` account.
- **S3**: Block Public Access is on in every account.

### Workload

- TBA.

## Public repository

The repo has been public since the first commit, so everything in it has to be safe for anyone to read. It holds code and documentation only. Account IDs, email addresses, variable files and unredacted screenshots live in a separate private repo. Nothing here depends on that repo, and CI never reads it.

### Repository

- **Contributions**: only the owner can push, open issues and pull requests, or create tags and releases.
- **`main`**: protected by a ruleset.
  - Changes only through pull requests.
  - Squash merges only, linear history.
  - No force pushes, no deletion.
- **Releases**: release tags can't be moved or deleted. Published releases are immutable.
- **Secrets**: GitHub push protection on the server, gitleaks as a pre-commit hook locally.
- **Dependencies**: Dependabot alerts and security updates. CodeQL scans the workflow files.
- **Vulnerabilities**: report privately through the Security tab.

### CI/CD

- **Triggers**: pull requests to `main`, pushes to `main`, published releases. Nothing else runs.
- **Forks**: workflows from outside contributors need manual approval.
- **Actions**: GitHub's own and explicitly allowed ones only, pinned to a commit SHA.
- **Token**: the default workflow token is read-only. Jobs request extra permissions one by one.
- **Apply**: only on a published release, in a protected environment with manual approval.
- **AWS credentials**: short-lived, through OIDC. No access keys stored anywhere.

