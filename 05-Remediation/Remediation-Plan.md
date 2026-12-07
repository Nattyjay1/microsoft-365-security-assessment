# Remediation plan and validation log

December 6, 2026 | Lab administrator

## Completed analyzer and live policy validation
| Risk | Setting | Before | Target | Baseline priority |
|---|---|---|---|---|
| R-005 | Phishing detection action | Move to Junk Email | Quarantine message | High |
| R-006 | High-confidence spam action | Move to Junk Email | Quarantine message | Medium |
| R-010 | Bulk email threshold | 7 | 6 | Low |
| R-011 | Quarantine retention | 15 days | 30 days | Low |

Change method: default inbound anti-spam policy, edit message actions and bulk threshold, save, refresh analyzer. E14 and E18 establish four recommendations cleared. E15–E17 included; E23 and the Exchange CSV directly verify saved values. No functional mail-flow tests. Rollback if necessary: restore the recorded prior values in the same lab policy; verify saved values and analyzer, document any exceptions. More aggressive filtering may quarantine legitimate mail; review quarantine and release only after inspection.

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

## Residual actions
- R-001/R-002: verify individual MFA methods and full sign-in details; preserve working admin session.
- R-003: plan separate everyday/admin identities and tested recovery access.
- R-004/R-007/R-008/R-009: verify effective email coverage, evaluate Standard preset and impersonation protection for eligible users/domains. Avoid double-counting overlapping gaps.
- Review the remaining 14 analyzer recommendations and 36 Secure Score actions to address; assess applicability before changes.
- Recheck Secure Score after sync if convenient; do not claim improvement unless measured.

Individual MFA registration and effective recipient coverage remain unverified. Drift history returned zero rows under the displayed filters. Secure Score separately lists 59 actions, 36 to address; no score increase was measured. No live mail-flow test, endpoint onboarding, production engagement or attack simulation was performed. Review all screenshots and outputs for sensitive information before public upload.


## Automation validation — December 7, 2026
| Script | Recorded result | Evidence |
|---|---|---|
| 01 — Structure | 33/36 at execution; three packaging discrepancies corrected during documentation revision; not rerun | E22; Project-Validation.txt |
| 02 — Exchange Online | 4/4 live default inbound policy targets passed | E23; Anti-Spam-Policy-Validation.csv |
| 03 — Summary | 18 to 14; 22.22% reduction; score delta 0 percentage points; documented inputs, not a cloud query | E24; Remediation-Summary.csv / .txt |
| 04 — Microsoft Graph | One directory user exported as User-001 | E25; Entra-User-Inventory-Sanitized.csv |

All output files are in `07-Scripts/Output/`. The Exchange check (02:45 UTC) confirms Quarantine for high-confidence spam and phishing, bulk threshold 6, retention 30 days. The Graph export (03:24 UTC) confirms one user, not MFA registration or role coverage. Original output files are preserved. The corrected package has all 36 expected nonempty files by offline inventory; a new PowerShell run is not claimed.
