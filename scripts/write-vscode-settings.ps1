# Writes .vscode/settings.json for THIS machine (JDK 17 path, also used by Metals). Called by setup-local.cmd.
# Existing settings.json is left alone.
$root = Split-Path -Parent $PSScriptRoot
$target = Join-Path $root '.vscode\settings.json'
if (Test-Path $target) { Write-Host 'settings.json already exists, left unchanged.'; exit 0 }

$jdk = ($env:JAVA_HOME).TrimEnd('\').Replace('\', '/')
$settings = [ordered]@{
  'java.configuration.updateBuildConfiguration' = 'automatic'
  'debug.allowBreakpointsEverywhere'            = $true
  'java.configuration.runtimes'                 = @(@{ name = 'JavaSE-17'; path = $jdk; default = $true })
  'files.watcherExclude'                        = @{ '**/target/**' = $true }
  'metals.javaHome'                             = $jdk
}

New-Item -ItemType Directory -Force (Split-Path $target) | Out-Null
$settings | ConvertTo-Json -Depth 5 | Set-Content -Encoding UTF8 $target
Write-Host "Wrote $target"
