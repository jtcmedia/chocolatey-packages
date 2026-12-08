$desktopPath = [Environment]::GetFolderPath("Desktop")
Remove-Item "$desktopPath\ffmpeg-forge.lnk" -ErrorAction SilentlyContinue -Force
