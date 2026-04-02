#Requires -Modules PowerShellGet
<#
.SYNOPSIS
    Publishes GitHelpers to the PowerShell Gallery.
.PARAMETER ApiKey
    PSGallery API key. Defaults to $env:PSGALLERY_API_KEY.
.PARAMETER WhatIf
    Dry-run — validates the module without actually publishing.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string] $ApiKey = $env:PSGALLERY_API_KEY
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$modulePath = Join-Path $PSScriptRoot 'GitHelpers'

if (-not $ApiKey) {
    throw 'No API key supplied. Set $env:PSGALLERY_API_KEY or pass -ApiKey.'
}

# Run tests before publishing
$testResults = Invoke-Pester -Path (Join-Path $PSScriptRoot 'GitHelpers\Tests') -PassThru -Output Minimal
if ($testResults.FailedCount -gt 0) {
    throw "$($testResults.FailedCount) test(s) failed. Aborting publish."
}

# Validate manifest
$manifest = Test-ModuleManifest -Path (Join-Path $modulePath 'GitHelpers.psd1')
Write-Host "Publishing GitHelpers v$($manifest.Version) to PSGallery..."

Publish-Module -Path $modulePath -NuGetApiKey $ApiKey -Repository PSGallery
Write-Host "Published successfully."
