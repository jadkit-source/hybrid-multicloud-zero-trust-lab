# Day 12 - Final Architecture Validation

Date: 2026-12-02

## Objective

Validate the deployed Hybrid and Multi-Cloud Zero Trust
architecture and distinguish current configuration evidence,
fresh functional tests and historical test results.

## 1. Infrastructure Baseline

| Check | Result |
|---|---|
| Git working tree | Clean at session baseline |
| Architecture decision records | 5 |
| Existing validation documents | 9 |
| Terraform configuration validation | PASS |
| Original VM SSH public key identified | PASS |
| Day 5 Terraform plan | No changes |
| Terraform detailed exit code | 0 |
| New cloud infrastructure deployed during validation | None |

An incorrect SSH public key initially caused Terraform to
propose VM replacement. Restoring the original public key
input resolved the mismatch without infrastructure changes.

## 2. Identity and Privileged Access

| Control | Result | Evidence |
|---|---|---|
| Microsoft Graph authentication | PASS | Current API test |
| Hybrid test users | PASS | Current directory configuration |
| Security group membership | PASS | Current directory configuration |
| Enterprise application assignment required | PASS | Current configuration |
| Explicit application assignments | PASS | Current configuration |
| Positive OAuth authorization | PASS | Historical code issuance |
| Unassigned user denial | PASS | Historical AADSTS50105 |
| Emergency access accounts | PASS | Two enabled cloud-only GAs |
| Current Cloud Sync health | Unverified | Further operational testing required |
| Conditional Access | Not deployed | Zero policies returned |
| Premium Entra licensing | Unavailable | No subscribed SKUs displayed |
| PIM | Not deployed | Licensing constraint |
| Emergency sign-in readiness | Untested today | Configuration only |

## 3. Network, Application and Data Protection

| Control | Result |
|---|---|
| Workload subnet NSG association | PASS |
| Private endpoint subnet NSG association | PASS |
| Internet inbound and outbound deny rules | PASS |
| Key Vault HTTPS exception | PASS |
| Storage HTTPS exception | PASS |
| Private endpoint connections | Approved |
| Private DNS records | Present |
| Key Vault public access | Disabled |
| Key Vault RBAC | Enabled |
| Storage public access | Disabled |
| Storage shared key | Disabled |
| Storage anonymous access | Disabled |
| Workload managed identity | UserAssigned |
| Key Vault role | Secrets User |
| Storage role | Blob Data Reader |
| Storage role scope | Restricted container |
| Location policy assignment | Present |
| Required environment tag assignment | Present |
| Storage management lock | CanNotDelete |

These are current configuration checks.
Fresh data-plane enforcement tests were not repeated.

## 4. Multi-Cloud Federation

| Control | Result |
|---|---|
| Workforce identity pool | ACTIVE |
| OIDC provider | ACTIVE |
| Trusted Entra tenant restriction | PASS |
| Group membership condition | PASS |
| Entra group and IAM principalSet match | PASS |
| GCP Viewer binding | PASS |
| Fresh federated authentication | PASS |
| Project read access | PASS |
| Project IAM modification permission | Not granted |
| Project deletion permission | Not granted |
| Administrator and federated CLI separation | Restored |

The negative authorization checks used testIamPermissions.
No destructive operation was attempted.

## 5. Security Operations

### Telemetry over seven days

| Table | Records |
|---|---|
| AzureActivity | 481 |
| AuditLogs | 4811 |
| SigninLogs | 9 |
| SecurityIncident | 41 |
| SecurityAlert | 22 |
| Total | 5364 |

All five telemetry tables returned records.

### Sentinel

- Three custom analytics rules enabled.
- All three configured to generate incidents.
- Three automation rules enabled.
- 28 total incidents returned by the management API.
- 22 unique incidents in the seven-day KQL query.
- 14 medium-severity and 8 low-severity incidents.
- All 22 recent incident records have New status.

### SOAR

- Logic App enabled.
- System-assigned managed identity configured.
- Sentinel Responder at workspace scope.
- Sentinel Automation Contributor at resource-group scope.
- Three historical successful workflow runs observed.
- Average observed runtime approximately 4.84 seconds.

This runtime does not represent total detection or response time.

No fresh end-to-end SOAR execution was triggered on Day 12.
Connector authentication was not independently revalidated.

## 6. Cyber Resilience

Current Day 12 checks:
- No temporary recovery or seed resources found by name.
- No recovery or seed resources in Terraform state.
- No direct RBAC assignments returned for the former recovery identity.
- Recovery environment disabled by default.
- Seed identity disabled by default.
- Storage account deletion lock present.
- Blob versioning enabled.
- Blob and container soft delete enabled for seven days.

Historical Day 11 functional evidence:
- Workload container authorization: PASS.
- Recovery container authorization: PASS.
- Cross-container listing denial: PASS.
- Simulated blob overwrite: PASS.
- Current blob deletion: PASS.
- Historical version recovery: PASS.
- SHA-256 integrity verification: PASS.
- Original test content lost: 0 bytes.
- Recovery operation: 0.09 seconds.
- Automated incident-to-recovery: 0.19 seconds.

Production RPO and RTO are not established by these measurements.

## 7. AI Agent Governance

AGENTS.md reviewed.

Documented controls include:
- Architecture context.
- Security guardrails.
- Terraform plan review.
- Human approval requirements.
- Destructive operation restrictions.
- Credential and evidence handling.
- Git workflow.
- Cost governance.

Independent enforcement of these agent instructions was not tested.

## 8. Final Assessment

The lab demonstrates implemented and validated security
architecture patterns across identity, governance, private
application access, multi-cloud federation, security monitoring
and isolated data recovery.

Seventeen architecture findings are documented in the
consolidated risk register.

The network Terraform baseline is consistent with the deployed
configuration.

Identity licensing limitations and untested production controls
remain explicitly documented.

Result: Laboratory technical validation completed with
documented limitations and residual risks.

Production readiness: Not established.