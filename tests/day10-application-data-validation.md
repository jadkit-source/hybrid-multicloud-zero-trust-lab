# Day 10 - Application and Data Security Validation

Date: 2026-11-29
Region: Qatar Central

## Infrastructure

| Component | Configuration |
|---|---|
| Workload | Ubuntu 24.04 LTS |
| VM security | Trusted Launch, Secure Boot, vTPM |
| Workload IP | 10.50.1.4 |
| Key Vault private endpoint | 10.50.2.4 |
| Storage private endpoint | 10.50.2.5 |
| Authentication | User-assigned managed identity |
| Key Vault RBAC | Key Vault Secrets User |
| Storage RBAC | Container-scoped Storage Blob Data Reader |

## Validation Results

| Test | Expected | Actual | Result |
|---|---|---|---|
| Trusted Launch | Enabled | Enabled | PASS |
| Secure Boot | Enabled | Enabled | PASS |
| vTPM | Enabled | Enabled | PASS |
| Private VM management | Success | Success | PASS |
| Key Vault private DNS | 10.50.2.4 | 10.50.2.4 | PASS |
| Storage private DNS | 10.50.2.5 | 10.50.2.5 | PASS |
| Key Vault Private Link | Confirmed | Confirmed | PASS |
| Unauthenticated Key Vault | 401 | 401 | PASS |
| Anonymous Blob access | Denied | 409 | PASS |
| External Google connectivity | Timeout | Timeout | PASS |
| Key Vault token acquisition | 200 | 200 | PASS |
| Storage token acquisition | 200 | 200 | PASS |
| List secrets | 200 | 200 | PASS |
| List blobs | 200 | 200 | PASS |
| Read secret content | 200 | 200 | PASS |
| Read blob content | 200 | 200 | PASS |
| Create secret | 403 | 403 | PASS |
| Upload blob | 403 | 403 | PASS |
| Delete secret | 403 | 403 | PASS |
| Delete blob | 403 | 403 | PASS |
| Temporary identity removal | Removed | Removed | PASS |
| Terraform drift | None | None | PASS |

## Data Recovery Configuration

- Blob versioning enabled.
- Blob soft delete enabled: 7 days.
- Container soft delete enabled: 7 days.
- Key Vault soft delete enabled: 7 days.

## Limitations

- Only synthetic data was used.
- Full disaster recovery testing is deferred to Day 11.
- External connectivity testing is not exhaustive.
- Privileged VM administrators remain within the trust boundary.
- Destination-side NSG microsegmentation is not implemented.
- Storage uses LRS, not regional disaster recovery.
- Key Vault purge protection is disabled for disposable lab use.
- Runtime overwrite authorization was not explicitly tested.

## Conclusion

Secretless authentication, private connectivity, least-privilege
authorization and unauthorized creation and deletion protection
were successfully demonstrated against deployed Azure infrastructure.
