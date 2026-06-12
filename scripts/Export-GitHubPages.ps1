param(
    [string]$OutputDirectory = "docs"
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$outputPath = [System.IO.Path]::GetFullPath((Join-Path $projectRoot $OutputDirectory))
$expectedRoot = [System.IO.Path]::GetFullPath($projectRoot).TrimEnd('\') + '\'

if (-not $outputPath.StartsWith($expectedRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "Output directory must be inside the project folder."
}

if (Test-Path -LiteralPath $outputPath) {
    Remove-Item -LiteralPath $outputPath -Recurse -Force
}

New-Item -ItemType Directory -Path $outputPath | Out-Null
New-Item -ItemType Directory -Path (Join-Path $outputPath "Hobbies") | Out-Null

function Convert-RazorPage {
    param(
        [string]$SourcePath,
        [string]$Title,
        [string]$AssetPrefix,
        [hashtable]$Replacements
    )

    $content = Get-Content -LiteralPath $SourcePath -Raw -Encoding utf8
    $documentStart = $content.IndexOf("<!DOCTYPE html>", [System.StringComparison]::Ordinal)

    if ($documentStart -lt 0) {
        throw "No HTML document found in $SourcePath."
    }

    $content = $content.Substring($documentStart)
    $content = [regex]::Replace($content, '@\*.*?\*@', '', [System.Text.RegularExpressions.RegexOptions]::Singleline)
    $content = $content.Replace('@ViewData["Title"]', $Title)
    $content = $content.Replace('@DateTime.Now.Year', (Get-Date).Year.ToString())
    $content = $content.Replace('@@', '@')
    $content = $content.Replace('asp-append-version="true"', '')
    $content = $content.Replace('~/', $AssetPrefix)

    foreach ($entry in $Replacements.GetEnumerator()) {
        $content = $content.Replace($entry.Key, $entry.Value)
    }

    return $content
}

$indexHtml = Convert-RazorPage `
    -SourcePath (Join-Path $projectRoot "Pages\Index.cshtml") `
    -Title "Harshitha GM - Full-Stack .NET Software Engineer" `
    -AssetPrefix "./" `
    -Replacements @{
        'href="/Hobbies"' = 'href="./Hobbies/"'
        'href="/files/' = 'href="./files/'
        'Hosted on Azure' = 'Hosted on GitHub Pages'
    }

$hobbiesHtml = Convert-RazorPage `
    -SourcePath (Join-Path $projectRoot "Pages\Hobbies.cshtml") `
    -Title "Beyond the Code - Harshitha GM" `
    -AssetPrefix "../" `
    -Replacements @{
        'href="/"' = 'href="../"'
    }

Set-Content -LiteralPath (Join-Path $outputPath "index.html") -Value $indexHtml -Encoding utf8
Set-Content -LiteralPath (Join-Path $outputPath "Hobbies\index.html") -Value $hobbiesHtml -Encoding utf8

foreach ($directory in @("css", "js", "images", "files")) {
    Copy-Item `
        -LiteralPath (Join-Path $projectRoot "wwwroot\$directory") `
        -Destination (Join-Path $outputPath $directory) `
        -Recurse
}

Copy-Item `
    -LiteralPath (Join-Path $projectRoot "wwwroot\favicon.ico") `
    -Destination (Join-Path $outputPath "favicon.ico")

New-Item -ItemType File -Path (Join-Path $outputPath ".nojekyll") | Out-Null

Write-Host "GitHub Pages site exported to $outputPath"
