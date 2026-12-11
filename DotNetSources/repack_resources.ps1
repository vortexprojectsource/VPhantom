param(
    [string]$SrcRes,
    [string]$BamlDir,
    [string]$DstRes
)
$ErrorActionPreference = "Stop"

$bamlMap = @{}
foreach ($f in Get-ChildItem -Path $BamlDir -Filter "*.baml") {
    $k = $f.Name.Replace("__", "/").ToLowerInvariant()
    $bamlMap[$k] = [System.IO.File]::ReadAllBytes($f.FullName)
}

$vpIcoPath = "C:\Users\vik\Documents\VPhantom Emulator\VPhantom Project\ProgramFiles\Assets\vphantom.ico"
$vpIcoBytes = [System.IO.File]::ReadAllBytes($vpIcoPath)

$rr = New-Object System.Resources.ResourceReader($SrcRes)
$rw = New-Object System.Resources.ResourceWriter($DstRes)
try {
    $en = $rr.GetEnumerator()
    while ($en.MoveNext()) {
        $key = [string]$en.Key
        $lk = $key.ToLowerInvariant()
        if ($bamlMap.ContainsKey($lk)) {
            $rw.AddResource($key, (New-Object System.IO.MemoryStream($bamlMap[$lk], $false)), $true)
        } elseif ($lk.EndsWith("productlogo.ico")) {
            $rw.AddResource($key, (New-Object System.IO.MemoryStream($vpIcoBytes, $false)), $true)
        } else {
            $s = $en.Value -as [System.IO.Stream]
            if ($null -ne $s) {
                $ms = New-Object System.IO.MemoryStream
                $s.CopyTo($ms)
                $rw.AddResource($key, (New-Object System.IO.MemoryStream($ms.ToArray(), $false)), $true)
            } else {
                $rw.AddResource($key, $en.Value)
            }
        }
    }
    $rw.Generate()
} finally {
    $rw.Dispose()
    $rr.Dispose()
}
