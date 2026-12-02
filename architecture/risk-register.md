# Architecture Risk Register

Assessment date: 2026-12-02

## Scope

Findings were identified through implementation exercises,
configuration inspection, functional validation and evidence review.

Severity represents provisional production impact, not a formal
compliance audit or quantified risk assessment.

| ID | Finding | Severity | Status | Recommended Mitigation |
|---|---|---|---|---|
| F-001 | Local SSH key input caused proposed VM replacement | Low | Immediate issue resolved | Document input requirements and enforce destructive-plan approval |
| F-002 | Current Cloud Sync operational health unverified | Medium | Open validation item | Verify agent health and perform fresh synchronization test |
| F-003 | Direct enterprise application user assignments | Low | Accepted lab limitation | Use supported group-based entitlement lifecycle |
| F-004 | Conditional Access not deployed | High | Design only | Obtain appropriate licensing and perform staged CA rollout |
| F-005 | Standing administrator privileges without PIM | High | Design only | Implement JIT access, approval and privileged access reviews |
| F-006 | Incomplete network microsegmentation | Medium | Open design improvement | Restrict additional lateral traffic and private endpoint access |
| F-007 | Key Vault purge protection not enabled | Medium-High | Accepted lab limitation | Enable purge protection after lifecycle and retention review |
| F-008 | Federated refresh token expired | Low | Reauthentication successful | Document workforce login and session lifecycle |
| F-009 | Federated CLI context temporarily used Owner account | Medium | Immediate issue resolved | Enforce identity preflight checks and separate CLI contexts |
| F-010 | Overlapping detection windows may create duplicate alerts | Low | Potential optimization | Review ingestion delay, query logic and incident grouping |
| F-011 | Recent incidents remain in New status | Medium | Open operational gap | Establish ownership, investigation, resolution and closure |
| F-012 | Playbook coverage limited to governance triage | Medium | Accepted lab scope | Extend approved response workflows and test outcomes |
| F-013 | No independent immutable backup | High | Not implemented | Establish isolated and immutable backup protection |
| F-014 | LRS does not provide regional disaster recovery | High | Not implemented | Design regional recovery and test failover |
| F-015 | Privileged VM Run Command administrators remain trusted | Medium-High | Residual trust risk | Restrict administrative execution and monitor privileged activity |
| F-016 | Production recovery objectives and remaining negative tests unverified | Medium | Open validation item | Validate RTO/RPO, container restore and workload write denial |
| F-017 | AI agent governance relies on documented instructions | Medium | Partial implementation | Enforce restricted runtime identities and independent approval gates |

## Priority Production Risks

1. Missing premium identity protection and JIT administration.
2. Lack of independent immutable backup.
3. Lack of regional disaster recovery.
4. Administrative trust in workload execution boundaries.
5. Incomplete network microsegmentation and operational governance.

## Evidence Interpretation

Resolved operational issues remain useful architectural lessons.

A configured security control is not necessarily a tested
security control.

A successful synthetic test does not establish production
availability, resilience or compliance.

Potential findings must not be represented as confirmed failures.

Lab scope acceptance does not constitute production risk acceptance.

Formal production acceptance requires named control owners,
business impact assessment, remediation deadlines and approval.