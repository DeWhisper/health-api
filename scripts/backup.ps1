# Defining backup dir and filenames
$BackupDir = Join-Path $PSScriptRoot "..\backups"
$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$BackupFile = Join-Path $BackupDir "health_api_$Timestamp.dump"

# Create new dir if none exists
New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null

# Create db backup inside PostgreSQL container
docker exec health-api-db pg_dump -U postgres -d health_api -F c -f /tmp/health_api_backup.dump

if($LASTEXITCODE -ne 0) {
    Write-Error "Database backup failed."
    exit 1
}

# Copy backup from container to local machine
docker cp health-api-db:/tmp/health_api_backup.dump $BackupFile

if($LASTEXITCODE -ne 0) {
    Write-Error "Could not copy backup from container."
    exit 1
}

# Removing temp backup file from container
docker exec health-api-db rm /tmp/health_api_backup.dump

Write-Host "Backup created: $BackupFile"
