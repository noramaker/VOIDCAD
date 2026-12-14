# Build a Windows x64 release with local source paths remapped. Run in a fresh PowerShell process.
[CmdletBinding()]
param([switch]$Offline, [switch]$CheckOnly)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
Push-Location $root
$oldFlags = $env:CARGO_ENCODED_RUSTFLAGS
$oldWinres = $env:CADCRAFT_REQUIRE_WINRES
try {
    if ($env:CARGO_BUILD_TARGET -or $env:CARGO_TARGET_DIR -or $env:CARGO_BUILD_BUILD_DIR) {
        throw 'Use the default Cargo target and build directories.'
    }
    $cargoHome = if ($env:CARGO_HOME) { $env:CARGO_HOME } else { Join-Path $env:USERPROFILE '.cargo' }
    $rustHome = if ($env:RUSTUP_HOME) { $env:RUSTUP_HOME } else { Join-Path $env:USERPROFILE '.rustup' }
    # Rust uses the last matching prefix. Put the most specific roots last.
    $roots = [ordered]@{
        user = $env:USERPROFILE
        workspace = $root
        cargo = [IO.Path]::GetFullPath($cargoHome)
        rustup = [IO.Path]::GetFullPath($rustHome)
    }
    $exe = Join-Path $root 'target\release\voidcad.exe'
    if (!$CheckOnly) {
        if ($oldFlags -or $env:RUSTFLAGS) { throw 'Use a clean shell without custom Rust flags.' }
        $hostInfo = rustc -vV
        if ($LASTEXITCODE -or !($hostInfo -contains 'host: x86_64-pc-windows-msvc')) { throw 'Use x86_64-pc-windows-msvc Rust.' }
        $flags = foreach ($label in $roots.Keys) {
            $dir = $roots[$label]
            if (!$dir -or $dir.Contains('=')) { throw "Invalid path for $label" }
            "--remap-path-prefix=$dir=/voidcad/$label"
            "--remap-path-prefix=$($dir.Replace('\','/'))=/voidcad/$label"
        }
        $env:CARGO_ENCODED_RUSTFLAGS = $flags -join [char]31
        $env:CADCRAFT_REQUIRE_WINRES = '1'
        $options = @('build','--release','--locked','-p','cadcraft','--bin','voidcad')
        if ($Offline) { $options += '--offline' }
        & cargo @options
        if ($LASTEXITCODE) { throw 'Cargo build failed.' }
    }
    $bytes = [IO.File]::ReadAllBytes($exe)
    $pe = [BitConverter]::ToInt32($bytes,60)
    if ([BitConverter]::ToUInt16($bytes,$pe+4) -ne 0x8664) { throw 'Expected an x64 executable.' }
    $needles = @($roots.Values) + @($env:USERNAME, [IO.Path]::GetFileName($env:USERPROFILE), ':\Users\', ':\Documents and Settings\', '\.cargo\registry\', '\.cargo\git\', '\.rustup\toolchains\')
    foreach ($offset in 0,1,2) {
        # UTF-8 and both possible byte alignments of UTF-16LE strings.
        $s = if ($offset -eq 2) { [Text.Encoding]::UTF8.GetString($bytes) }
             else { [Text.Encoding]::Unicode.GetString($bytes,$offset,$bytes.Length-$offset) }
        $s = $s.Replace('/','\')
        foreach ($needle in $needles) {
            if ($needle -and $s.IndexOf($needle.Replace('/','\'),[StringComparison]::OrdinalIgnoreCase) -ge 0) {
                throw 'Potential local identifier found. Inspect privately before distributing this build.'
            }
        }
        $s = $null
    }
    Write-Output "Checked Windows x64 release ($($bytes.Length) bytes)"
    Get-FileHash -LiteralPath $exe -Algorithm SHA256
} finally {
    $env:CARGO_ENCODED_RUSTFLAGS = $oldFlags
    $env:CADCRAFT_REQUIRE_WINRES = $oldWinres
    Pop-Location
}
