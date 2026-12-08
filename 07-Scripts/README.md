# PowerShell automation | Microsoft 365 security lab

Four scripts supplement the original December 3–7, 2026 assessment. Scripts 01 and 03 run locally; 02 and 04 query the authorized personal lab only. No script modifies tenant security policies. Graph sign-in may request consent to delegated directory read access. Outputs are generated only when you run the scripts; no sample output is represented as live evidence.

## 1. Install and run (Windows 11 / VS Code)

Extract the ZIP and copy the `07-Scripts` folder into `C:\Projects\Microsoft-365-Security-Assessment`. Open that project in VS Code, select Terminal > New Terminal, and use PowerShell. Prefer a current supported PowerShell 7 release for cloud modules; Windows PowerShell 5.1 can run local scripts. Check `$PSVersionTable.PSVersion`.

Review the scripts first. If Windows blocks trusted downloaded scripts, unblock only these four reviewed files, then use a process-only policy (subject to organization policy):

```powershell
Set-Location 'C:\Projects\Microsoft-365-Security-Assessment'
Get-ChildItem .\07-Scripts\*.ps1 | Unblock-File
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
```

Do not override enforced organizational policies. No administrator elevation is needed for CurrentUser module installation.

### Run local scripts first

```powershell
.\07-Scripts\01-Verify-ProjectStructure.ps1
.\07-Scripts\03-Generate-RemediationSummary.ps1
```

01 checks 36 nonempty required files (21 screenshots + 10 existing project files + 5 script files). The editable Word report, interview notes and automation screenshots are optional and not counted. Missing items are reported; no files are created to simulate evidence. 03 calculates the documented original baseline and immediate post-remediation results: 18 to 14, net reduction 4, 22.22%, Secure Score 37.44% to 37.44%, 0 percentage points. This is arithmetic on supplied observations, not live verification.

### Run live anti-spam validation

Use a fresh PowerShell terminal, repeat the project directory and process-only policy commands if necessary, then:

```powershell
Install-Module ExchangeOnlineManagement -Scope CurrentUser
$upn = Read-Host 'Enter your lab administrator UPN'
.\07-Scripts\02-Export-AntiSpamPolicy.ps1 -AdminUPN $upn
```

Accept the NuGet provider prompt if needed and approve PSGallery installation only after checking the repository. Sign in to the lab account with MFA. Requires active Exchange Online service and permission to read the default hosted content filter policy. Expected target values: HighConfidenceSpamAction=Quarantine, PhishSpamAction=Quarantine, BulkThreshold=6, QuarantineRetentionPeriod=30. Each actual value is compared independently; failures and unavailable values are not marked Pass. If the cmdlet cannot run, record the limitation rather than expanding permissions unnecessarily. This validates the default policy only, not effective coverage of all recipients.

### Run optional live Entra inventory

```powershell
Install-Module Microsoft.Graph.Authentication -Scope CurrentUser
Install-Module Microsoft.Graph.Users -Scope CurrentUser
$tenant = Read-Host 'Enter your lab tenant ID from Entra Overview'
.\07-Scripts\04-Export-EntraUserInventory.ps1 -TenantId $tenant
```

Use the authorized lab account and approve only the requested delegated User.ReadBasic.All permission if authorized. If consent is blocked, stop and record the limitation. No application registration or client secret is required. Expect one user if the tenant inventory has not changed; actual count may differ. The export contains synthetic run-local aliases only, not real names, IDs or email addresses. This is not an MFA or privileged role audit.

## 2. Outputs

All outputs are written to `07-Scripts/Output/` (created at runtime). Files with the same names are replaced; preserve a prior run separately if needed. A failed cloud query must not be treated as successful evidence.

| Script | Output | Expected result |
|---|---|---|
| 01 | Project-Validation.txt | 36/36 if all files present |
| 02 | Anti-Spam-Policy-Validation.csv | 4/4 Pass if live targets match |
| 03 | Remediation-Summary.csv and .txt | 4 fewer recommendations; 22.22% reduction; score delta 0 |
| 04 | Entra-User-Inventory-Sanitized.csv | Actual user count with aliases |

## 3. Evidence screenshots

Create folder: `New-Item -ItemType Directory -Force .\03-Evidence\Automation-Validation`.

After each actual successful run, capture the result portion of the VS Code terminal with Win+Shift+S. Do not capture sign-in prompts, commands containing UPNs or tenant IDs, tokens, full local paths containing personal names, or error details with identifiers. Use opaque redaction, save PNG, reopen to review. Retain actual failures as limitations if useful; never substitute mock results.

| Filename | Capture |
|---|---|
| 01-Project-Structure-Validation.png | Final present/missing count |
| 02-Automated-AntiSpam-Validation.png | Four actual vs target rows and pass count |
| 03-Remediation-Summary.png | Computed recommendation reduction and unchanged score |
| 04-Entra-User-Inventory-Export.png | Aliases and actual count |

All four belong under `03-Evidence/Automation-Validation/`. Review generated CSV/TXT files before staging in Git. Keep private/raw material outside the repository. Do not claim successful automation on your resume until you have executed the relevant script.

## 4. References

- https://learn.microsoft.com/en-us/powershell/exchange/connect-to-exchange-online-powershell
- https://learn.microsoft.com/en-us/defender-office-365/anti-spam-policies-configure
- https://learn.microsoft.com/en-us/powershell/module/exchangepowershell/set-hostedcontentfilterpolicy
- https://learn.microsoft.com/en-us/powershell/module/microsoft.graph.users/get-mguser
- https://learn.microsoft.com/en-us/microsoft-365/enterprise/view-user-accounts-with-powershell

## 5. Validation limits

Scripts were authored and statically reviewed, not executed against your tenant or tested in a PowerShell runtime in the authoring environment. If installation or connection fails, proceed with local automation and document the blocker. No fabricated execution logs are included.


## 6. December 8 follow-up and historical outputs

The original script execution records are retained unchanged. E22 and Project-Validation.txt record 33/36 at the historical run; offline reconciliation of the two remaining filename discrepancies confirms 36/36 original expected nonempty files. Script 01 still checks only its original inventory and does not count the new follow-up evidence. Do not rerun scripts merely to replace historical outputs. Script 03 correctly records 37.44% to 37.44% for the original measurement; the later 57.35% (156/272) was observed separately in Defender. No new PowerShell execution is claimed. See the [follow-up report](../06-Final-Report/Follow-Up-Security-Assessment-2026-12-08.md) and [evidence register](../03-Evidence/Sanitized-Screenshot-Checklist.md).
