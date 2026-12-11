$ErrorActionPreference = 'Stop'
$toolsPath = Split-Path $MyInvocation.MyCommand.Definition

$packageArgs = @{
  PackageName     = $env:ChocolateyPackageName
  FileFullPath64  = gi $toolsPath\*.rar
  Destination     = $(Get-ToolsLocation)
}

Get-ChocolateyUnzip @packageArgs

Rename-Item -Path "$($Get-ToolsLocation)\FFmpeg" -NewName "FFmpegForge"

$pp = Get-PackageParameters
if (-Not $pp.NoDesktopIcon) {
  $desktopPath = [Environment]::GetFolderPath("Desktop")
  Install-ChocolateyShortcut `
    -ShortcutFilePath "$desktopPath\ffmpeg-forge.lnk" `
    -TargetPath "$($packageArgs.Destination)\FFmpegForge\FFmpegForge.exe"
}

rm $toolsPath\*.rar -ea 0 # delete installer rar