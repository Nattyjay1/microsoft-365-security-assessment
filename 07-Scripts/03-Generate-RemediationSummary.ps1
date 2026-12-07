#requires -Version 5.1
[CmdletBinding()]
param(
    [ValidateRange(0,1000000)][int]$BeforeRecommendations=18,
    [ValidateRange(0,1000000)][int]$AfterRecommendations=14,
    [ValidateRange(0,100)][decimal]$BeforeSecureScore=37.44,
    [ValidateRange(0,100)][decimal]$AfterSecureScore=37.44
)
$ErrorActionPreference = 'Stop'
$out = Join-Path $PSScriptRoot 'Output'
New-Item -ItemType Directory -Path $out -Force | Out-Null
$change = $BeforeRecommendations - $AfterRecommendations
$reduction = if ($BeforeRecommendations -gt 0) { [math]::Round(100.0 * $change / $BeforeRecommendations,2) } else { 'N/A' }
$delta = [math]::Round($AfterSecureScore - $BeforeSecureScore,2)
$row = [pscustomobject]@{Source='Manually supplied assessment measurements'; BaselineDate='2026-12-06'; BeforeRecommendations=$BeforeRecommendations; AfterRecommendations=$AfterRecommendations; NetReduction=$change; ReductionPercent=$reduction; BeforeSecureScore=$BeforeSecureScore; AfterSecureScore=$AfterSecureScore; ScoreChangePercentagePoints=$delta; GeneratedUTC=[DateTime]::UtcNow.ToString('o')}
$row | Export-Csv -LiteralPath (Join-Path $out 'Remediation-Summary.csv') -NoTypeInformation -Encoding UTF8
$lines = @('REMEDIATION SUMMARY','Source: documented measurements, not a live cloud query.',"Recommendations before: $BeforeRecommendations","Recommendations after: $AfterRecommendations","Net reduction: $change","Reduction percent: $reduction","Secure Score before: $BeforeSecureScore%","Secure Score after: $AfterSecureScore%","Score change (percentage points): $delta",'Counts do not measure breach probability or prove mail-flow effectiveness.')
$lines | Set-Content -LiteralPath (Join-Path $out 'Remediation-Summary.txt') -Encoding UTF8
$lines | ForEach-Object { Write-Host $_ }
