# Day 11 - Cyber Resilience Validation

Date: 2026-11-30

## Objective

Validate isolated, secretless recovery of protected Azure Blob
data following simulated corruption and deletion.

## Authorization Matrix

| Identity | Restricted Data | Recovery Test |
|---|---|---|
| Workload Managed Identity | HTTP 200 | HTTP 403 |
| Recovery Managed Identity | HTTP 403 | HTTP 200 |

All container listing authorization tests passed.

## Recovery Test

| Operation | Expected | Actual | Result |
|---|---|---|---|
| Create original blob | 201 | 201 | PASS |
| Overwrite blob | 201 | 201 | PASS |
| Read corrupted content | 200 | 200 | PASS |
| Delete current blob | 202 | 202 | PASS |
| Read deleted blob | 404 | 404 | PASS |
| Read historical version | 200 | 200 | PASS |
| Restore original content | 201 | 201 | PASS |
| Read restored content | 200 | 200 | PASS |
| SHA-256 comparison | Match | Match | PASS |

## Integrity Evidence

Original and restored SHA-256:

53c9c86f7f493d6150ac5d2528be66dc9b42318edf1a0937f7bfee6a472c9118

## Recovery Measurements

- Original content lost: 0 bytes
- Recovery operation: 0.09 seconds
- Automated incident-to-recovery: 0.19 seconds
- Lab recovery target: 300 seconds
- Result: PASS

These measurements do not establish production RPO or RTO.

## Troubleshooting

Initial recovery authorization returned HTTP 403 despite a
correctly configured RBAC assignment.

A later diagnostic confirmed the correct managed identity
claims and HTTP 200 without configuration changes.

Probable cause: RBAC propagation delay.

## Infrastructure Lifecycle

- Recovery deployment: 7 resources added.
- Recovery cleanup: 7 resources destroyed.
- Orphaned recovery disks: none found.
- Storage account protection: CanNotDelete lock deployed.
- Final Terraform plan: no changes.
- Terraform exit code: 0.

## Limitations

- No independent backup or regional failover tested.
- Container soft delete configured but restoration not tested.
- Workload write denial not directly tested.
- Management lock verified through Azure API and Terraform state.
- Actual storage account deletion was not attempted.

## Overall Result

PASS for the defined lab recovery scenario.
