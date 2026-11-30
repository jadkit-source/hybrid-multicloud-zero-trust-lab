# ADR-009: Cyber Resilience and Secretless Data Recovery

## Status

Accepted - 2026-11-30

## Context

The protected application storage requires resilience against
accidental deletion, unauthorized access and malicious data
modification.

The existing workload identity has read-only storage access.
Recovery operations must not require elevated permissions on
the application workload.

## Decision

- Enable blob versioning.
- Enable blob soft delete with seven-day retention.
- Enable container soft delete with seven-day retention.
- Deploy temporary recovery infrastructure through Terraform.
- Use an independent system-assigned managed identity.
- Scope recovery permissions to a disposable test container.
- Use a dedicated recovery subnet and restrictive NSG.
- Reuse the existing storage private endpoint and private DNS.
- Prohibit storage account keys and public network access.
- Remove temporary recovery infrastructure after validation.
- Apply a CanNotDelete lock to the protected storage account.

## Alternatives Considered

1. Elevate the existing application workload identity.
   Rejected because it increases workload privileges.

2. Attach an additional privileged identity to the workload VM.
   Rejected because both identities share a compute trust boundary.

3. Maintain a permanent recovery VM.
   Rejected for this lab due to cost and persistent attack surface.

4. Independent immutable backup infrastructure.
   Deferred due to lab cost and scope.

## Validation Results

- Private endpoint connectivity: PASS
- Managed identity authentication: PASS
- Cross-container authorization isolation: PASS
- Simulated malicious overwrite: PASS
- Current blob deletion: PASS
- Historical version recovery: PASS
- SHA-256 integrity verification: PASS
- Original test content lost: 0 bytes
- Recovery operation: 0.09 seconds
- Automated incident-to-recovery: 0.19 seconds
- Temporary resource cleanup: 7 resources destroyed
- Storage account lock configuration: PASS
- Final Terraform drift check: exit code 0

## Trade-offs and Residual Risks

- Native versioning is not an independent backup.
- LRS does not provide regional disaster recovery.
- Recovery and simulated data modification use the same identity
  within the disposable lab environment.
- Privileged administrators can remove management locks.
- Resource locks do not prevent data-plane blob deletion.
- Resource locks can obstruct future child resource cleanup.
- VM Run Command administrators remain trusted.
- Initial RBAC propagation delayed effective authorization.
- Container restoration was not tested.
- Workload write denial was not directly tested.
- Storage account deletion enforcement was not destructively tested.
- Recovery measurements apply only to the synthetic test object.
- Production RPO and RTO require additional end-to-end validation.

## Consequences

The application workload retains least-privilege access.
Recovery infrastructure can be provisioned when required and
removed after use, reducing persistent privileges and cost.

Future recovery deployments must account for the management lock
before deleting temporary child resources or role assignments.
