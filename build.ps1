param(
    [string]$AndroidSdk = (Join-Path $env:LOCALAPPDATA 'Android/Sdk'),
    [string]$JavaHome = $env:JAVA_HOME
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

if (-not $JavaHome) { throw 'Set JAVA_HOME or pass -JavaHome.' }
$env:JAVA_HOME = $JavaHome
$toolDir = Join-Path $AndroidSdk 'build-tools/37.0.0'
$out = New-Item -ItemType Directory -Force (Join-Path $PSScriptRoot 'build')
$work = New-Item -ItemType Directory (Join-Path $out.FullName ([guid]::NewGuid().ToString('N')))
$jar = Join-Path $work.FullName 'ImeCaptionOverlay.jar'
$moduleDir = Join-Path $PSScriptRoot 'module'

& (Join-Path $JavaHome 'bin/javac.exe') --release 17 -d $work.FullName (Join-Path $PSScriptRoot 'src/ImeCaptionOverlay.java')
& (Join-Path $toolDir 'd8.bat') --release --min-api 36 --output $jar (Join-Path $work.FullName 'ImeCaptionOverlay.class')

Add-Type -AssemblyName System.IO.Compression.FileSystem
$version = ((Get-Content (Join-Path $moduleDir 'module.prop') | Where-Object { $_ -like 'version=*' }) -split '=', 2)[1]
$target = Join-Path $out.FullName "keyboard-gap-fix-$version.zip"
$temporaryZip = Join-Path $work.FullName 'module.zip'
$archive = [IO.Compression.ZipFile]::Open($temporaryZip, [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($file in Get-ChildItem $moduleDir -File) {
        $entry = $archive.CreateEntry($file.Name)
        $writer = [IO.StreamWriter]::new($entry.Open(), [Text.UTF8Encoding]::new($false))
        try { $writer.Write(([IO.File]::ReadAllText($file.FullName)).Replace("`r`n", "`n")) }
        finally { $writer.Dispose() }
    }
    [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $jar, 'ImeCaptionOverlay.jar') | Out-Null
} finally {
    $archive.Dispose()
}
Copy-Item -LiteralPath $temporaryZip -Destination $target -Force
Get-Item -LiteralPath $target
