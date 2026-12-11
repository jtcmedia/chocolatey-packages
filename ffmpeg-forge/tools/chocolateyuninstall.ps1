Remove-Item -Path "$(Get-ToolsLocation)\FFmpegForge" -Recurse -Confirm:$false -ErrorAction SilentlyContinue -Force

$desktopPath = [Environment]::GetFolderPath("Desktop")
Remove-Item "$desktopPath\ffmpeg-forge.lnk" -ErrorAction SilentlyContinue -Force
