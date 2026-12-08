# Microsoft 365 Security Assessment, Remediation & Automation

Personal cybersecurity laboratory | Jayson M. Nati | December 3–8, 2026

An MSP-style security assessment of a dedicated Microsoft 365 Business Premium trial tenant. The project demonstrates identity and access review, email security assessment, risk prioritization, targeted remediation, live policy validation, and PowerShell reporting. It is a personal lab, not a commercial client engagement.

## Key results

| Metric | Baseline | Immediate post-remediation | Follow-up (Dec. 8, 2026) |
|---|---:|---:|---:|
| Configuration Analyzer standard recommendations | 18 | 14 | Not reassessed |
| Anti-spam recommendations | 4 | 0 | Not reassessed |
| Anti-phishing recommendations | 12 | 12 | Not reassessed |
| DKIM recommendations | 1 | 1 | Not reassessed |
| Outlook recommendations | 1 | 1 | Not reassessed |
| Microsoft Secure Score | 37.44% (79/211) | 37.44% (79/211) | 57.35% (156/272) |
| Secure Score recommendations listed | 59 | 59 | 70 |
| Secure Score actions to address | 36 | 36 | 33 |

Key achievements:

- 57.35% Microsoft Secure Score recorded on December 8, 2026, up from 37.44% (+19.91 percentage points; 53.18% relative increase).
- 22.22% fewer outstanding Configuration Analyzer recommendations during the original remediation (18 to 14).
- 4/4 targeted anti-spam policy settings passed live PowerShell validation.
- 7 recommendations recorded as completed, representing 27 points in the exported Secure Score history; four correspond to the previously validated anti-spam changes (12 points).
- 4 PowerShell scripts executed, one anonymized directory user exported and 25 original evidence screenshots retained in the original assessment package.

Secure Score remained unchanged during immediate post-remediation measurement. The subsequent increase is an observed follow-up result, associated with recorded recommendation completions and changes in recommendation applicability, rather than a result attributable exclusively to manual remediation.

## Assessment workflow

1. Defined the lab scope and security control checklist.
2. Reviewed Entra ID user inventory, privileged roles, authentication policies, Security Defaults and MFA sign-in events.
3. Established a Microsoft Secure Score baseline and inspected Defender email security policies and Configuration Analyzer findings.
4. Documented gaps, prioritized risks and selected four anti-spam settings for remediation.
5. Implemented changes in the default inbound anti-spam policy and reassessed Configuration Analyzer.
6. Validated the saved settings with Exchange Online PowerShell, exported a sanitized directory inventory using Microsoft Graph and generated a remediation summary.
7. Produced an evidence register, risk register, remediation plan and final assessment report.
8. Conducted a follow-up Secure Score review on December 8, 2026.
9. Exported and analyzed 75 Secure Score history events to distinguish recommendation completions from changes in recommendation applicability.
10. Documented the follow-up findings separately from the original remediation and PowerShell validation results.

## Verified remediation

| Setting | Before | Live validated value | Result |
|---|---|---|---|
| High-confidence spam action | Move to Junk Email | Quarantine | Pass |
| Phishing message action | Move to Junk Email | Quarantine | Pass |
| Bulk email threshold | 7 | 6 | Pass |
| Quarantine retention | 15 days | 30 days | Pass |

Source: [Live anti-spam validation CSV](07-Scripts/Output/Anti-Spam-Policy-Validation.csv), collected December 7, 2026. Validation covers the default inbound policy only.

## Before-and-after evidence

| Baseline: 18 recommendations | After: 14 recommendations |
|---|---|
| ![Baseline Configuration Analyzer](03-Evidence/Before-Remediation/18-Configuration-Analyzer.png) | ![Post-remediation Configuration Analyzer](03-Evidence/After-Remediation/02-Configuration-Analyzer-After.png) |

[View live PowerShell policy validation evidence](03-Evidence/Automation-Validation/02-Automated-AntiSpam-Validation.png) · [View evidence register](03-Evidence/Sanitized-Screenshot-Checklist.md)

## Microsoft Secure Score — follow-up assessment

Observation date: December 8, 2026

| Metric | Result |
|---|---:|
| Original Secure Score | 37.44% |
| Immediate post-remediation Secure Score | 37.44% |
| Follow-up Secure Score | 57.35% (156/272) |
| Achieved points change | +77 (79 to 156) |
| Maximum achievable points change | +61 (211 to 272) |
| Listed recommendations | 70 |
| Actions to address | 33 |
| Absolute increase | 19.91 percentage points |
| Relative increase | 53.18% |
| History events reviewed | 75 |
| Recommendations recorded as completed | 7 |
| Points from recorded completions | 27 |

### Follow-up evidence

![Microsoft Secure Score — December 8, 2026](03-Evidence/After-Remediation/Follow-Up-2026-12-08/01-Secure-Score-Overview.png)

- [Secure Score history screenshot](03-Evidence/After-Remediation/Follow-Up-2026-12-08/04-Secure-Score-History.png)
- [Exported Secure Score history (CSV)](03-Evidence/After-Remediation/Follow-Up-2026-12-08/07-Secure-Score-History-2026-12-08.csv)
- [Follow-up evidence directory](03-Evidence/After-Remediation/Follow-Up-2026-12-08/)

- [Baseline reference (duplicate of E10)](03-Evidence/After-Remediation/Follow-Up-2026-12-08/02-Secure-Score-Baseline-Reference.png)
- [Detailed follow-up overview and points](03-Evidence/After-Remediation/Follow-Up-2026-12-08/03-Secure-Score-After.png)
- [Recommended actions](03-Evidence/After-Remediation/Follow-Up-2026-12-08/05-Secure-Score-Recommended-Actions.png)
- [Metrics and trends](03-Evidence/After-Remediation/Follow-Up-2026-12-08/06-Secure-Score-Metrics-and-Trends.png)

The follow-up directory contains six PNG files (five new distinct screenshots plus one duplicate baseline reference) and one CSV export.

### Secure Score history analysis

The exported history contains 75 events dated December 4–7, 2026 (UTC), all attributed to System. Seven events explicitly record recommendation completion:

| Date (UTC) | Security recommendation | Points gained |
|---|---|---:|
| Dec. 5 | Enable Data Loss Prevention (DLP) policies | 5 |
| Dec. 7 | Enable Microsoft Defender for Office 365 in SharePoint, OneDrive and Microsoft Teams | 5 |
| Dec. 7 | Enable Safe Documents for Office Clients | 5 |
| Dec. 7 | Configure high-confidence spam detection action | 5 |
| Dec. 7 | Configure phishing detection action | 5 |
| Dec. 7 | Retain spam in quarantine for 30 days | 1 |
| Dec. 7 | Configure email bulk complaint level (BCL) threshold to 6 or lower | 1 |
| | Total | 27 |

The four anti-spam recommendations account for 12 of these points and correspond to the settings previously validated through Exchange Online PowerShell. The other three recorded completions are not claimed as additional manual remediation.

The remaining 68 history events record changes in recommendation applicability, including identity-related controls. On December 7, eight newly relevant identity recommendations recorded 55 points in total, including administrator and all-user MFA, legacy authentication blocking, password expiration, sign-in and user risk policies, leaked-credential password changes and self-service password reset. These scoring events do not independently establish implementation or effective coverage of those controls.

The export does not include a daily overall Secure Score or maximum achievable points. FU-03 establishes the follow-up denominator of 272, up from 211, so the scoring basis changed. Consequently, it cannot establish the exact contribution of each event to the observed 19.91-percentage-point increase. The original Configuration Analyzer results have not been reassessed for this follow-up.

## PowerShell automation

| Script | Recorded execution result |
|---|---|
| [01 — Project structure validation](07-Scripts/01-Verify-ProjectStructure.ps1) | Historical run: 33/36. The uploaded inventory had 34/36 expected files; after correcting the two remaining filenames, all 36 original expected files are present in the reconciled package by offline inspection. No new PowerShell execution claimed. |
| [02 — Anti-spam policy validation](07-Scripts/02-Export-AntiSpamPolicy.ps1) | 4/4 live policy targets passed via Exchange Online. |
| [03 — Remediation summary](07-Scripts/03-Generate-RemediationSummary.ps1) | Calculated 22.22% reduction and zero percentage-point Secure Score change from documented inputs. |
| [04 — Entra user inventory](07-Scripts/04-Export-EntraUserInventory.ps1) | Exported one anonymized user via Microsoft Graph. |

See the [script execution guide](07-Scripts/README.md) and [generated outputs](07-Scripts/Output/). The cloud-connected scripts read configuration and directory data; they do not change security policies. Authentication and authorized read permissions are required. The summary generator uses documented measurements, not a live cloud query.

Follow-up note: The original script outputs remain historical evidence. The summary script correctly reported zero percentage-point Secure Score change at the time of the original assessment. The December 8 score was observed separately in Microsoft Defender; no new PowerShell execution is claimed for this follow-up.

## Project deliverables

| Deliverable | Description |
|---|---|
| [Project scope](01-Project-Scope/Project-Scope.md) | Objectives, boundaries and methodology |
| [Security control checklist](02-Security-Assessment/Security-Control-Checklist.xlsx) | Control assessment and evidence tracking |
| [Administrator MFA assessment](02-Security-Assessment/Administrator-MFA-Assessment.md) | Identity and authentication observations |
| [Defender assessment](02-Security-Assessment/Microsoft-Defender-Portal-Assessment.md) | Email security gaps and validation |
| [Evidence register](03-Evidence/Sanitized-Screenshot-Checklist.md) | E01–E25 and FU-01–FU-07 |
| [Risk register](04-Risk-Assessment/Risk-Register.xlsx) | Findings, risk ratings and residual actions |
| [Remediation plan](05-Remediation/Remediation-Plan.md) | Changes and follow-up recommendations |
| [Original final report (PDF)](06-Final-Report/Security-Assessment-Report.pdf) | Original assessment through December 7; preserved historical report |
| [Follow-up assessment report](06-Final-Report/Follow-Up-Security-Assessment-2026-12-08.md) | December 8 findings, history analysis and limitations |
| [PowerShell scripts](07-Scripts/) | Automation source code, instructions and outputs |
| [Follow-up assessment evidence](03-Evidence/After-Remediation/Follow-Up-2026-12-08/) | Dated Secure Score follow-up evidence |
| [Secure Score history export](03-Evidence/After-Remediation/Follow-Up-2026-12-08/07-Secure-Score-History-2026-12-08.csv) | Recommendation completion and applicability events |

## Tools and skills demonstrated

Microsoft 365 Business Premium · Microsoft Entra ID · Microsoft Defender · Exchange Online PowerShell · Microsoft Graph PowerShell · Microsoft Excel · VS Code · Git/GitHub

Security posture assessment, IAM and MFA review, privileged access review, sign-in log analysis, email security hardening, risk assessment, evidence collection, remediation validation, PowerShell automation and technical reporting.

## Limitations and next steps

- Individual MFA registration and effective recipient coverage remain unverified; directory inventory is not proof of either.
- Configuration drift history returned no data under the displayed filters.
- Secure Score remained at 37.44% immediately after remediation and increased to 57.35% on December 8. The December 8 Secure Score shows 70 listed actions (33 to address). The original 14 remaining Configuration Analyzer recommendations are a separate historical metric and were not reassessed.
- System-driven recommendation applicability changes and recorded completions are not proof of manual implementation. The exact contribution of individual events to the overall Secure Score increase cannot be determined from the exported history alone.
- Full points for identity recommendations do not establish individual MFA registration or effective Conditional Access coverage.
- No live mail-flow, attack-prevention or endpoint onboarding tests were performed. Neither the recommendation reduction nor the Secure Score increase is a measurement of breach probability.
- Residual priorities include impersonation protection, anti-phishing configuration, DKIM and applicable Outlook settings.
- Reassess current Configuration Analyzer findings and validate residual controls before reporting further remediation outcomes.
- Evidence and output files, including the follow-up CSV, must be reviewed for sensitive identifiers before public sharing.

## Author

Jayson M. Nati — Cybersecurity portfolio project focused on practical Microsoft 365 security assessment, remediation and automation.
