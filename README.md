# Microsoft 365 Security Assessment, Remediation & Automation

Personal cybersecurity laboratory | Jayson M. Nati | December 3–7, 2026

An MSP-style security assessment of a dedicated Microsoft 365 Business Premium trial tenant. The project demonstrates identity and access review, email security assessment, risk prioritization, targeted remediation, live policy validation, and PowerShell reporting. It is a personal lab, not a commercial client engagement.

## Key results

| Metric | Baseline | After remediation |
|---|---:|---:|
| Configuration Analyzer standard recommendations | 18 | 14 |
| Anti-spam recommendations | 4 | 0 |
| Anti-phishing recommendations | 12 | 12 |
| DKIM recommendations | 1 | 1 |
| Outlook recommendations | 1 | 1 |
| Microsoft Secure Score | 37.44% (79/211) | 37.44% (79/211) |

22.22% fewer outstanding Configuration Analyzer recommendations; 4/4 targeted policy settings passed live PowerShell validation.** Four automation scripts were executed, one anonymized directory user was exported, and 25 evidence screenshots are included in the final package. Secure Score did not increase at the time of measurement.

## Assessment workflow

1. Defined the lab scope and security control checklist.
2. Reviewed Entra ID user inventory, privileged roles, authentication policies, Security Defaults and MFA sign-in events.
3. Established a Microsoft Secure Score baseline and inspected Defender email security policies and Configuration Analyzer findings.
4. Documented gaps, prioritized risks and selected four anti-spam settings for remediation.
5. Implemented changes in the default inbound anti-spam policy and reassessed Configuration Analyzer.
6. Validated the saved settings with Exchange Online PowerShell, exported a sanitized directory inventory using Microsoft Graph and generated a remediation summary.
7. Produced an evidence register, risk register, remediation plan and final assessment report.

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

## PowerShell automation

| Script | Recorded execution result |
|---|---|
| [01 — Project structure validation](07-Scripts/01-Verify-ProjectStructure.ps1) | Historical run: 33/36; three file discrepancies corrected in final package, which contained 36/36 expected nonempty files on offline inspection. No new PowerShell result claimed. |
| [02 — Anti-spam policy validation](07-Scripts/02-Export-AntiSpamPolicy.ps1) | 4/4 live policy targets passed via Exchange Online. |
| [03 — Remediation summary](07-Scripts/03-Generate-RemediationSummary.ps1) | Calculated 22.22% reduction and zero percentage-point Secure Score change from documented inputs. |
| [04 — Entra user inventory](07-Scripts/04-Export-EntraUserInventory.ps1) | Exported one anonymized user via Microsoft Graph. |

See the [script execution guide](07-Scripts/README.md) and [generated outputs](07-Scripts/Output/). The cloud-connected scripts read configuration and directory data; they do not change security policies. Authentication and authorized read permissions are required. The summary generator uses documented measurements, not a live cloud query.

## Project deliverables

| Deliverable | Description |
|---|---|
| [Project scope](01-Project-Scope/Project-Scope.md) | Objectives, boundaries and methodology |
| [Security control checklist](02-Security-Assessment/Security-Control-Checklist.xlsx) | Control assessment and evidence tracking |
| [Administrator MFA assessment](02-Security-Assessment/Administrator-MFA-Assessment.md) | Identity and authentication observations |
| [Defender assessment](02-Security-Assessment/Microsoft-Defender-Portal-Assessment.md) | Email security gaps and validation |
| [Evidence register](03-Evidence/Sanitized-Screenshot-Checklist.md) | 25 planned evidence items |
| [Risk register](04-Risk-Assessment/Risk-Register.xlsx) | Findings, risk ratings and residual actions |
| [Remediation plan](05-Remediation/Remediation-Plan.md) | Changes and follow-up recommendations |
| [Final report (PDF)](06-Final-Report/Security-Assessment-Report.pdf) | Executive summary, results and limitations |
| [Final report (Word)](06-Final-Report/Security-Assessment-Report.docx) | Editable report |
| [PowerShell scripts](07-Scripts/) | Automation source code, instructions and outputs |

## Tools and skills demonstrated

Microsoft 365 Business Premium · Microsoft Entra ID · Microsoft Defender · Exchange Online PowerShell · Microsoft Graph PowerShell · Microsoft Excel · VS Code · Git/GitHub

Security posture assessment, IAM and MFA review, privileged access review, sign-in log analysis, email security hardening, risk assessment, evidence collection, remediation validation, PowerShell automation and technical reporting.

## Limitations and next steps

- Individual MFA registration and effective recipient coverage remain unverified; directory inventory is not proof of either.
- Configuration drift history returned no data under the displayed filters.
- Secure Score remained unchanged; its 59 listed actions (36 to address) are separate from the 14 remaining Configuration Analyzer recommendations.
- No live mail-flow, attack-prevention or endpoint onboarding tests were performed. The recommendation reduction is not a measurement of breach probability.
- Residual priorities include impersonation protection, anti-phishing configuration, DKIM and applicable Outlook settings.
- Evidence and output files must be reviewed for sensitive identifiers before public sharing.

## Author

Jayson M. Nati — Cybersecurity portfolio project focused on practical Microsoft 365 security assessment, remediation and automation.
