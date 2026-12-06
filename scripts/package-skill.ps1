[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$repository = Split-Path -Parent $PSScriptRoot
$skillName = 'write-as-human'
$skill = Join-Path $repository ".agents/skills/$skillName"
$output = Join-Path $repository 'dist'
$archivePath = Join-Path $output "$skillName.zip"

$files = @('SKILL.md', 'agents/openai.yaml')
$files += Get-ChildItem -LiteralPath (Join-Path $skill 'references') -File -Filter '*.md' |
    Sort-Object Name |
    ForEach-Object { "references/$($_.Name)" }

New-Item -Path $output -ItemType Directory -Force | Out-Null
$buffer = [IO.MemoryStream]::new()
try {
    $archive = [IO.Compression.ZipArchive]::new($buffer, [IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        foreach ($file in $files) {
            $source = Join-Path $skill $file
            [IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $archive, $source, "$skillName/$file", [IO.Compression.CompressionLevel]::Optimal
            ) | Out-Null
        }
    }
    finally {
        $archive.Dispose()
    }
    [IO.File]::WriteAllBytes($archivePath, $buffer.ToArray())
}
finally {
    $buffer.Dispose()
}

Write-Output $archivePath
