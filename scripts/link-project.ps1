<#
.SYNOPSIS
  Links a single local clone of figcraft-studio into a target project via a Windows Directory Junction.

.DESCRIPTION
  Creates <TargetProject>\.agents\plugins\figcraft-studio as an NTFS Directory Junction pointing
  back to this figcraft-studio clone (no Administrator privileges required, no duplicated copies).

.EXAMPLE
  .\scripts\link-project.ps1 C:\Projects\my-app

.EXAMPLE
  .\scripts\link-project.ps1 C:\Projects\my-app -Force
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$TargetProject,

    [switch]$Force
)

$ErrorActionPreference = 'Stop'

$PluginRoot = (Resolve-Path -LiteralPath (Split-Path -Parent $PSScriptRoot)).Path
if (-not (Test-Path -LiteralPath (Join-Path $PluginRoot 'plugin.json') -PathType Leaf)) {
    throw "Could not find plugin.json at '$PluginRoot'. Run this script from inside a figcraft-studio clone."
}

if (-not (Test-Path -LiteralPath $TargetProject -PathType Container)) {
    throw "Target project directory does not exist: '$TargetProject'"
}
$ResolvedTarget = (Resolve-Path -LiteralPath $TargetProject).Path

$PluginsDir = Join-Path (Join-Path $ResolvedTarget '.agents') 'plugins'
$Dest = Join-Path $PluginsDir 'figcraft-studio'

if ($Dest.TrimEnd('\') -ieq $PluginRoot.TrimEnd('\')) {
    throw "Destination '$Dest' is already the source plugin directory."
}

if (-not (Test-Path -LiteralPath $PluginsDir -PathType Container)) {
    New-Item -ItemType Directory -Path $PluginsDir -Force | Out-Null
}

if (Test-Path -LiteralPath $Dest) {
    $Item = Get-Item -LiteralPath $Dest -Force
    $IsReparse = [bool]($Item.Attributes -band [System.IO.FileAttributes]::ReparsePoint)
    if ($Force -and $IsReparse) {
        [System.IO.Directory]::Delete($Dest)
    } elseif ($IsReparse) {
        throw "A link already exists at '$Dest'. Re-run with -Force to replace it."
    } else {
        throw "A real directory or file already exists at '$Dest'. Remove or back it up manually before linking."
    }
}

New-Item -ItemType Junction -Path $Dest -Target $PluginRoot | Out-Null

Write-Output "Linked figcraft-studio junction:"
Write-Output "  Link:   $Dest"
Write-Output "  Target: $PluginRoot"
Write-Output ""
Write-Output "Next: open '$ResolvedTarget' in Antigravity and run /figcraft-setup once (if not already configured globally)."
