# Microsoft 365 Security Assessment — Follow-up report

**M365-SA-001 | Jayson M. Nati | December 8, 2026**  
**Environment:** Independent Microsoft 365 Business Premium personal lab  
**Type:** Post-remediation monitoring; addendum to the original assessment

## 1. Executive summary

On December 8, 2026, Microsoft Defender displayed Secure Score of **57.35% (156/272)**, compared with **37.44% (79/211)** at baseline and immediate post-remediation. This is an increase of **19.91 percentage points** (53.18% relative, calculated from displayed percentages). Achieved points increased by 77 and maximum achievable points by 61. The follow-up showed 70 listed Secure Score recommendations and 33 actions to address, versus 59 and 36 originally. Configuration Analyzer was not reassessed; its original 18-to-14 reduction (22.22%) remains historical.

The history export contains 75 system-attributed events (December 4–7 UTC): 7 recorded completions worth 27 points and 68 applicability events. Four completions correspond to the previously validated anti-spam changes (12 points). The changing score denominator and applicability events mean the entire increase cannot be attributed to manual remediation. No additional policy implementation, control coverage validation or PowerShell execution is claimed. Original control and risk statuses remain unchanged pending independent reassessment.

## 2. Observed results

| Metric | Baseline | Immediate post-remediation | Dec. 8 follow-up |
|---|---:|---:|---:|
| Microsoft Secure Score | 37.44% | 37.44% | 57.35% |
| Achieved points | 79 | 79 | 156 |
| Maximum achievable points | 211 | 211 | 272 |
| Listed Secure Score recommendations | 59 | 59 | 70 |
| Actions to address | 36 | 36 | 33 |
| Standard Configuration Analyzer recommendations | 18 | 14 | Not reassessed |
| Anti-spam recommendations | 4 | 0 | Not reassessed |
| Anti-phishing recommendations | 12 | 12 | Not reassessed |
| DKIM recommendations | 1 | 1 | Not reassessed |
| Outlook recommendations | 1 | 1 | Not reassessed |

## 3. History analysis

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

The export does not include a daily overall Secure Score or maximum achievable points. FU-03 separately establishes the follow-up denominator of 272. Consequently, it cannot establish the exact contribution of each event to the observed 19.91-percentage-point increase. The original Configuration Analyzer results have not been reassessed for this follow-up.


## 4. Evidence index

| ID | File | Interpretation |
|---|---|---|
| FU-01 | [01-Secure-Score-Overview.png](../03-Evidence/After-Remediation/Follow-Up-2026-12-08/01-Secure-Score-Overview.png) | Secure Score overview: 57.35%. |
| FU-02 | [02-Secure-Score-Baseline-Reference.png](../03-Evidence/After-Remediation/Follow-Up-2026-12-08/02-Secure-Score-Baseline-Reference.png) | Byte-identical duplicate of E10; historical baseline 37.44% (79/211), not history. |
| FU-03 | [03-Secure-Score-After.png](../03-Evidence/After-Remediation/Follow-Up-2026-12-08/03-Secure-Score-After.png) | 57.35% (156/272); 33 actions to address. |
| FU-04 | [04-Secure-Score-History.png](../03-Evidence/After-Remediation/Follow-Up-2026-12-08/04-Secure-Score-History.png) | Secure Score history graph and activity. |
| FU-05 | [05-Secure-Score-Recommended-Actions.png](../03-Evidence/After-Remediation/Follow-Up-2026-12-08/05-Secure-Score-Recommended-Actions.png) | 70 listed Secure Score recommendations. |
| FU-06 | [06-Secure-Score-Metrics-and-Trends.png](../03-Evidence/After-Remediation/Follow-Up-2026-12-08/06-Secure-Score-Metrics-and-Trends.png) | Follow-up metrics and trends. |
| FU-07 | [07-Secure-Score-History-2026-12-08.csv](../03-Evidence/After-Remediation/Follow-Up-2026-12-08/07-Secure-Score-History-2026-12-08.csv) | 75 system-attributed events: 7 completions, 68 applicability events. |

Six PNG files are retained (five new distinct screenshots and one baseline duplicate), plus one CSV. The original 25 PNGs remain unchanged apart from filename corrections. All 36 original expected files are present after reconciliation by offline inventory, not a new PowerShell run. Original script outputs and the PDF remain historical evidence.

## 5. Limitations and residual actions

- No additional manual remediation or current Configuration Analyzer assessment is claimed. The four original default inbound anti-spam targets passed live validation on December 7; effective recipient coverage and mail-flow behavior were not tested.
- Individual MFA registration, privileged access coverage and effective Conditional Access remain unverified. Scoring events do not close corresponding risk/control records.
- Review impersonation protection, phishing thresholds, DKIM, external forwarding, application consent and applicable Outlook settings before further changes. The original risk register is retained pending verification.
- The change in score denominator prevents assigning the full improvement to individual policy changes. Secure Score is not a direct measure of breach probability.
- Review all public screenshots and CSVs for account and tenant identifiers before GitHub publication.

## 6. Related documents

- [Original final report (PDF)](Security-Assessment-Report.pdf) — historical December 3–7 assessment.
- [Root README](../README.md)
- [Evidence register](../03-Evidence/Sanitized-Screenshot-Checklist.md)
- [Control checklist](../02-Security-Assessment/Security-Control-Checklist.xlsx) — original controls plus follow-up worksheet.
- [Defender assessment](../02-Security-Assessment/Microsoft-Defender-Portal-Assessment.md)
- [Administrator MFA assessment](../02-Security-Assessment/Administrator-MFA-Assessment.md)
- [Risk register](../04-Risk-Assessment/Risk-Register.xlsx) — original assessment statuses.
- [Remediation plan](../05-Remediation/Remediation-Plan.md)
- [PowerShell guide](../07-Scripts/README.md)
