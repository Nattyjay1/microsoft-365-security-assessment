# Administrator MFA Assessment

Project: M365-SA-001 | Analyst: Jayson M. Nati  
Environment: Personal Microsoft 365 lab | Review: December 3–4, 2026

## Objective and method
Review privileged identity, authentication policy, registration reporting and interactive sign-in evidence. Read-only configuration and log inspection; no intentional remediation.

## Observations
| Control | Actual observation | Result |
|---|---|---|
| C-01 MFA registration | Individual methods not displayed; registration report returned no results and activity dashboard showed 0 of 0, despite one directory member. | Not Assessed |
| C-02 MFA enforcement | App requires MFA; later event also lists Security Defaults. Successful previously satisfied step observed; original MFA method and full coverage not verified. | Partial |
| C-03 Privileged access | One directory user; direct Global Administrator assignment verified. Separate everyday and emergency access arrangements not assessed. | Partial |
| C-06 Identity baseline | Security Defaults enabled. | Pass |
| C-15 Sign-in review | Interactive logs available; two authentication events inspected. | Pass |

Microsoft Authenticator is enabled for all users at policy level. Temporary Access Pass and software OATH tokens are enabled for all users; SMS, voice call and FIDO2 passkeys are disabled in the observed policy. System-preferred authentication was Microsoft managed. Policy availability does not establish individual registration.

## Authentication event analysis
| UTC timestamp | Policy | Observed outcome |
|---|---|---|
| 2026-12-04 06:11:16 | App requires MFA | Previously satisfied first factor succeeded; mobile app step did not succeed. Exact failure reason truncated. |
| 2026-12-04 07:15:43 | App requires MFA, Security Defaults | Previously satisfied step succeeded; result detail begins with MFA requirement. Full text and original method not visible. |

The later event supports MFA enforcement for the observed sign-in, but does not prove a new Authenticator challenge or remediation of the earlier failure. No evidence establishes an attack.

## Evidence index
All paths below are relative to `03-Evidence/Before-Remediation/`. Available conversation screenshots are included with cropping/redaction; review before publication. E04 is a filtered view; the earlier unfiltered report also returned no results.

| ID | Filename |
|---|---|
| E01 | Admin-Role-Assignment.png |
| E02 | 05-Authentication-Methods-Policy.png |
| E03 | 03-Security-Defaults.png |
| E04 | 12-MFA-Registration-Reassessment.png |
| E05 | 13-Initial-User-Inventory.png |
| E06 | 07-Sign-In-Events.png |
| E07 | 08-Admin-MFA-Authentication-Failure.png |
| E08 | 09-Admin-MFA-Authentication-Success.png |

## Recommendations
Maintain Security Defaults. Verify individual methods through Security Info and registration reporting when available; review full authentication result details and confirm a successful MFA challenge in a separate browser session without closing the working admin session. Establish suitable emergency access and least-privilege arrangements before changing tenant-wide policies. Do not reset MFA or revoke the sole administrator's sessions for this assessment.

## Limitations and conclusion
Registration coverage cannot be calculated. Reporting discrepancy root cause is unknown; no confirmed MFA absence or account compromise. The baseline and log review passed their defined expectations; enforcement and privileged role review are partial. No identity remediation or post-change identity validation claimed; email remediation is documented separately.

## References
- https://learn.microsoft.com/en-us/entra/fundamentals/security-defaults
- https://learn.microsoft.com/en-us/entra/identity/authentication/howto-authentication-methods-activity
- https://learn.microsoft.com/en-us/entra/identity/monitoring-health/concept-sign-in-log-activity-details

## December 7 automation follow-up
Microsoft Graph output `07-Scripts/Output/Entra-User-Inventory-Sanitized.csv` contains one directory user (User-001), collected at 03:24 UTC. E25 supports the inventory export. This confirms the count only, not MFA registration or role assignments. A fresh PowerShell process resolved the reported authentication-library conflict; the precise dependency cause was not independently established.


## December 8 Secure Score follow-up

Microsoft Secure Score rose from 37.44% (79/211) to 57.35% (156/272). Identity-related recommendations received points when their applicability changed; the exported history does not prove individual MFA registration, effective Conditional Access coverage, or manual implementation. The original identity observations, control statuses and limitations remain unchanged. See the [follow-up assessment report](../06-Final-Report/Follow-Up-Security-Assessment-2026-12-08.md) and [FU-07 history export](../03-Evidence/After-Remediation/Follow-Up-2026-12-08/07-Secure-Score-History-2026-12-08.csv).
