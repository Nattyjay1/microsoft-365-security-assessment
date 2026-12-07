#requires -Version 5.1
[CmdletBinding()]
param([Parameter(Mandatory=$true)][guid]$TenantId)
$ErrorActionPreference = 'Stop'
$out = Join-Path $PSScriptRoot 'Output'
New-Item -ItemType Directory -Path $out -Force | Out-Null
$dest = Join-Path $out 'Entra-User-Inventory-Sanitized.csv'
if (Test-Path $dest) { Remove-Item -LiteralPath $dest }
Import-Module Microsoft.Graph.Authentication -ErrorAction Stop
Import-Module Microsoft.Graph.Users -ErrorAction Stop
$connected = $false
try {
    Connect-MgGraph -TenantId $TenantId.ToString() -Scopes 'User.ReadBasic.All' -ContextScope Process -NoWelcome -ErrorAction Stop | Out-Null
    $connected = $true
    if ((Get-MgContext).TenantId -ne $TenantId.ToString()) { throw 'Connected tenant does not match requested tenant.' }
    $users = @(Get-MgUser -All -Property 'id' -ErrorAction Stop)
    # Deliberately do not export real IDs, names, email, or UPN.
    $rows = for ($i=0; $i -lt $users.Count; $i++) {
        [pscustomobject]@{UserAlias=('User-{0:D3}' -f ($i+1)); RecordType='Directory user'; CollectedUTC=[DateTime]::UtcNow.ToString('o')}
    }
    if ($users.Count -gt 0) { $rows | Export-Csv -LiteralPath $dest -NoTypeInformation -Encoding UTF8; $rows | Format-Table -AutoSize }
    else { '"UserAlias","RecordType","CollectedUTC"' | Set-Content -LiteralPath $dest -Encoding UTF8 }
    Write-Host "Directory users retrieved: $($users.Count)"
    Write-Host 'Aliases are run-local; MFA, roles and account status are not assessed by this script.'
} finally {
    if ($connected) { Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null }
}
