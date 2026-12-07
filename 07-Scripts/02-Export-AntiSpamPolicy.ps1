#requires -Version 5.1
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$AdminUPN)
$ErrorActionPreference = 'Stop'
$out = Join-Path $PSScriptRoot 'Output'
New-Item -ItemType Directory -Path $out -Force | Out-Null
$dest = Join-Path $out 'Anti-Spam-Policy-Validation.csv'
if (Test-Path $dest) { Remove-Item -LiteralPath $dest }
Import-Module ExchangeOnlineManagement -ErrorAction Stop
$connected = $false
try {
    Connect-ExchangeOnline -UserPrincipalName $AdminUPN -ShowBanner:$false -ErrorAction Stop
    $connected = $true
    $policy = Get-HostedContentFilterPolicy -Identity 'Default' -ErrorAction Stop
    $targets = [ordered]@{HighConfidenceSpamAction='Quarantine'; PhishSpamAction='Quarantine'; BulkThreshold='6'; QuarantineRetentionPeriod='30'}
    $rows = foreach ($name in $targets.Keys) {
        $prop = $policy.PSObject.Properties[$name]
        $actual = if ($null -ne $prop) { [string]$prop.Value } else { '' }
        $status = if ([string]::IsNullOrWhiteSpace($actual)) {'Unknown'} elseif ($actual -eq $targets[$name]) {'Pass'} else {'Fail'}
        [pscustomobject]@{Setting=$name; Actual=$actual; Target=$targets[$name]; Status=$status; CheckedUTC=[DateTime]::UtcNow.ToString('o')}
    }
    $rows | Export-Csv -LiteralPath $dest -NoTypeInformation -Encoding UTF8
    $rows | Format-Table Setting,Actual,Target,Status -AutoSize
    Write-Host "Target settings passed: $(@($rows | Where-Object Status -eq 'Pass').Count)/4"
    Write-Host 'Scope: default inbound policy only; no mail-flow or attack testing.'
} finally {
    if ($connected) { Disconnect-ExchangeOnline -Confirm:$false -ErrorAction SilentlyContinue }
}
