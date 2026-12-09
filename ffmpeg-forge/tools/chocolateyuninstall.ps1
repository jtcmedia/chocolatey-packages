Remove-Item -Path "$(Get-ToolsLocation)\FFmpeg" -Recurse -Confirm:$false -ErrorAction SilentlyContinue -Force

$desktopPath = [Environment]::GetFolderPath("Desktop")
Remove-Item "$desktopPath\ffmpeg-forge.lnk" -ErrorAction SilentlyContinue -Force
