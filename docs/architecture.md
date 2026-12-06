# Architecture

## Region

- **Home region**: `eu-west-1` (Ireland).
  - EU region.
  - Cheapest EU region for S3, the main cost driver of this project.
  - Every other region gets blocked by an SCP.
    - Global services stay reachable.

## Access

- Interactive (human) sign in through IAM Identity Center with passkey MFA. 
  - No IAM users.
- Workloads (GitHub Actions) access AWS through OIDC. Pull requests get a read-only role. Changes are applied only from a release, after approval.

## Guardrails

- **Service control policies (SCP)**: manage member accounts.
  - Keep accounts in the approved regions.
  - Prevent them from leaving the organization.
  - Prevent the accounts turning off CloudTrail.
  - Block root user actions.
  - Block new IAM access keys.
- **CloudTrail trail**: Organisational setup that sends logs to the `logs` account.
- **S3**: Block Public Access is on in every account.

## Workload

- TBA.
