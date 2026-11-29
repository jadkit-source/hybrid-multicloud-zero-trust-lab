# ADR-008 - Secretless Application and Private Data Access

## Status
Accepted - 2026-11-29

## Context
Application workloads require access to protected secrets and data
without embedded credentials or public service endpoints.

## Decision
- Use user-assigned managed identity for workload authentication.
- Use Azure Private Link for Key Vault and Blob Storage.
- Disable public network access on both services.
- Disable storage shared key and local user authentication.
- Restrict workload outbound HTTPS to individual private endpoints.
- Assign Key Vault Secrets User at dedicated vault scope.
- Assign Storage Blob Data Reader at container scope.
- Deploy Ubuntu VM with Trusted Launch, Secure Boot and vTPM.
- Enable blob versioning and seven-day soft delete.
- Manage infrastructure through Terraform.

## Implementation Challenges
1. Azure Policy denied untagged Private DNS VNet links.
   Resolution: Add required governance tags.

2. AzureRM attempted storage shared key authentication.
   Resolution: Disable provider storage data-plane dependency.

3. Failed storage provisioning marked the resource as tainted.
   Resolution: Verify actual resource, untaint and repair in place.

4. Deprecated storage container resource_manager_id attribute.
   Resolution: Replace with supported id attribute.

5. Provider inconsistent plan during system identity activation.
   Resolution: Replan after identity provisioning.

## Alternatives Considered
- Public endpoints: Rejected.
- Storage account keys: Rejected.
- Permanent privileged workload identity: Rejected.
- Separate administrative provisioning workload:
  Preferred for production.

## Consequences
- No embedded application credentials.
- Private DNS becomes a critical dependency.
- Private endpoints and VM incur Azure charges.
- VM administrators and Run Command operators remain privileged.
- Temporary provisioning identity was removed after use.
- Previously issued tokens may remain valid until expiration.

## Validation
Final data access tests: 6/6 PASS.
Terraform reconciliation: No changes.
