$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path $MyInvocation.MyCommand.Definition


$packageArgs = @{
  PackageName     = $env:ChocolateyPackageName
  FileFullPath64  = gi $toolsPath\*x64.zip
  Destination     = Get-ToolsLocation
}

#ls "$(Get-ToolsLocation)\basalt*" | ? { $_.PSISContainer } | rm -Recurse -Force #remove older package dirs

Get-ChocolateyUnzip @packageArgs

$files = Get-ChildItem $packageArgs.UnzipLocation -Include *.exe -Recurse
foreach ($file in $files) {
    New-Item "$file.ignore" -type file -Force | Out-Null
}

rm $toolsPath\*.zip -ea 0