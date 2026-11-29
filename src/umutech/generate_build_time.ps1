param(
    [string]$OutPath
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

if (-not $OutPath) { Exit-PSHostProcess }

$now = Get-Date
$content = @"
#define BUILD_YEAR $($now.Year)
#define BUILD_MONTH $($now.Month)
#define BUILD_DAY $($now.Day)
#define BUILD_HOUR $($now.Hour)

"@

$content | Out-File -FilePath $OutPath -Encoding utf8 -NoNewline
