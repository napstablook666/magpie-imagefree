$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$magpie = $null
$cmd = Get-Command magpie -ErrorAction SilentlyContinue
if ($cmd) { $magpie = $cmd.Source }
if (-not $magpie) {
  $candidate = Join-Path $env:LOCALAPPDATA 'Programs\magpie\magpie.exe'
  if (Test-Path $candidate) { $magpie = $candidate }
}
if (-not $magpie) { throw '找不到 magpie，请先安装 Magpie。' }
& $magpie plugin add $here
if ($LASTEXITCODE -ne 0) { throw '添加插件失败。' }
'imagefree' | & $magpie plugin login imagefree
if ($LASTEXITCODE -ne 0) { throw '启用插件失败。' }
Write-Host ''
Write-Host '安装完成。模型 id: imagefree/imagefree'
