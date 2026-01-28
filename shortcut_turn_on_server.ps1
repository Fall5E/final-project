$WshShell = New-Object -ComObject WScript.Shell
$DesktopPath = [System.Environment]::GetFolderPath("Desktop")
$ShortcutPath = "$DesktopPath\Start Workout Server.lnk"
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)
$Shortcut.TargetPath = "C:\Users\ipank\Documents\final_project\start-server.bat"
$Shortcut.WorkingDirectory = "C:\Users\ipank\Documents\final_project"
$Shortcut.Save()
Write-Host "Shortcut created on your Desktop!"
Write-Host "You can now double-click 'Start Workout Server' to run it."
