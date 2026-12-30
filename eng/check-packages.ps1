param(
    [Parameter(Mandatory)]
    [string] $PackageDirectory
)

$ErrorActionPreference = 'Stop'
$version = (Get-Content (Join-Path $PSScriptRoot '..\version.json') -Raw | ConvertFrom-Json).version
if ($env:GITHUB_REF_TYPE -eq 'tag' -and $env:GITHUB_REF_NAME -cne "v$version") {
    throw "Tag $env:GITHUB_REF_NAME does not match package version $version."
}

$ids = @(
    'Crdt', 'Crdt.Transport', 'Crdt.Transport.Dtls', 'Crdt.Transport.Mqtt',
    'Crdt.Transport.NanoMsg', 'Crdt.Transport.Pgm', 'Crdt.Consensus', 'Crdt.Consensus.Raft', 'Crdt.Gc'
)
$frameworks = @('netstandard2.0', 'netstandard2.1', 'net8.0', 'net9.0', 'net10.0', 'net11.0')
$files = Get-ChildItem -LiteralPath $PackageDirectory -Filter '*.nupkg' -File
$expected = $ids | ForEach-Object { "$_.$version.nupkg" }
if (Compare-Object $expected @($files.Name) -CaseSensitive) {
    throw "Unexpected package inventory. Expected: $($expected -join ', '). Found: $($files.Name -join ', ')."
}

foreach ($id in $ids) {
    $package = [System.IO.Compression.ZipFile]::OpenRead((Join-Path $PackageDirectory "$id.$version.nupkg"))
    try {
        $reader = [System.IO.StreamReader]::new($package.GetEntry("$id.nuspec").Open())
        try {
            $metadata = ([xml] $reader.ReadToEnd()).package.metadata
            if ($metadata.id -cne $id -or $metadata.version -cne $version) {
                throw "Unexpected metadata for ${id}: $($metadata.id) $($metadata.version)."
            }
        } finally {
            $reader.Dispose()
        }

        foreach ($framework in $frameworks) {
            if ($null -eq $package.GetEntry("lib/$framework/$id.dll")) {
                throw "$id $version has no assembly for $framework."
            }
        }
        Write-Output "Verified $id $version ($($frameworks -join ', '))"
    } finally {
        $package.Dispose()
    }
}
