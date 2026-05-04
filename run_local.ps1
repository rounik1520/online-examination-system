# ErrorActionPreference removed

$workspace = Get-Location
$tomcatDir = "$workspace\tomcat"
$tomcatZip = "$workspace\tomcat.zip"
$tomcatVersion = "9.0.87"
$tomcatUrl = "https://archive.apache.org/dist/tomcat/tomcat-9/v$tomcatVersion/bin/apache-tomcat-$tomcatVersion-windows-x64.zip"

Write-Host "Initializing MySQL database..."
$mysqlDir = "$workspace\mariadb-10.11.7-winx64"
$mysqldExe = "$mysqlDir\bin\mysqld.exe"
$mysqlExe = "$mysqlDir\bin\mysql.exe"

if (Test-Path $mysqlDir) {
    $mysqldProcess = Get-Process mysqld -ErrorAction SilentlyContinue
    if (-not $mysqldProcess) {
        Write-Host "Starting MariaDB server..."
        Start-Process -FilePath $mysqldExe -ArgumentList "--console" -WindowStyle Minimized
        Start-Sleep -Seconds 5
    } else {
        Write-Host "MariaDB server is already running."
    }

    if (Test-Path $mysqlExe) {
        # Create the database if it doesn't exist
        & $mysqlExe -u root -proot -e "CREATE DATABASE IF NOT EXISTS online_exam_system;" 2>&1 | Out-Null
        # Import the schema
        cmd /c "$mysqlExe -u root -proot online_exam_system < `"$workspace\schema.sql`" 2>nul"
        Write-Host "Database initialized successfully."
    }
} else {
    Write-Host "WARNING: Portable MariaDB setup not found at $mysqlDir. Please run install_mysql.ps1 first."
}

Write-Host "Checking for Tomcat..."
if (-not (Test-Path $tomcatDir)) {
    Write-Host "Downloading Tomcat $tomcatVersion..."
    Invoke-WebRequest -Uri $tomcatUrl -OutFile $tomcatZip
    Write-Host "Extracting Tomcat..."
    Expand-Archive -Path $tomcatZip -DestinationPath $workspace -Force
    Rename-Item -Path "$workspace\apache-tomcat-$tomcatVersion" -NewName "tomcat"
    Remove-Item $tomcatZip
}

Write-Host "Preparing web application..."
$webAppDir = "$tomcatDir\webapps\OnlineExamination"
if (Test-Path $webAppDir) {
    Remove-Item -Recurse -Force $webAppDir
}
New-Item -ItemType Directory -Path $webAppDir | Out-Null
Copy-Item -Recurse -Force "$workspace\web\*" $webAppDir

$webInfLib = "$webAppDir\WEB-INF\lib"
if (-not (Test-Path $webInfLib)) {
    New-Item -ItemType Directory -Path $webInfLib | Out-Null
}
Copy-Item -Force "$workspace\lib\*.jar" $webInfLib

$classesDir = "$webAppDir\WEB-INF\classes"
if (-not (Test-Path $classesDir)) {
    New-Item -ItemType Directory -Path $classesDir | Out-Null
}

Write-Host "Compiling Java sources..."
$javaFiles = Get-ChildItem -Path "$workspace\src\java" -Recurse -Filter *.java
$javaFilePaths = $javaFiles | ForEach-Object { "`"$($_.FullName.Replace('\', '/'))`"" }
$javaFileList = "$workspace\java_files.txt"
$javaFilePaths | Out-File -FilePath $javaFileList -Encoding ascii

$classpath = "$webInfLib\*;$tomcatDir\lib\*"
$javacCmd = "javac -cp `"$classpath`" -d `"$classesDir`" `@`"$javaFileList`""
$javacOutput = cmd /c "$javacCmd 2>&1"
if ($LASTEXITCODE -ne 0) {
    Write-Error "Compilation failed: $javacOutput"
    exit 1
}
Remove-Item $javaFileList

Write-Host "Starting Tomcat..."
$env:CATALINA_HOME = $tomcatDir
$env:JAVA_HOME = "C:\Program Files\Java\jdk-24"
Start-Process -FilePath "$tomcatDir\bin\startup.bat" -WorkingDirectory "$tomcatDir\bin"

Write-Host "Application is starting up. It should be available at http://localhost:8080/OnlineExamination"
