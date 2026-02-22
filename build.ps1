$ErrorActionPreference = "Stop"

if (Test-Path "extension.zip") {
    Remove-Item "extension.zip" -Force
}

Write-Host "Running npm run build..."
npm run build

Write-Host "Zipping extension folder..."
Compress-Archive -Path "extension\*" -DestinationPath "extension.zip" -Force

Write-Host "Done! extension.zip has been created."
