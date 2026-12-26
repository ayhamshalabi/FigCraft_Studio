<#
.SYNOPSIS
  Offline search and brief helper for FigCraft Studio design-data CSVs.
  Zero external dependencies (PowerShell 5.1+, no Python/Node/network required).

.EXAMPLE
  .\scripts\get-style.ps1 domains
  .\scripts\get-style.ps1 search -Domain styles -Query "editorial" -Limit 5
  .\scripts\get-style.ps1 search -Domain colors -Query "medical clinic" -Limit 5
  .\scripts\get-style.ps1 search -Domain typography -Query "developer tool" -Limit 5
  .\scripts\get-style.ps1 brief -Query "local bakery"
#>
[CmdletBinding()]
param(
  [Parameter(Position = 0)]
  [ValidateSet("domains", "search", "brief", "help")]
  [string]$Command = "help",

  [string]$Domain = "",
  [string]$Query = "",
  [int]$Limit = 5,
  [switch]$IncludeDeprecated,
  [switch]$Raw
)

$ErrorActionPreference = "Stop"

$PluginRoot = Split-Path -Parent $PSScriptRoot
$DataRoot = Join-Path $PluginRoot "assets\design-data"
$ManifestPath = Join-Path $DataRoot "manifest.json"

$LowWeightTokens = New-Object System.Collections.Generic.HashSet[string]
foreach ($t in @("app","apps","web","website","site","mobile","online","platform","tool","tools","local","digital","modern","new","my","the","and","for","with","from","your","system","software","general","design","style","ui","ux")) {
  [void]$LowWeightTokens.Add($t)
}

$DropColumnsByDomain = @{
  "styles"        = @("CSS/Technical Keywords","AI Prompt Keywords","Framework Compatibility","Implementation Checklist","Performance","Conversion-Focused","Parent Style ID","Replacement Domain","Replacement ID","Aliases")
  "typography"    = @("Google Fonts URL","CSS Import","Tailwind Config")
  "motion"        = @("GSAP Snippet","Framework Notes")
  "ux-guidelines" = @("Code Example Good","Code Example Bad")
  "app-interface" = @("Code Example Good","Code Example Bad")
  "charts"        = @("Library Recommendation")
}

$TitleColumnsByDomain = @{
  "styles"        = @("Style Category","Style ID","Aliases")
  "colors"        = @("Product Type")
  "typography"    = @("Font Pairing Name","Category")
  "products"      = @("Product Type")
  "ui-reasoning"  = @("UI_Category")
  "charts"        = @("Data Type","Best Chart Type")
  "landing"       = @("Pattern Name","Pattern ID","Aliases")
  "ux-guidelines" = @("Category","Issue")
  "app-interface" = @("Category","Issue")
  "motion"        = @("Category","Intensity Tier")
}

$PrimaryKeywordsByDomain = @{
  "styles"        = @("Best For","Keywords","Type")
  "colors"        = @("Notes")
  "typography"    = @("Best For","Mood/Style Keywords","Notes")
  "products"      = @("Keywords","Primary Style Recommendation","Secondary Styles","Color Palette Focus")
  "ui-reasoning"  = @("Style_Priority","Color_Mood","Typography_Mood","Recommended_Pattern","Reasoning")
  "charts"        = @("Keywords","When to Use")
  "landing"       = @("Keywords","Color Strategy")
  "ux-guidelines" = @("Description","Platform","Do")
  "app-interface" = @("Keywords","Description","Platform")
  "motion"        = @("Keywords","Trigger")
}

$InterPattern = '(?i)(?<![A-Za-z0-9])inter(\s+(tight|display))?(?![A-Za-z0-9])'
$FontWarningText = "Strict Font Rule: This pairing includes Inter (Inter Tight/Display included). Never default to Inter in custom/creative designs; substitute an alternative typeface unless the user explicitly asked for Inter or it is strictly a missing-OS-font fallback."

function Get-DataManifest {
  if (-not (Test-Path -LiteralPath $ManifestPath -PathType Leaf)) {
    throw "Design-data manifest not found at $ManifestPath."
  }
  return (Get-Content -LiteralPath $ManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json)
}

function Assert-SafeDomain {
  param($Manifest, [string]$DomainId)
  if ([string]::IsNullOrWhiteSpace($DomainId) -or $DomainId -notmatch "^[a-z][a-z0-9-]*$") {
    $avail = ($Manifest.domains | ForEach-Object { $_.domain }) -join ", "
    throw "Invalid domain '$DomainId'. Available domains: $avail"
  }
  $meta = $Manifest.domains | Where-Object { $_.domain -eq $DomainId } | Select-Object -First 1
  if (-not $meta) {
    $avail = ($Manifest.domains | ForEach-Object { $_.domain }) -join ", "
    throw "Unknown domain '$DomainId'. Available domains: $avail"
  }
  return $meta
}

function Read-DomainCsv {
  param($DomainMeta)
  $csvPath = Join-Path $DataRoot $DomainMeta.file
  if (-not (Test-Path -LiteralPath $csvPath -PathType Leaf)) {
    throw "CSV missing for domain '$($DomainMeta.domain)': $csvPath"
  }
  return @(Import-Csv -LiteralPath $csvPath -Encoding UTF8)
}

function Get-QueryTokens {
  param([string]$Text)
  if ([string]::IsNullOrWhiteSpace($Text)) { return @() }
  $parts = $Text.ToLowerInvariant() -split '[^a-z0-9]+'
  $seen = New-Object System.Collections.Generic.HashSet[string]
  $out = New-Object System.Collections.Generic.List[string]
  foreach ($p in $parts) {
    if ($p.Length -ge 2 -and -not $seen.Contains($p)) {
      [void]$seen.Add($p)
      $out.Add($p)
    }
  }
  return @($out)
}

function Test-RowHasInter {
  param($Row)
  $h = [string]$Row."Heading Font"
  $b = [string]$Row."Body Font"
  return ($h -match $InterPattern) -or ($b -match $InterPattern)
}

function Get-RowScore {
  param(
    [string]$DomainId,
    $Row,
    [string[]]$Tokens
  )
  if ($Tokens.Count -eq 0) { return 1.0 }
  $titleCols = @($TitleColumnsByDomain[$DomainId])
  $kwCols = @($PrimaryKeywordsByDomain[$DomainId])

  $titleBuf = (($titleCols | ForEach-Object { [string]$Row.$_ }) -join " ").ToLowerInvariant()
  $kwBuf = (($kwCols | ForEach-Object { [string]$Row.$_ }) -join " ").ToLowerInvariant()
  $allBuf = (($Row.PSObject.Properties | ForEach-Object { [string]$_.Value }) -join " ").ToLowerInvariant()

  $score = 0.0
  $matchedStrong = 0
  $totalStrong = 0

  foreach ($tok in $Tokens) {
    $isLow = $LowWeightTokens.Contains($tok)
    $w = if ($isLow) { 0.35 } else { 1.0 }
    if (-not $isLow) { $totalStrong++ }

    $wordRx = '(?<![a-z0-9])' + [regex]::Escape($tok) + '(?![a-z0-9])'
    $prefixRx = '(?<![a-z0-9])' + [regex]::Escape($tok)
    $hit = $false

    if ($titleBuf -match $wordRx) { $score += 12.0 * $w; $hit = $true }
    elseif ($titleBuf -match $prefixRx) { $score += 8.0 * $w; $hit = $true }
    elseif ($titleBuf.Contains($tok)) { $score += 5.0 * $w; $hit = $true }

    if ($kwBuf -match $wordRx) { $score += 6.0 * $w; $hit = $true }
    elseif ($kwBuf -match $prefixRx) { $score += 4.0 * $w; $hit = $true }
    elseif ($kwBuf.Contains($tok)) { $score += 2.0 * $w; $hit = $true }

    if (-not $hit -and $allBuf -match $wordRx) { $score += 1.5 * $w; $hit = $true }
    elseif (-not $hit -and $allBuf.Contains($tok)) { $score += 0.6 * $w; $hit = $true }

    if ($hit -and -not $isLow) { $matchedStrong++ }
  }

  if ($totalStrong -gt 0 -and $matchedStrong -gt 1) {
    $score += ($matchedStrong - 1) * 4.0
  }
  return [math]::Round($score, 2)
}

function ConvertTo-ProjectedRow {
  param(
    [string]$DomainId,
    $Row,
    [double]$Score,
    [bool]$KeepRaw
  )
  $obj = [ordered]@{}
  if ($Score -gt 0) { $obj["_score"] = $Score }
  $drop = if (-not $KeepRaw -and $DropColumnsByDomain.ContainsKey($DomainId)) {
    @($DropColumnsByDomain[$DomainId])
  } else { @() }

  foreach ($prop in $Row.PSObject.Properties) {
    $name = $prop.Name
    if ($drop -contains $name) { continue }
    $val = $prop.Value
    if (-not $KeepRaw -and $DomainId -eq "styles") {
      if ($name -like "Light Mode*") { $obj["lightMode"] = $val; continue }
      if ($name -like "Dark Mode*") { $obj["darkMode"] = $val; continue }
    }
    $obj[$name] = $val
  }

  if ($DomainId -eq "typography" -and (Test-RowHasInter -Row $Row)) {
    $obj["fontWarning"] = $FontWarningText
  }
  return [PSCustomObject]$obj
}

function Resolve-StyleByHint {
  param($AllStyles, [string]$Hint, [bool]$AllowDeprecated)
  $h = $Hint.Trim().ToLowerInvariant()
  if (-not $h) { return $null }
  $hSlug = ($h -replace '[^a-z0-9]+', '-').Trim('-')

  foreach ($s in $AllStyles) {
    $cat = ([string]$s."Style Category").ToLowerInvariant()
    $id = ([string]$s."Style ID").ToLowerInvariant()
    $aliases = ([string]$s."Aliases").ToLowerInvariant()
    $matched = ($cat -eq $h) -or ($id -eq $hSlug) -or ($aliases -split '\|' | Where-Object { $_.Trim() -eq $h }).Count -gt 0
    if (-not $matched) { continue }

    if ($s.Status -eq "deprecated" -and -not $AllowDeprecated) {
      $repId = ([string]$s."Replacement ID").Trim().ToLowerInvariant()
      if ($repId -and $repId -ne $id) {
        $rep = $AllStyles | Where-Object { ([string]$_."Style ID").ToLowerInvariant() -eq $repId -and $_.Status -ne "deprecated" } | Select-Object -First 1
        if ($rep) { return $rep }
      }
      continue
    }
    return $s
  }
  return $null
}

switch ($Command) {
  "help" {
    Get-Help $PSCommandPath -Examples
  }

  "domains" {
    $manifest = Get-DataManifest
    [PSCustomObject]@{
      source        = $manifest.source.repository
      commit        = $manifest.source.commit
      license       = $manifest.source.license
      totalCsvBytes = $manifest.totalCsvBytes
      domains       = @($manifest.domains | ForEach-Object {
        [PSCustomObject]@{
          domain      = $_.domain
          file        = $_.file
          rows        = $_.rows
          bytes       = $_.bytes
          description = $_.description
        }
      })
    } | ConvertTo-Json -Depth 5
  }

  "search" {
    $manifest = Get-DataManifest
    $meta = Assert-SafeDomain -Manifest $manifest -DomainId $Domain
    if ($Limit -lt 1) { $Limit = 5 }
    if ($Limit -gt 50) { $Limit = 50 }

    $rows = Read-DomainCsv -DomainMeta $meta
    if ($Domain -eq "styles" -and -not $IncludeDeprecated) {
      $rows = @($rows | Where-Object { $_.Status -ne "deprecated" })
    }

    $tokens = Get-QueryTokens -Text $Query
    $scored = New-Object System.Collections.Generic.List[object]
    foreach ($r in $rows) {
      $sc = Get-RowScore -DomainId $Domain -Row $r -Tokens $tokens
      if ($tokens.Count -eq 0 -or $sc -gt 0) {
        $scored.Add([PSCustomObject]@{ score = $sc; row = $r })
      }
    }

    $sorted = @($scored | Sort-Object @{ Expression = { $_.score }; Descending = $true }, @{ Expression = { [int]$_.row.No } })
    $top = @($sorted | Select-Object -First $Limit | ForEach-Object {
      ConvertTo-ProjectedRow -DomainId $Domain -Row $_.row -Score $_.score -KeepRaw ([bool]$Raw)
    })

    $out = [ordered]@{
      domain    = $Domain
      query     = $Query
      totalHits = $scored.Count
      returned  = $top.Count
      results   = $top
    }
    if ($Domain -eq "typography") {
      $interHits = @($top | Where-Object { $_.PSObject.Properties.Name -contains "fontWarning" }).Count
      if ($interHits -gt 0) {
        $out["strictFontRuleNotice"] = "$interHits returned pairing(s) contain Inter - see per-row fontWarning."
      }
    }
    [PSCustomObject]$out | ConvertTo-Json -Depth 6
  }

  "brief" {
    if ([string]::IsNullOrWhiteSpace($Query)) {
      throw "Provide -Query '<industry or app concept>' for brief mode."
    }
    $manifest = Get-DataManifest
    $baseTokens = Get-QueryTokens -Text $Query

    $productsMeta  = Assert-SafeDomain -Manifest $manifest -DomainId "products"
    $reasoningMeta = Assert-SafeDomain -Manifest $manifest -DomainId "ui-reasoning"
    $stylesMeta    = Assert-SafeDomain -Manifest $manifest -DomainId "styles"
    $colorsMeta    = Assert-SafeDomain -Manifest $manifest -DomainId "colors"
    $typoMeta      = Assert-SafeDomain -Manifest $manifest -DomainId "typography"

    $products  = Read-DomainCsv -DomainMeta $productsMeta
    $reasoning = Read-DomainCsv -DomainMeta $reasoningMeta
    $allStyles = Read-DomainCsv -DomainMeta $stylesMeta
    $activeStyles = if ($IncludeDeprecated) { $allStyles } else { @($allStyles | Where-Object { $_.Status -ne "deprecated" }) }
    $colors    = Read-DomainCsv -DomainMeta $colorsMeta
    $typos     = Read-DomainCsv -DomainMeta $typoMeta

    # 1. Match top product category
    $bestProd = $products | ForEach-Object {
      [PSCustomObject]@{ score = (Get-RowScore -DomainId "products" -Row $_ -Tokens $baseTokens); row = $_ }
    } | Sort-Object @{ Expression = { $_.score }; Descending = $true }, @{ Expression = { [int]$_.row.No } } | Select-Object -First 1

    $prodTokens = if ($bestProd -and $bestProd.score -gt 0) {
      Get-QueryTokens -Text ($Query + " " + $bestProd.row."Product Type")
    } else { $baseTokens }

    # 2. Match top reasoning row (prefer matching Product Type / UI_Category first)
    $reasonQuery = if ($bestProd -and $bestProd.score -gt 0) {
      $Query + " " + $bestProd.row."Product Type"
    } else { $Query }
    $reasonTokens = Get-QueryTokens -Text $reasonQuery
    $bestReason = $reasoning | ForEach-Object {
      $sc = Get-RowScore -DomainId "ui-reasoning" -Row $_ -Tokens $reasonTokens
      if ($bestProd -and $bestProd.score -gt 0 -and $_.UI_Category -eq $bestProd.row."Product Type") { $sc += 25.0 }
      [PSCustomObject]@{ score = $sc; row = $_ }
    } | Sort-Object @{ Expression = { $_.score }; Descending = $true }, @{ Expression = { [int]$_.row.No } } | Select-Object -First 1

    # 3. Top 3 distinct styles (hints from product + reasoning first, then scored fill)
    $pickedStyles = New-Object System.Collections.Generic.List[object]
    $seenStyleIds = New-Object System.Collections.Generic.HashSet[string]
    $hintSources = @()
    if ($bestProd -and $bestProd.score -gt 0) {
      $hintSources += [string]$bestProd.row."Primary Style Recommendation"
      $hintSources += [string]$bestProd.row."Secondary Styles"
    }
    if ($bestReason -and $bestReason.score -gt 0) {
      $hintSources += [string]$bestReason.row."Style_Priority"
    }
    foreach ($src in $hintSources) {
      foreach ($part in ($src -split '\+|,|/')) {
        if ($pickedStyles.Count -ge 3) { break }
        $resolved = Resolve-StyleByHint -AllStyles $allStyles -Hint $part -AllowDeprecated ([bool]$IncludeDeprecated)
        if ($resolved -and -not $seenStyleIds.Contains($resolved."Style ID")) {
          [void]$seenStyleIds.Add($resolved."Style ID")
          $pickedStyles.Add((ConvertTo-ProjectedRow -DomainId "styles" -Row $resolved -Score 0 -KeepRaw ([bool]$Raw)))
        }
      }
      if ($pickedStyles.Count -ge 3) { break }
    }
    if ($pickedStyles.Count -lt 3) {
      $styleQuery = if ($bestProd -and $bestProd.score -gt 0) {
        $Query + " " + $bestProd.row."Product Type" + " " + $bestProd.row."Primary Style Recommendation"
      } else { $Query }
      $styleTokens = Get-QueryTokens -Text $styleQuery
      $styleCandidates = $activeStyles | ForEach-Object {
        [PSCustomObject]@{ score = (Get-RowScore -DomainId "styles" -Row $_ -Tokens $styleTokens); row = $_ }
      } | Sort-Object @{ Expression = { $_.score }; Descending = $true }, @{ Expression = { [int]$_.row.No } }
      foreach ($c in $styleCandidates) {
        if ($pickedStyles.Count -ge 3) { break }
        if (-not $seenStyleIds.Contains($c.row."Style ID")) {
          [void]$seenStyleIds.Add($c.row."Style ID")
          $pickedStyles.Add((ConvertTo-ProjectedRow -DomainId "styles" -Row $c.row -Score $c.score -KeepRaw ([bool]$Raw)))
        }
      }
    }

    # 4. Top 3 distinct palettes
    $colorScored = $colors | ForEach-Object {
      $sc = Get-RowScore -DomainId "colors" -Row $_ -Tokens $prodTokens
      if ($bestProd -and $bestProd.score -gt 0 -and $_."Product Type" -eq $bestProd.row."Product Type") { $sc += 25.0 }
      [PSCustomObject]@{ score = $sc; row = $_ }
    } | Sort-Object @{ Expression = { $_.score }; Descending = $true }, @{ Expression = { [int]$_.row.No } }

    $pickedColors = New-Object System.Collections.Generic.List[object]
    $seenPalettes = New-Object System.Collections.Generic.HashSet[string]
    foreach ($c in $colorScored) {
      if ($pickedColors.Count -ge 3) { break }
      $sig = "$($c.row.Primary)|$($c.row.Background)|$($c.row.Accent)".ToLowerInvariant()
      if (-not $seenPalettes.Contains($sig)) {
        [void]$seenPalettes.Add($sig)
        $pickedColors.Add((ConvertTo-ProjectedRow -DomainId "colors" -Row $c.row -Score $c.score -KeepRaw ([bool]$Raw)))
      }
    }

    # 5. Top 3 distinct typography pairings (demote Inter pairings below non-Inter matches)
    $typoQuery = $Query
    if ($bestProd -and $bestProd.score -gt 0) { $typoQuery += " " + $bestProd.row."Product Type" }
    if ($bestReason -and $bestReason.score -gt 0) { $typoQuery += " " + $bestReason.row."Typography_Mood" }
    $typoTokens = Get-QueryTokens -Text $typoQuery

    $typoScored = $typos | ForEach-Object {
      $hasInter = Test-RowHasInter -Row $_
      $sc = Get-RowScore -DomainId "typography" -Row $_ -Tokens $typoTokens
      [PSCustomObject]@{ hasInter = $hasInter; score = $sc; row = $_ }
    } | Sort-Object @{ Expression = { $_.hasInter }; Descending = $false }, @{ Expression = { $_.score }; Descending = $true }, @{ Expression = { [int]$_.row.No } }

    $pickedTypos = New-Object System.Collections.Generic.List[object]
    $seenFonts = New-Object System.Collections.Generic.HashSet[string]
    $interCount = 0
    foreach ($t in $typoScored) {
      if ($pickedTypos.Count -ge 3) { break }
      $sig = "$($t.row.'Heading Font')|$($t.row.'Body Font')".ToLowerInvariant()
      if (-not $seenFonts.Contains($sig)) {
        [void]$seenFonts.Add($sig)
        if ($t.hasInter) { $interCount++ }
        $pickedTypos.Add((ConvertTo-ProjectedRow -DomainId "typography" -Row $t.row -Score $t.score -KeepRaw ([bool]$Raw)))
      }
    }

    $matchedProdObj = $null
    if ($bestProd -and $bestProd.score -gt 0) {
      $matchedProdObj = [PSCustomObject]@{
        productType     = $bestProd.row."Product Type"
        primaryStyle    = $bestProd.row."Primary Style Recommendation"
        secondaryStyles = $bestProd.row."Secondary Styles"
        landingPattern  = $bestProd.row."Landing Page Pattern"
        dashboardStyle  = $bestProd.row."Dashboard Style (if applicable)"
        paletteFocus    = $bestProd.row."Color Palette Focus"
        rtlLevel        = $bestProd.row."rtl_level"
        considerations  = $bestProd.row."Key Considerations"
      }
    }

    $reasonObj = $null
    if ($bestReason -and $bestReason.score -gt 0) {
      $reasonObj = [PSCustomObject]@{
        category           = $bestReason.row."UI_Category"
        recommendedPattern = $bestReason.row."Recommended_Pattern"
        stylePriority      = $bestReason.row."Style_Priority"
        colorMood          = $bestReason.row."Color_Mood"
        typographyMood     = $bestReason.row."Typography_Mood"
        antiPatterns       = $bestReason.row."Anti_Patterns"
        summary            = $bestReason.row."Reasoning"
      }
    }

    $fontPolicyText = if ($interCount -gt 0) {
      "Demoted Inter pairings; $interCount returned pairing(s) still contain Inter - substitute before building."
    } else {
      "All 3 returned typography pairings are Inter-free."
    }

    $stylesArr = @($pickedStyles.ToArray())
    $palettesArr = @($pickedColors.ToArray())
    $typosArr = @($pickedTypos.ToArray())

    $result = [ordered]@{
      query            = $Query
      matchedProduct   = $matchedProdObj
      reasoning        = $reasonObj
      styles           = $stylesArr
      palettes         = $palettesArr
      typography       = $typosArr
      strictFontPolicy = $fontPolicyText
    }
    [PSCustomObject]$result | ConvertTo-Json -Depth 6
  }
}
