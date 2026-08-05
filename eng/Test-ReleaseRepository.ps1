[CmdletBinding()]
param([string]$Root = "")

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($Root)) { $Root = Join-Path $PSScriptRoot ".." }
$Root = [IO.Path]::GetFullPath($Root)
$stablePointers = @(Get-ChildItem -LiteralPath (Join-Path $Root "channels\stable") -File |
    Where-Object Extension -eq '.json')
if ($stablePointers.Count) { throw "Stable publication is disabled; remove stable JSON pointers." }

$betaPath = Join-Path $Root "channels\beta\current.json"
if (!(Test-Path -LiteralPath $betaPath -PathType Leaf)) {
    Write-Output "RELEASE_REPOSITORY_OK beta=unpublished stable=disabled"
    exit 0
}
$catalog = Get-Content -LiteralPath $betaPath -Raw | ConvertFrom-Json
if ($catalog.schemaVersion -ne 2) { throw "Expected release catalog schema 2." }
if ($catalog.channel -ne 'beta') { throw "Only the beta channel may be published." }
$legacySuiteVersion = '2026.8.5-beta.2'
if ($catalog.suiteVersion -notmatch '^\d{4}\.\d+\.\d+-beta$' -and
    $catalog.suiteVersion -ne $legacySuiteVersion) {
    throw "Invalid beta suite version."
}
if ($catalog.source.repository -ne 'Inventable/Gauge_Product_Family' -or
    $catalog.source.commit -notmatch '^[0-9a-f]{40}$' -or $catalog.source.dirty) {
    throw "Catalog must reference a clean Gauge_Product_Family commit."
}
$entries = @($catalog.applications) + @($catalog.firmware) + @($catalog.additionalAssets)
if (!$entries.Count) { throw "Catalog contains no downloadable entries." }
foreach ($application in @($catalog.applications)) {
    if ($application.version -notmatch '^\d+\.\d+\.\d+-beta$' -and
        !($catalog.suiteVersion -eq $legacySuiteVersion -and
          $application.version -eq '1.5.0-beta.2')) {
        throw "Invalid beta application version: $($application.version)"
    }
}
$expectedPrefix = "https://github.com/Inventable/Gauge_Releases/releases/download/v$($catalog.suiteVersion)/"
foreach ($entry in $entries) {
    if ([string]::IsNullOrWhiteSpace($entry.url) -or !$entry.url.StartsWith($expectedPrefix, [StringComparison]::Ordinal)) {
        throw "Asset URL does not use this catalog's immutable release tag: $($entry.url)"
    }
    if ($entry.sha256 -notmatch '^[0-9A-F]{64}$') { throw "Invalid SHA-256 for $($entry.url)" }
}
Write-Output "RELEASE_REPOSITORY_OK beta=$($catalog.suiteVersion) entries=$($entries.Count) stable=disabled"
