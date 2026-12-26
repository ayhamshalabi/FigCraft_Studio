<#
.SYNOPSIS
  Offline search and extraction helper for FigCraft Studio bundled icon packs.
  Zero external dependencies (uses built-in Windows tar.exe and PowerShell 5.1+).

.EXAMPLE
  .\scripts\get-icon.ps1 list
  .\scripts\get-icon.ps1 search -Query "sun" -Limit 12
  .\scripts\get-icon.ps1 search -Query "settings" -Pack tabler -Variant outline
  .\scripts\get-icon.ps1 get -Pack phosphor -Name sun -Variant duotone -Size 24 -Color "#FFD60A"
  .\scripts\get-icon.ps1 batch -Spec '[{"pack":"lucide","name":"search"},{"pack":"tabler","name":"settings","variant":"filled"}]'
#>
[CmdletBinding()]
param(
  [Parameter(Position = 0)]
  [ValidateSet("list", "search", "get", "batch", "help")]
  [string]$Command = "help",

  [string]$Query = "",
  [string]$Pack = "",
  [string]$Variant = "",
  [string]$Name = "",
  [int]$Limit = 20,
  [int]$Size = 24,
  [string]$Color = "#000000",
  [string]$Out = "",
  [string]$Spec = ""
)

$ErrorActionPreference = "Stop"

$PluginRoot = Split-Path -Parent $PSScriptRoot
$IconsRoot = Join-Path $PluginRoot "assets\icons"
$ManifestPath = Join-Path $IconsRoot "manifest.json"

function Assert-SafeToken {
  param([string]$Value, [string]$Label)
  if ([string]::IsNullOrWhiteSpace($Value) -or $Value -notmatch "^[a-z0-9][a-z0-9_-]*$") {
    throw "Invalid $Label '$Value'. Allowed pattern: ^[a-z0-9][a-z0-9_-]*$"
  }
}

function Assert-SafeColor {
  param([string]$Value)
  if ($Value -notmatch "^(#[0-9A-Fa-f]{3,8}|[a-zA-Z]+|currentColor)$") {
    throw "Invalid color '$Value'."
  }
}

function Get-Manifest {
  if (-not (Test-Path -LiteralPath $ManifestPath -PathType Leaf)) {
    throw "Icon manifest not found at $ManifestPath. Run scripts/build-icon-packs.mjs to rebuild."
  }
  return (Get-Content -LiteralPath $ManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json)
}

function Resolve-PackMeta {
  param($Manifest, [string]$PackId)
  Assert-SafeToken -Value $PackId -Label "pack"
  $meta = $Manifest.packs | Where-Object { $_.id -eq $PackId } | Select-Object -First 1
  if (-not $meta) {
    $avail = ($Manifest.packs | ForEach-Object { $_.id }) -join ", "
    throw "Unknown pack '$PackId'. Available packs: $avail"
  }
  return $meta
}

function Format-Svg {
  param(
    [string]$Svg,
    [int]$IconSize,
    [string]$IconColor
  )
  if ($IconSize -lt 1 -or $IconSize -gt 4096) {
    throw "Size must be between 1 and 4096 (got $IconSize)."
  }
  Assert-SafeColor -Value $IconColor
  $outSvg = $Svg.Trim()
  if ($IconColor -ne "currentColor") {
    $outSvg = $outSvg.Replace("currentColor", $IconColor)
  }
  # Replace or inject standalone width/height on the opening <svg ...> tag only (never match stroke-width!).
  $outSvg = [regex]::Replace($outSvg, "^<svg\b([^>]*)>", {
    param($m)
    $attrs = $m.Groups[1].Value
    if ($attrs -match '(?<![a-zA-Z0-9_-])width="[^"]*"') {
      $attrs = [regex]::Replace($attrs, '(?<![a-zA-Z0-9_-])width="[^"]*"', "width=`"$IconSize`"")
    } else {
      $attrs = "$attrs width=`"$IconSize`""
    }
    if ($attrs -match '(?<![a-zA-Z0-9_-])height="[^"]*"') {
      $attrs = [regex]::Replace($attrs, '(?<![a-zA-Z0-9_-])height="[^"]*"', "height=`"$IconSize`"")
    } else {
      $attrs = "$attrs height=`"$IconSize`""
    }
    return "<svg$attrs>"
  }, 1)
  return $outSvg
}

function Get-TarEntryText {
  param([string]$ArchivePath, [string]$EntryPath)
  $psi = New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName = "tar"
  $psi.Arguments = "-xzOf `"$ArchivePath`" `"$EntryPath`""
  $psi.UseShellExecute = $false
  $psi.RedirectStandardOutput = $true
  $psi.RedirectStandardError = $true
  $psi.StandardOutputEncoding = [System.Text.Encoding]::UTF8
  $proc = [System.Diagnostics.Process]::Start($psi)
  $stdout = $proc.StandardOutput.ReadToEnd()
  $stderr = $proc.StandardError.ReadToEnd()
  $proc.WaitForExit()
  if ($proc.ExitCode -ne 0) {
    throw "Icon entry '$EntryPath' not found in $(Split-Path -Leaf $ArchivePath): $($stderr.Trim())"
  }
  return $stdout
}

switch ($Command) {
  "help" {
    Get-Help $PSCommandPath -Examples
  }

  "list" {
    $manifest = Get-Manifest
    $manifest | ConvertTo-Json -Depth 6
  }

  "search" {
    $manifest = Get-Manifest
    if ($Limit -lt 1) { $Limit = 20 }
    if ($Limit -gt 200) { $Limit = 200 }

    $packs = if ($Pack) { @(Resolve-PackMeta -Manifest $manifest -PackId $Pack) } else { @($manifest.packs) }
    if ($Variant) { Assert-SafeToken -Value $Variant -Label "variant" }
    $tokens = @($Query.ToLowerInvariant().Split(@(" ", "`t", ","), [System.StringSplitOptions]::RemoveEmptyEntries))

    $matches = New-Object System.Collections.Generic.List[object]
    foreach ($p in $packs) {
      if ($Variant -and ($p.variants -notcontains $Variant)) { continue }
      $idxPath = Join-Path $IconsRoot ($p.index -replace "/", "\")
      if (-not (Test-Path -LiteralPath $idxPath -PathType Leaf)) {
        throw "Index missing for pack '$($p.id)': $idxPath"
      }
      foreach ($line in [System.IO.File]::ReadLines($idxPath, [System.Text.Encoding]::UTF8)) {
        if (-not $line -or $line.StartsWith("#")) { continue }
        $cols = $line.Split("`t")
        if ($cols.Count -lt 2) { continue }
        $iconName = $cols[0]
        $iconVariants = $cols[1].Split(",")
        $iconTags = if ($cols.Count -ge 3) { $cols[2] } else { "" }

        if ($Variant -and ($iconVariants -notcontains $Variant)) { continue }

        $hay = "$iconName $iconTags"
        $ok = $true
        foreach ($tok in $tokens) {
          if (-not $hay.Contains($tok)) { $ok = $false; break }
        }
        if (-not $ok) { continue }

        $rank = 3
        if ($tokens.Count -eq 1) {
          $q = $tokens[0]
          if ($iconName -eq $q) { $rank = 0 }
          elseif ($iconName.StartsWith($q)) { $rank = 1 }
          elseif ($iconName.Contains($q)) { $rank = 2 }
        } elseif ($tokens.Count -eq 0) {
          $rank = 0
        }

        $matches.Add([PSCustomObject]@{
          rank           = $rank
          pack           = $p.id
          name           = $iconName
          variants       = $iconVariants
          defaultVariant = $p.defaultVariant
          tags           = $iconTags
        })
      }
    }

    $sorted = $matches | Sort-Object rank, @{ Expression = { $_.name.Length } }, name, pack
    $top = @($sorted | Select-Object -First $Limit | ForEach-Object {
      [PSCustomObject]@{
        pack           = $_.pack
        name           = $_.name
        variants       = $_.variants
        defaultVariant = $_.defaultVariant
        tags           = $_.tags
      }
    })
    [PSCustomObject]@{
      total   = $matches.Count
      results = $top
    } | ConvertTo-Json -Depth 5
  }

  "get" {
    $manifest = Get-Manifest
    $p = Resolve-PackMeta -Manifest $manifest -PackId $Pack
    Assert-SafeToken -Value $Name -Label "name"
    $chosenVariant = if ($Variant) { $Variant } else { $p.defaultVariant }
    Assert-SafeToken -Value $chosenVariant -Label "variant"
    if ($p.variants -notcontains $chosenVariant) {
      throw "Variant '$chosenVariant' not available in pack '$($p.id)'. Available: $($p.variants -join ', ')"
    }

    $archivePath = Join-Path $IconsRoot ($p.archive -replace "/", "\")
    $entryPath = "$chosenVariant/$Name.svg"
    $rawSvg = Get-TarEntryText -ArchivePath $archivePath -EntryPath $entryPath
    $svg = Format-Svg -Svg $rawSvg -IconSize $Size -IconColor $Color

    if ($Out) {
      $outDir = Split-Path -Parent $Out
      if ($outDir -and -not (Test-Path -LiteralPath $outDir)) {
        New-Item -ItemType Directory -Force -Path $outDir | Out-Null
      }
      [System.IO.File]::WriteAllText($Out, $svg, (New-Object System.Text.UTF8Encoding($false)))
      [PSCustomObject]@{
        pack    = $p.id
        variant = $chosenVariant
        name    = $Name
        path    = $Out
        bytes   = [System.Text.Encoding]::UTF8.GetByteCount($svg)
      } | ConvertTo-Json -Compress
    } else {
      Write-Output $svg
    }
  }

  "batch" {
    if (-not $Spec) { throw "Provide -Spec as a JSON array string or path to a JSON file." }
    $rawSpec = if (Test-Path -LiteralPath $Spec -PathType Leaf) {
      Get-Content -LiteralPath $Spec -Raw -Encoding UTF8
    } else {
      $Spec
    }
    $parsed = $rawSpec | ConvertFrom-Json
    $items = New-Object System.Collections.Generic.List[object]
    if ($parsed -is [System.Array]) {
      foreach ($x in $parsed) { $items.Add($x) }
    } elseif ($null -ne $parsed) {
      $items.Add($parsed)
    }
    if ($items.Count -eq 0) {
      Write-Output "[]"
      break
    }

    $manifest = Get-Manifest
    $grouped = @{}
    $prepared = New-Object System.Collections.Generic.List[object]

    for ($i = 0; $i -lt $items.Count; $i++) {
      $it = $items[$i]
      try {
        $p = Resolve-PackMeta -Manifest $manifest -PackId $it.pack
        Assert-SafeToken -Value $it.name -Label "name"
        $v = if ($it.variant) { [string]$it.variant } else { [string]$p.defaultVariant }
        Assert-SafeToken -Value $v -Label "variant"
        if ($p.variants -notcontains $v) {
          throw "Variant '$v' not available in pack '$($p.id)'."
        }
        $sz = if ($it.size) { [int]$it.size } else { $Size }
        $col = if ($it.color) { [string]$it.color } else { $Color }
        Assert-SafeColor -Value $col
        $entry = "$v/$($it.name).svg"
        if (-not $grouped.ContainsKey($p.id)) {
          $grouped[$p.id] = @{
            meta    = $p
            entries = New-Object System.Collections.Generic.HashSet[string]
          }
        }
        [void]$grouped[$p.id].entries.Add($entry)
        $prepared.Add([PSCustomObject]@{ index = $i; pack = $p.id; variant = $v; name = [string]$it.name; size = $sz; color = $col; entry = $entry; error = $null })
      } catch {
        $prepared.Add([PSCustomObject]@{ index = $i; pack = [string]$it.pack; variant = [string]$it.variant; name = [string]$it.name; size = 0; color = ""; entry = ""; error = $_.Exception.Message })
      }
    }

    $tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("figcraft-icon-batch-" + [guid]::NewGuid().ToString("N"))
    New-Item -ItemType Directory -Force -Path $tempRoot | Out-Null
    try {
      foreach ($packId in $grouped.Keys) {
        $g = $grouped[$packId]
        $archivePath = Join-Path $IconsRoot ($g.meta.archive -replace "/", "\")
        $packTmp = Join-Path $tempRoot $packId
        New-Item -ItemType Directory -Force -Path $packTmp | Out-Null
        $entryList = @($g.entries)
        & tar -xzf $archivePath -C $packTmp @entryList 2>$null | Out-Null
      }

      $results = foreach ($rec in $prepared) {
        if ($rec.error) {
          [PSCustomObject]@{ pack = $rec.pack; variant = $rec.variant; name = $rec.name; error = $rec.error }
          continue
        }
        $filePath = Join-Path (Join-Path $tempRoot $rec.pack) ($rec.entry -replace "/", "\")
        if (-not (Test-Path -LiteralPath $filePath -PathType Leaf)) {
          [PSCustomObject]@{ pack = $rec.pack; variant = $rec.variant; name = $rec.name; error = "Icon not found: $($rec.entry)" }
          continue
        }
        $rawSvg = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)
        $svg = Format-Svg -Svg $rawSvg -IconSize $rec.size -IconColor $rec.color
        [PSCustomObject]@{ pack = $rec.pack; variant = $rec.variant; name = $rec.name; svg = $svg }
      }
      @($results) | ConvertTo-Json -Depth 4
    } finally {
      if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
      }
    }
  }
}
