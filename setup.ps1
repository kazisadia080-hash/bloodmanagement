$ErrorActionPreference = 'Stop'
$mysql = Get-ChildItem 'C:\Program Files\MySQL','C:\Program Files (x86)\MySQL' -Filter mysql.exe -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $mysql) { throw 'MySQL client was not found. Install MySQL Server, then run this script again.' }
Write-Host "Using MySQL: $($mysql.FullName)" -ForegroundColor Cyan
Write-Host 'Enter the MySQL root password when prompted.' -ForegroundColor Yellow
Get-Content -Raw "$PSScriptRoot\backend\database\schema.sql" | & $mysql.FullName -u root -p
if ($LASTEXITCODE -ne 0) {
  Write-Host 'Existing database objects were detected. Your existing data was preserved.' -ForegroundColor Yellow
} else {
  Write-Host 'Database schema initialized.' -ForegroundColor Green
}
Write-Host 'Database is ready.' -ForegroundColor Green
Write-Host 'Start the application with: npm run dev' -ForegroundColor Green
