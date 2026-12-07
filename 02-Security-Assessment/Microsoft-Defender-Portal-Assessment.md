# Microsoft Defender assessment

M365-SA-001 | December 3–7, 2026 | Personal lab

## Baseline
Defender for Business onboarding page accessible (E09); endpoint coverage not assessed. Standard preset off (E12); default anti-phishing Always on, lowest priority (E13). Built-in protection displayed, licensing/coverage not verified. Analyzer E14 shows 18 recommendations; seven visible initially.

## Targeted remediation
| Risk | Setting | Before | Target | Baseline priority |
|---|---|---|---|---|
| R-005 | Phishing detection action | Move to Junk Email | Quarantine message | High |
| R-006 | High-confidence spam action | Move to Junk Email | Quarantine message | Medium |
| R-010 | Bulk email threshold | 7 | 6 | Low |
| R-011 | Quarantine retention | 15 days | 30 days | Low |

E18 confirms all four anti-spam recommendations cleared. E15–E17 are included; live Exchange export E23 confirms all four saved target values. No change to identity policies.

## Results
| Metric | Before | After |
|---|---:|---:|
| Standard Configuration Analyzer recommendations | 18 | 14 |
| Anti-spam | 4 | 0 |
| Anti-phishing | 12 | 12 |
| DKIM | 1 | 1 |
| Outlook | 1 | 1 |
| Secure Score | 37.44% | 37.44% |
| Secure Score points | 79/211 | 79/211 |

Four recommendations cleared (22.22% relative reduction); no measured Secure Score increase.

## Remaining gaps
E18 additionally shows impersonated user/domain actions set to No action, intelligence and impersonated-user tips false. E21 lists impersonation protection, phishing threshold, SharePoint/OneDrive protection and external calendar sharing recommendations. Evaluate applicable users/domains and licensing before changes; do not add recommendation impacts as a guaranteed score gain.

## Limitations
Individual MFA registration and effective recipient coverage remain unverified. Drift history returned zero rows under the displayed filters. Secure Score separately lists 59 actions, 36 to address; no score increase was measured. No live mail-flow test, endpoint onboarding, production engagement or attack simulation was performed. Review all screenshots and outputs for sensitive information before public upload.

## References
https://learn.microsoft.com/en-us/defender-office-365/anti-spam-policies-configure
https://learn.microsoft.com/en-us/defender-office-365/configuration-analyzer-for-security-policies
https://learn.microsoft.com/en-us/defender-xdr/microsoft-secure-score


## Automation validation — December 7, 2026
| Script | Recorded result | Evidence |
|---|---|---|
| 01 — Structure | 33/36 at execution; three packaging discrepancies corrected during documentation revision; not rerun | E22; Project-Validation.txt |
| 02 — Exchange Online | 4/4 live default inbound policy targets passed | E23; Anti-Spam-Policy-Validation.csv |
| 03 — Summary | 18 to 14; 22.22% reduction; score delta 0 percentage points; documented inputs, not a cloud query | E24; Remediation-Summary.csv / .txt |
| 04 — Microsoft Graph | One directory user exported as User-001 | E25; Entra-User-Inventory-Sanitized.csv |

All output files are in `07-Scripts/Output/`. The Exchange check (02:45 UTC) confirms Quarantine for high-confidence spam and phishing, bulk threshold 6, retention 30 days. The Graph export (03:24 UTC) confirms one user, not MFA registration or role coverage. Original output files are preserved. The corrected package has all 36 expected nonempty files by offline inventory; a new PowerShell run is not claimed.
