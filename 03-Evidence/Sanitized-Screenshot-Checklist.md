# Evidence register — December 7, 2026

All 25 original PNG evidence files are present in the reconciled inventory after correcting E09 and E11 filenames. Inclusion is not proof of content or redaction review. E22 records the historical 33/36 check, not a fresh successful run.

| ID | File | Meaning | Status |
|---|---|---|---|
| E01 | [Admin-Role-Assignment.png](Before-Remediation/Admin-Role-Assignment.png) | Global Administrator role | Included |
| E02 | [05-Authentication-Methods-Policy.png](Before-Remediation/05-Authentication-Methods-Policy.png) | Authenticator allowed for all | Included |
| E03 | [03-Security-Defaults.png](Before-Remediation/03-Security-Defaults.png) | Security Defaults enabled | Included |
| E04 | [12-MFA-Registration-Reassessment.png](Before-Remediation/12-MFA-Registration-Reassessment.png) | Filtered report empty; earlier unfiltered report also empty | Included |
| E05 | [13-Initial-User-Inventory.png](Before-Remediation/13-Initial-User-Inventory.png) | One member account | Included |
| E06 | [07-Sign-In-Events.png](Before-Remediation/07-Sign-In-Events.png) | Interactive sign-ins available | Included |
| E07 | [08-Admin-MFA-Authentication-Failure.png](Before-Remediation/08-Admin-MFA-Authentication-Failure.png) | Mobile MFA step unsuccessful | Included |
| E08 | [09-Admin-MFA-Authentication-Success.png](Before-Remediation/09-Admin-MFA-Authentication-Success.png) | Previously satisfied step succeeded | Included |
| E09 | [01-Microsoft-Defender-Homepage.png](Portal-Exploration/01-Microsoft-Defender-Homepage.png) | Portal access; onboarding not verified | Included |
| E10 | [14-Secure-Score-Baseline.png](Before-Remediation/14-Secure-Score-Baseline.png) | 37.44%; 79/211 | Included |
| E11 | [15-Security-Recommendations.png](Before-Remediation/15-Security-Recommendations.png) | Baseline recommended actions | Included |
| E12 | [16-Preset-Security-Policies.png](Before-Remediation/16-Preset-Security-Policies.png) | Standard preset off | Included |
| E13 | [17-Anti-Phishing.png](Before-Remediation/17-Anti-Phishing.png) | Default policy always on | Included |
| E14 | [18-Configuration-Analyzer.png](Before-Remediation/18-Configuration-Analyzer.png) | 18 recommendations | Included |
| E15 | [01-Anti-Spam-Policy-Remediated.png](After-Remediation/01-Anti-Spam-Policy-Remediated.png) | Saved quarantine actions | Included |
| E16 | [01B-Bulk-Email-Threshold.png](After-Remediation/01B-Bulk-Email-Threshold.png) | Saved threshold 6 | Included |
| E17 | [01C-Quarantine-Retention.png](After-Remediation/01C-Quarantine-Retention.png) | Saved retention 30 days | Included |
| E18 | [02-Configuration-Analyzer-After.png](After-Remediation/02-Configuration-Analyzer-After.png) | 14 recommendations; anti-spam absent | Included |
| E19 | [03-Configuration-Drift-History.png](After-Remediation/03-Configuration-Drift-History.png) | No data; not change proof | Included |
| E20 | [04-Secure-Score-After.png](After-Remediation/04-Secure-Score-After.png) | 37.44%; 79/211; 36 to address | Included |
| E21 | [05-Security-Recommendations-After.png](After-Remediation/05-Security-Recommendations-After.png) | 59 listed; last synced Dec 5 | Included |
| E22 | [01-Project-Structure-Validation.png](Automation-Validation/01-Project-Structure-Validation.png) | Historical 33/36 file validation | Included |
| E23 | [02-Automated-AntiSpam-Validation.png](Automation-Validation/02-Automated-AntiSpam-Validation.png) | Live 4/4 policy targets | Included |
| E24 | [03-Remediation-Summary.png](Automation-Validation/03-Remediation-Summary.png) | Calculated remediation metrics | Included |
| E25 | [04-Entra-User-Inventory-Export.png](Automation-Validation/04-Entra-User-Inventory-Export.png) | One anonymized directory user | Included |

Before publication, inspect every image for UPNs, tenant IDs, IP addresses, tokens, request IDs and personal data. Use opaque redaction. No missing evidence is fabricated.

---

## Follow-Up Assessment Evidence

Assessment date: December 8, 2026  
Type: Post-remediation security posture monitoring

The original evidence is preserved. FU-02 is a duplicate of E10 retained as a clearly labeled reference; it is not a new history screenshot.

| Evidence ID | File | Description | Status |
|---|---|---|---|
| FU-01 | [01-Secure-Score-Overview.png](After-Remediation/Follow-Up-2026-12-08/01-Secure-Score-Overview.png) | Secure Score overview: 57.35%. | Included |
| FU-02 | [02-Secure-Score-Baseline-Reference.png](After-Remediation/Follow-Up-2026-12-08/02-Secure-Score-Baseline-Reference.png) | Byte-identical duplicate of E10; historical baseline 37.44% (79/211), not history. | Included — duplicate of E10 |
| FU-03 | [03-Secure-Score-After.png](After-Remediation/Follow-Up-2026-12-08/03-Secure-Score-After.png) | 57.35% (156/272); 33 actions to address. | Included |
| FU-04 | [04-Secure-Score-History.png](After-Remediation/Follow-Up-2026-12-08/04-Secure-Score-History.png) | Secure Score history graph and activity. | Included |
| FU-05 | [05-Secure-Score-Recommended-Actions.png](After-Remediation/Follow-Up-2026-12-08/05-Secure-Score-Recommended-Actions.png) | 70 listed Secure Score recommendations. | Included |
| FU-06 | [06-Secure-Score-Metrics-and-Trends.png](After-Remediation/Follow-Up-2026-12-08/06-Secure-Score-Metrics-and-Trends.png) | Follow-up metrics and trends. | Included |
| FU-07 | [07-Secure-Score-History-2026-12-08.csv](After-Remediation/Follow-Up-2026-12-08/07-Secure-Score-History-2026-12-08.csv) | 75 system-attributed events: 7 completions, 68 applicability events. | Included |

### Follow-up results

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

On December 8, 2026, Microsoft Defender displayed Secure Score of 57.35% (156/272), compared with 37.44% (79/211) at baseline and immediate post-remediation. This is an increase of 19.91 percentage points (53.18% relative, calculated from displayed percentages). Achieved points increased by 77 and maximum achievable points by 61. The follow-up showed 70 listed Secure Score recommendations and 33 actions to address, versus 59 and 36 originally. Configuration Analyzer was not reassessed; its original 18-to-14 reduction (22.22%) remains historical.

The history export contains 75 system-attributed events (December 4–7 UTC): 7 recorded completions worth 27 points and 68 applicability events. Four completions correspond to the previously validated anti-spam changes (12 points). The changing score denominator and applicability events mean the entire increase cannot be attributed to manual remediation. No additional policy implementation, control coverage validation or PowerShell execution is claimed. Original control and risk statuses remain unchanged pending independent reassessment.

Evidence inventory: 25 original PNGs + 6 follow-up PNGs (5 new distinct screenshots and 1 baseline duplicate) = 31 PNG files, plus 1 follow-up CSV. Inclusion does not establish complete redaction.

See the [follow-up report](../06-Final-Report/Follow-Up-Security-Assessment-2026-12-08.md) and [control checklist](../02-Security-Assessment/Security-Control-Checklist.xlsx).
