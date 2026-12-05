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
    - `infra`: Terraform state, CI roles
  - Workloads OU
    - `dev`
    - `prod`

### Access

- Interactive (human) sign in through IAM Identity Center with passkey MFA. 
  - No IAM users.
- Workloads (GitHub Actions) access AWS through OIDC. Pull requests get a read-only role. Changes are applied only from `main`, after approval.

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

## The repository is public

The repo has been public since the first commit, so everything in it has to be safe for anyone to read. It holds code and documentation only. Account IDs, email addresses, variable files and unredacted screenshots live in a separate private repo. Nothing here depends on that repo, and CI never reads it.

CI rejects any change that contains something that looks like an account ID or an email address.

