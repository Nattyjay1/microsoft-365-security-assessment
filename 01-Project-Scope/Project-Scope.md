# Microsoft 365 Security Posture, Gap Assessment & Remediation

**M365-SA-001 | Jayson M. Nati | December 3–7, 2026**

Independent personal test tenant (JN Cybersecurity Lab); fictional MSP scenario, not a commercial client.

## Objective and scope
Review identity, privileged access, authentication logs, email policy and security posture. Track original 15 controls: seven baseline priority controls C-01, C-02, C-03, C-06, C-08, C-11, C-15; eight deferred. Add supplemental anti-spam control S-01 and validate four targeted recommendations. No production changes.

## Method
Baseline screenshots; compare Microsoft recommendations; prioritize risks; change only default inbound anti-spam settings; validate with refreshed analyzer and read-only PowerShell; measure score; report residual risk. Pass means evidence meets a narrow defined criterion; Partial means incomplete coverage; Not Assessed means insufficient evidence or deferred.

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

## Exclusions and limitations
Individual MFA registration and effective recipient coverage remain unverified. Drift history returned zero rows under the displayed filters. Secure Score separately lists 59 actions, 36 to address; no score increase was measured. No live mail-flow test, endpoint onboarding, production engagement or attack simulation was performed. Review all screenshots and outputs for sensitive information before public upload.

## Deliverables
Control checklist, evidence register, MFA and Defender assessments, risk register, remediation plan, report and README. Private interview notes kept outside repository.


## Automation validation — December 7, 2026
| Script | Recorded result | Evidence |
|---|---|---|
| 01 — Structure | 33/36 at execution; three packaging discrepancies corrected during documentation revision; not rerun | E22; Project-Validation.txt |
| 02 — Exchange Online | 4/4 live default inbound policy targets passed | E23; Anti-Spam-Policy-Validation.csv |
| 03 — Summary | 18 to 14; 22.22% reduction; score delta 0 percentage points; documented inputs, not a cloud query | E24; Remediation-Summary.csv / .txt |
| 04 — Microsoft Graph | One directory user exported as User-001 | E25; Entra-User-Inventory-Sanitized.csv |

All output files are in `07-Scripts/Output/`. The Exchange check (02:45 UTC) confirms Quarantine for high-confidence spam and phishing, bulk threshold 6, retention 30 days. The Graph export (03:24 UTC) confirms one user, not MFA registration or role coverage. Original output files are preserved. The corrected package has all 36 expected nonempty files by offline inventory; a new PowerShell run is not claimed.
