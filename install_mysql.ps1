# ErrorActionPreference removed
$workspace = Get-Location
$mysqlDir = "$workspace\mariadb-10.11.7-winx64"
$mysqlZip = "$workspace\mysql.zip"
$mysqlUrl = "https://archive.mariadb.org/mariadb-10.11.7/winx64-packages/mariadb-10.11.7-winx64.zip"

if (-not (Test-Path $mysqlDir)) {
    Write-Host "Downloading MySQL Server (MariaDB 10.11.7) (This might take a few minutes)..."
    Invoke-WebRequest -Uri $mysqlUrl -OutFile $mysqlZip
    Write-Host "Extracting Server..."
    Expand-Archive -Path $mysqlZip -DestinationPath $workspace -Force
    Remove-Item $mysqlZip
}

Write-Host "Initializing MySQL Database..."
$mysqldExe = "$mysqlDir\bin\mysqld.exe"
$mysqlExe = "$mysqlDir\bin\mysql.exe"

$dataDir = "$mysqlDir\data"
if (-not (Test-Path $dataDir)) {
    $installDbExe = "$mysqlDir\bin\mysql_install_db.exe"
    & $installDbExe --datadir="$dataDir" 2>&1 | Out-Null
    Write-Host "Database initialized."
}

Write-Host "Starting MySQL Server..."
Start-Process -FilePath $mysqldExe -ArgumentList "--console"

# Wait for server to start
Start-Sleep -Seconds 5

Write-Host "Configuring root password..."
& $mysqlExe -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';" 2>&1 | Out-Null

Write-Host "Creating application database and importing schema..."
& $mysqlExe -u root -proot -e "CREATE DATABASE IF NOT EXISTS online_exam_system;" 2>&1 | Out-Null
cmd /c "$mysqlExe -u root -proot online_exam_system < `"$workspace\schema.sql`" 2>nul"

Write-Host "MySQL setup complete!"
