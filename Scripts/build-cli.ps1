<#
.SYNOPSIS
Build the InsightCli console program against a source engine.

.DESCRIPTION
Program targets need a source engine (an installed engine cannot build them), so
this script stages the two modules into <Engine>/Source/Programs and runs
Build.bat:

  Source/InsightCore     -> <Engine>/Source/Programs/InsightCore
  Programs/InsightCli    -> <Engine>/Source/Programs/InsightCli

The staged copies can safely be overwritten on every build; edit the files in
this repository, not in the engine tree.

.PARAMETER EngineRoot
Root of an Unreal Engine source checkout, e.g. C:\PROJECTS\UnrealEngine.

.PARAMETER Platform
Target platform, defaults to Win64.

.PARAMETER Configuration
Build configuration, defaults to Development.

.EXAMPLE
.\Scripts\build-cli.ps1 -EngineRoot C:\PROJECTS\UnrealEngine
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$EngineRoot,

    [string]$Platform = 'Win64',

    [string]$Configuration = 'Development'
)

$ErrorActionPreference = 'Stop'

$repo = Split-Path -Parent $PSScriptRoot
$programs = Join-Path $EngineRoot 'Engine/Source/Programs'
$buildBat = Join-Path $EngineRoot 'Engine/Build/BatchFiles/Build.bat'
if (-not (Test-Path $buildBat)) {
    throw "No source engine at '$EngineRoot' (missing Engine/Build/BatchFiles/Build.bat). An installed engine cannot build Program targets."
}

$stagedCore = Join-Path $programs 'InsightCore'
$stagedCli = Join-Path $programs 'InsightCli'
New-Item -ItemType Directory -Force -Path $stagedCore, $stagedCli | Out-Null

# Mirror the repository modules into the engine tree.
robocopy (Join-Path $repo 'Source/InsightCore') $stagedCore /MIR /NFL /NDL /NJH /NJS /NP | Out-Null
robocopy (Join-Path $repo 'Programs/InsightCli') $stagedCli /MIR /NFL /NDL /NJH /NJS /NP | Out-Null

Write-Host "Building InsightCli ($Platform $Configuration) with $EngineRoot"
& $buildBat InsightCli $Platform $Configuration -WaitMutex
if ($LASTEXITCODE -ne 0) {
    throw "Build failed with exit code $LASTEXITCODE"
}

$exe = Join-Path $EngineRoot "Engine/Binaries/$Platform/InsightCli.exe"
if (-not (Test-Path $exe) -and $Platform -ne 'Win64') {
    $exe = Join-Path $EngineRoot "Engine/Binaries/$Platform/InsightCli"
}
Write-Host "Built $exe"
