$ErrorActionPreference = 'Stop'
$toolsPath = Split-Path $MyInvocation.MyCommand.Definition

$packageArgs = @{
  PackageName     = $env:ChocolateyPackageName
  FileFullPath64  = gi $toolsPath\*.rar
  Destination     = $toolsPath
}

Get-ChocolateyUnzip @packageArgs

$files = Get-ChildItem $packageArgs.Destination -Include *.exe -Recurse
foreach ($file in $files) {
  #generate an ignore file
  New-Item "$file.ignore" -type file -Force | Out-Null
}

$pp = Get-PackageParameters
if (-Not $pp.NoDesktopIcon) {
  $desktopPath = [Environment]::GetFolderPath("Desktop")
  Install-ChocolateyShortcut `
    -ShortcutFilePath "$desktopPath\ffmpeg-forge.lnk" `
    -TargetPath "$($packageArgs.Destination)\FFmpeg\FFmpegForge.exe"
}

rm $toolsPath\*.rar -ea 0