# Final Hybrid and Multi-Cloud Zero Trust Architecture

Date: 2026-12-02

## 1. Architecture Scope

This reference architecture integrates on-premises identity,
Microsoft Azure infrastructure and Google Cloud workforce access.

The design demonstrates Zero Trust principles through layered
identity, network, data, governance and operational controls.

It is a laboratory implementation with documented production gaps.

## 2. Identity Architecture

On-premises AD DS provides the original workforce identities.

Microsoft Entra Cloud Sync and Password Hash Synchronization
extend those identities into Microsoft Entra ID.

Enterprise applications require explicit assignment.

The assigned test user reached OAuth authorization-code issuance.
The unassigned test user received AADSTS50105.

Two cloud-only emergency access accounts retain tenant-wide
Global Administrator assignments.

Conditional Access, phishing-resistant authentication strength
and PIM remain target-state controls, not deployed capabilities.

Current Cloud Sync operational health requires further validation.

## 3. Azure Network Architecture

Region: Qatar Central

Virtual network:
- Address space: 10.50.0.0/16
- Workload subnet: 10.50.1.0/24
- Private endpoint subnet: 10.50.2.0/24

Workload network controls:
- Deny Internet inbound.
- Deny Virtual Network inbound.
- Allow HTTPS to the Key Vault private endpoint.
- Allow HTTPS to the Blob Storage private endpoint.
- Deny other outbound traffic to the private endpoint subnet.
- Deny Internet outbound.

The private endpoint subnet has network policies enabled.

Its NSG has no custom rules and relies on Azure defaults.
Additional outbound microsegmentation remains recommended.

## 4. Application and Data Protection

The workload VM uses a user-assigned managed identity.

Authorization:
- Key Vault Secrets User at the vault scope.
- Storage Blob Data Reader at the restricted container scope.

Key Vault:
- Public network access disabled.
- RBAC authorization enabled.
- Private endpoint and private DNS configured.
- Seven-day soft delete.
- Purge protection not enabled.

Azure Storage:
- Public network access disabled.
- Shared key authentication disabled.
- Anonymous blob access disabled.
- Local user authentication disabled.
- HTTPS required.
- Minimum TLS 1.2.
- Blob versioning enabled.
- Blob and container soft delete enabled.

Network reachability and identity authorization are separate
security boundaries.

## 5. Multi-Cloud Identity Federation

Microsoft Entra ID acts as the external identity provider
for Google Cloud Workforce Identity Federation.

Provider configuration:
- OIDC authorization-code flow.
- Trusted Entra tenant restriction.
- Required Entra security group membership.
- Subject mapping from the Entra object identifier.
- Group claim mapping.
- One-hour workforce session duration.

GCP authorization uses a group-based principalSet with roles/viewer.

Fresh Day 12 tests confirmed:
- Federated authentication.
- Project read access.
- Absence of project IAM modification permission.
- Absence of project deletion permission.

The tested permissions do not constitute an exhaustive IAM audit.

## 6. Governance Architecture

Terraform manages Azure infrastructure and security configuration.

Azure Policy assignments restrict permitted deployment locations
and require the lab environment tag.

A CanNotDelete management lock protects the storage account
from management-plane deletion while the lock remains in place.

The lock does not prevent data-plane blob deletion.

The Day 12 network Terraform plan returned exit code zero after
restoring the original SSH public key input.

## 7. Security Operations

Azure management-plane and Entra identity telemetry is collected
in a Log Analytics workspace with 30-day retention.

Microsoft Sentinel includes three custom analytics rules:

- ZT-001: Azure Policy Denial.
- ZT-002: Azure RBAC Modification.
- ZT-003: NSG Rule Modification.

All three rules are enabled and configured to create incidents.

Automation rules modify incident properties.
ZT-001 also invokes the governance triage Logic App.

The Logic App uses a system-assigned managed identity with
Microsoft Sentinel Responder at workspace scope.

Sentinel has Automation Contributor at resource-group scope.

Three historical successful Logic App executions were observed.
No fresh end-to-end SOAR test was performed on Day 12.

## 8. Cyber Resilience

Recovery infrastructure is isolated from the persistent workload.

The temporary recovery VM uses a separate system-assigned
managed identity with container-scoped permissions.

Historical tests demonstrated:
- Authorized container listing.
- Cross-container access denial.
- Simulated blob overwrite and deletion.
- Historical version recovery.
- SHA-256 integrity verification.

The recovery environment and its direct RBAC assignments were
removed after testing.

Recovery and seed identity deployments default to disabled.

Native versioning and soft delete do not replace independent
immutable backups or regional disaster recovery.

## 9. Trust Boundaries

| Boundary | Primary Controls |
|---|---|
| Workforce identity | AD DS, Cloud Sync and Entra ID |
| Application entitlement | Explicit enterprise app assignment |
| Cross-cloud trust | OIDC issuer and group conditions |
| Cloud authorization | Azure RBAC and GCP IAM |
| Network access | NSGs and Private Link |
| Workload access | Managed identity and scoped RBAC |
| Recovery operations | Separate compute and identity |
| Security orchestration | Sentinel and Logic App RBAC |
| Infrastructure changes | Terraform review and approval |
| AI-assisted engineering | AGENTS.md and human oversight |

## 10. Production Constraints

The architecture requires additional identity licensing,
network microsegmentation, backup independence, privileged
access governance, incident lifecycle management and enforced
engineering approval controls before production adoption.

See risk-register.md and production-readiness.md.