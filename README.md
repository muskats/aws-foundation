# aws-foundation

A multi-account AWS foundation built with Terraform. This is a public portfolio project.

Setup AWS for a small team from day one: separate accounts, single sign-on for people, short-lived credentials for CI, guardrails at the organization level, and everything in code.

**Status:** in progress.

## Overview

### Accounts

- Organization root
  - `mgmt`: Organizations, Identity Center, billing, bootstrap stack
  - Security OU
    - `sectool`: CloudTrail and IAM Access Analyzer admin
    - `logs`: organization CloudTrail logs
  - Infrastructure OU
    - `identity`: IAM Identity Center admin
    - `infra`: shared tooling, CI roles
  - Workloads OU
    - `dev`
    - `prod`

## Docs

- [Architecture](docs/architecture.md): region, access, guardrails, workload
- [Decisions](docs/decisions.md)
- [Security](docs/security.md): public repository, CI/CD
- [Cost](docs/cost.md)

## License

Apache-2.0.
