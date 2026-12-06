# Find backup dir
$BackupDir = Join-Path $PSScriptRoot "..\backups"

# Check if backup dir exists
if (-not (Test-Path $BackupDir)) {
    Write-Error "Backup directory not found."
    exit 1
}

$BackupFile = Get-ChildItem -Path $BackupDir -Filter "*.dump" |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1

# Check if backup exists
if ($null -eq $BackupFile) {
    Write-Error "No backup file found."
    exit 1
}

Write-Host "Restoring backup: $($BackupFile.Name)"

# Copy backup into PostgreSQL container
docker cp $BackupFile.FullName health-api-db:/tmp/health_api_restore.dump

if ($LASTEXITCODE -ne 0) {
    Write-Error "Could not copy backup into container."
    exit 1
}

# Restore database
docker exec health-api-db pg_restore -U postgres -d health_api --clean --if-exists /tmp/health_api_restore.dump

if ($LASTEXITCODE -ne 0) {
    Write-Error "Database restore failed."
    exit 1
}

# Remove temp files
docker exec health-api-db rm /tmp/health_api_restore.dump

Write-Host "Database restored successfully."