# Fast Local Preview HTTP Server for Human Eyeball 3D
param(
  [int]$Port = 8080
)

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$MimeTypes = @{
  ".html" = "text/html; charset=utf-8"
  ".css"  = "text/css; charset=utf-8"
  ".js"   = "application/javascript; charset=utf-8"
  ".json" = "application/json; charset=utf-8"
  ".svg"  = "image/svg+xml"
  ".png"  = "image/png"
  ".ico"  = "image/x-icon"
}

$Http = New-Object System.Net.HttpListener
$Prefix = "http://localhost:$Port/"
$Http.Prefixes.Add($Prefix)
$Http.Start()

Write-Host "Serving Human Eyeball 3D at $Prefix" -ForegroundColor Cyan

try {
  while ($Http.IsListening) {
    $Context = $Http.GetContext()
    $Req = $Context.Request
    $Res = $Context.Response
    try {
      $UrlPath = [System.Uri]::UnescapeDataString($Req.Url.AbsolutePath)
      if ($UrlPath -eq "/" -or $UrlPath -eq "") { $UrlPath = "/index.html" }
      $SafeRel = $UrlPath.TrimStart("/").Replace("/", [System.IO.Path]::DirectorySeparatorChar)
      $FullPath = [System.IO.Path]::GetFullPath((Join-Path $Root $SafeRel))

      if ($FullPath.StartsWith($Root) -and (Test-Path $FullPath -PathType Leaf)) {
        $Ext = [System.IO.Path]::GetExtension($FullPath).ToLower()
        $Res.ContentType = if ($MimeTypes.ContainsKey($Ext)) { $MimeTypes[$Ext] } else { "application/octet-stream" }
        $Res.Headers.Add("Cache-Control", "no-cache")
        $Bytes = [System.IO.File]::ReadAllBytes($FullPath)
        $Res.StatusCode = 200
        $Res.ContentLength64 = $Bytes.Length
        $Res.OutputStream.Write($Bytes, 0, $Bytes.Length)
      } else {
        $Res.StatusCode = 404
      }
    } catch {
      $Res.StatusCode = 500
    } finally {
      $Res.OutputStream.Close()
    }
  }
} finally {
  $Http.Stop()
}
