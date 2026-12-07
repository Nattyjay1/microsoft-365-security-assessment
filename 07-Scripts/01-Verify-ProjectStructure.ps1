#requires -Version 5.1
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $PSScriptRoot 'Output'
New-Item -ItemType Directory -Path $out -Force | Out-Null
$required = @(
    '01-Project-Scope/Project-Scope.md'
    '02-Security-Assessment/Security-Control-Checklist.xlsx'
    '02-Security-Assessment/Administrator-MFA-Assessment.md'
    '02-Security-Assessment/Microsoft-Defender-Portal-Assessment.md'
    '03-Evidence/Sanitized-Screenshot-Checklist.md'
    '04-Risk-Assessment/Risk-Register.xlsx'
    '05-Remediation/Remediation-Plan.md'
    '06-Final-Report/Security-Assessment-Report.pdf'
    'README.md'
    '.gitignore'
    '07-Scripts/01-Verify-ProjectStructure.ps1'
    '07-Scripts/02-Export-AntiSpamPolicy.ps1'
    '07-Scripts/03-Generate-RemediationSummary.ps1'
    '07-Scripts/04-Export-EntraUserInventory.ps1'
    '07-Scripts/README.md'
)
$before = @('Admin-Role-Assignment.png','03-Security-Defaults.png','05-Authentication-Methods-Policy.png','07-Sign-In-Events.png','08-Admin-MFA-Authentication-Failure.png','09-Admin-MFA-Authentication-Success.png','12-MFA-Registration-Reassessment.png','13-Initial-User-Inventory.png','14-Secure-Score-Baseline.png','15-Security-Recommendations.png','16-Preset-Security-Policies.png','17-Anti-Phishing.png','18-Configuration-Analyzer.png')
$after = @('01-Anti-Spam-Policy-Remediated.png','01B-Bulk-Email-Threshold.png','01C-Quarantine-Retention.png','02-Configuration-Analyzer-After.png','03-Configuration-Drift-History.png','04-Secure-Score-After.png','05-Security-Recommendations-After.png')
$required += @($before | ForEach-Object { "03-Evidence/Before-Remediation/$_" })
$required += @($after | ForEach-Object { "03-Evidence/After-Remediation/$_" })
$required += '03-Evidence/Portal-Exploration/01-Microsoft-Defender-Homepage.png'
$passed = 0
$lines = @('PROJECT STRUCTURE VALIDATION', "UTC: $([DateTime]::UtcNow.ToString('o'))")
foreach ($file in $required) {
    $path = Join-Path $root $file
    if ((Test-Path -LiteralPath $path -PathType Leaf) -and ((Get-Item -LiteralPath $path).Length -gt 0)) {
        $passed++; $line = "[PASS] $file"; Write-Host $line -ForegroundColor Green
    } else { $line = "[MISSING OR EMPTY] $file"; Write-Host $line -ForegroundColor Yellow }
    $lines += $line
}
$lines += "Files present: $passed/$($required.Count)"
$lines += "Missing or empty: $($required.Count - $passed)"
$lines += 'Checks existence and nonzero size only; not content or sanitization.'
$lines | Set-Content -LiteralPath (Join-Path $out 'Project-Validation.txt') -Encoding UTF8
$lines[-3..-1] | ForEach-Object { Write-Host $_ }
