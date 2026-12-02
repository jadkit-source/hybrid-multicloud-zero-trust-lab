# Hybrid & Multi-Cloud Zero Trust Architecture Lab

## Executive Summary

A hands-on security architecture reference implementation
demonstrating Zero Trust across on-premises Active Directory,
Microsoft Azure and Google Cloud.

The project combines hybrid identity, cloud governance,
Infrastructure as Code, private application connectivity,
least-privilege authorization, SIEM, SOAR and cyber resilience.

The architecture was developed over 12 lab sessions between
19 November and 2 December 2026.

This is a validated laboratory reference architecture,
not a production-certified security solution.

## Architecture Principles

- Verify explicitly.
- Enforce least privilege.
- Assume breach.
- Prefer managed identities over stored credentials.
- Separate workload, administrative and recovery trust boundaries.
- Enforce governance through Infrastructure as Code.
- Validate security controls using positive and negative tests.
- Document residual risks and implementation constraints.

## Logical Architecture

```mermaid
flowchart TD
    AD[On-Premises Active Directory]
    CS[Entra Cloud Sync and PHS]
    ID[Microsoft Entra ID]
    APP[Enterprise Application]
    GCP[GCP Workforce Identity Federation]
    IAM[GCP IAM Viewer]
    GOV[Azure Policy and Terraform]
    VM[Azure Workload VM]
    MI[User-Assigned Managed Identity]
    KV[Private Key Vault]
    ST[Private Blob Storage]
    LAW[Log Analytics]
    SIEM[Microsoft Sentinel]
    SOAR[Logic App SOAR]
    REC[Temporary Recovery Environment]

    AD --> CS --> ID
    ID --> APP
    ID --> GCP --> IAM
    GOV --> VM
    GOV --> KV
    GOV --> ST
    VM --> MI
    MI --> KV
    MI --> ST
    ID -. Telemetry .-> LAW
    GOV -. Activity Logs .-> LAW
    LAW --> SIEM --> SOAR
    REC -. Historical Recovery Test .-> ST
```

## Implementation Roadmap

| Day | Security Domain | Outcome |
|---|---|---|
| 1 | Hybrid Identity | AD DS, Cloud Sync and PHS |
| 2 | Application Authorization | Groups and explicit assignment |
| 3 | Identity Protection | Authorization tests and CA design |
| 4 | Privileged Access | Emergency access and Azure RBAC |
| 5 | Network and Governance | Terraform, NSGs and Azure Policy |
| 6 | Governance Validation | Positive and negative policy tests |
| 7 | Multi-Cloud Federation | Entra OIDC to GCP |
| 8 | Security Monitoring | Sentinel and Detection as Code |
| 9 | Automated Response | Managed identity-based SOAR |
| 10 | Application Protection | Private Link and workload identity |
| 11 | Cyber Resilience | Isolated recovery and AI governance |
| 12 | Final Validation | Evidence review and residual risks |

## Key Security Outcomes

- Hybrid identity synchronization established.
- Explicit enterprise application authorization validated.
- Two cloud-only emergency administrator accounts configured.
- Azure infrastructure managed through Terraform.
- Private Key Vault and Blob Storage connectivity configured.
- Workload identity restricted to secret and blob read access.
- GCP federation restricted to the approved Entra tenant and group.
- Federated project read access successfully retested.
- GCP IAM modification and project deletion permissions absent.
- Three custom Sentinel analytics rules enabled.
- Three successful historical SOAR runs observed.
- Synthetic blob recovery completed with SHA-256 verification.
- Temporary recovery infrastructure and privileges removed.
- Day 5 Terraform plan returned zero changes.
- AI agent governance documented through AGENTS.md.

## Validation Highlights

| Metric | Observed Result |
|---|---|
| Cloud platforms | Azure and GCP |
| Custom Sentinel analytics rules | 3 |
| Seven-day telemetry records | 5,364 |
| Seven-day unique incident records | 22 |
| Historical SOAR executions | 3 successful of 3 observed |
| Synthetic recovery content lost | 0 bytes |
| Recovery operation | 0.09 seconds |
| Terraform plan exit code | 0 |
| Architecture risk findings | 17 |

Recovery measurements apply only to the synthetic lab scenario.
They do not establish production RPO or RTO.

## Implementation Limitations

Conditional Access, phishing-resistant authentication-strength
enforcement and Privileged Identity Management remain proposed
controls because premium Entra licensing was unavailable.

The positive enterprise application authorization test reached
OAuth authorization-code issuance, not token redemption or a
complete application session.

Nested group membership was not validated as effective enterprise
application authorization.

Independent immutable backup, regional disaster recovery and
production-scale recovery objectives were not implemented.

Day 12 includes current configuration checks, fresh GCP
authorization tests and review of historical functional evidence.
Not every historical test was repeated.

## Architecture Documentation

- [Final Architecture](architecture/final-architecture.md)
- [Architecture Risk Register](architecture/risk-register.md)
- [Production Readiness](architecture/production-readiness.md)
- [Final Validation Evidence](tests/day12-final-validation.md)
- [AI Agent Governance](AGENTS.md)

## Repository Structure

| Directory | Purpose |
|---|---|
| architecture | Architecture decisions and risk assessment |
| identity | Hybrid identity and access management |
| azure/day5-network | Azure infrastructure and data protection |
| azure/day8-security-operations | SIEM and SOAR implementation |
| gcp | Workforce identity federation |
| security-operations | Detection and response documentation |
| threat-model | Security threat analysis |
| tests | Security control validation |

## Architecture Decision Records

- [ADR-005 - Identity Access Protection](architecture/ADR-005-identity-access-protection.md)
- [ADR-006 - Governance and SIEM](architecture/ADR-006-governance-and-siem-compatibility.md)
- [ADR-007 - Secretless SOAR](architecture/ADR-007-secretless-soar.md)
- [ADR-008 - Application Data Protection](architecture/ADR-008-secretless-application-data.md)
- [ADR-009 - Cyber Resilience](architecture/ADR-009-cyber-resilience.md)

## Evidence Handling

This repository contains sanitized technical evidence.

Never publish passwords, credentials, private keys, access tokens,
authorization codes, PKCE verifiers, Terraform state, saved plans,
tenant object identifiers or unredacted operational logs.

Days 1 and 2 were documented retrospectively from session notes
and subsequent verification. Treat these as reconstructed records,
not immutable raw logs.

## Deployment Safety

Review AGENTS.md before modifying this repository.

Inspect Terraform plans and obtain explicit approval before applying
infrastructure changes. Recovery and seed identities are disabled
by default.

The architecture is designed for educational and portfolio purposes.
Production adoption requires additional risk assessment, licensing,
security hardening and operational validation.