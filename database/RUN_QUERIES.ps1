<#
.SYNOPSIS
    Chay 20 cau truy van T-SQL (Q01-Q20) truc tiep tren SQL Server LocalDB (MSSQLLocalDB) trong terminal.
.EXAMPLE
    .\database\RUN_QUERIES.ps1 Q06
    .\database\RUN_QUERIES.ps1 Q04,Q06,Q14,Q20
    .\database\RUN_QUERIES.ps1 ALL
    .\database\RUN_QUERIES.ps1 -InitDb
#>
param(
    [Parameter(Position = 0)]
    [string]$Query = "LIST",
    [int]$TopRows = 15,
    [switch]$InitDb,
    [switch]$HideSql
)

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

$DbDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SqlFile = Join-Path $DbDir "Queries_Q01_Q20.sql"
$Server = "(localdb)\MSSQLLocalDB"
$DbName = "SportCourtMIS"

function Exec-SqlFile($ConnStr, $FilePath) {
    $raw = [System.IO.File]::ReadAllText($FilePath, [System.Text.Encoding]::UTF8)
    $batches = [regex]::Split($raw, '(?im)^\s*GO\s*$')
    $conn = New-Object System.Data.SqlClient.SqlConnection($ConnStr)
    $conn.Open()
    try {
        foreach ($b in $batches) {
            $sql = $b.Trim()
            if ([string]::IsNullOrWhiteSpace($sql)) { continue }
            $cmd = $conn.CreateCommand()
            $cmd.CommandTimeout = 120
            $cmd.CommandText = $sql
            [void]$cmd.ExecuteNonQuery()
        }
    } finally {
        $conn.Close()
    }
}

# 1. Bat SQL Server LocalDB
$null = sqllocaldb start MSSQLLocalDB 2>&1

# 2. Kiem tra / khoi tao Database SportCourtMIS neu chua co (hoac khi truyen -InitDb)
$masterConnStr = "Server=$Server;Integrated Security=true;Database=master"
$dbConnStr = "Server=$Server;Integrated Security=true;Database=$DbName"

$dbExists = $false
$mc = New-Object System.Data.SqlClient.SqlConnection($masterConnStr)
$mc.Open()
try {
    $c = $mc.CreateCommand()
    $c.CommandText = "SELECT CASE WHEN DB_ID(N'$DbName') IS NULL THEN 0 ELSE 1 END"
    $dbExists = ([int]$c.ExecuteScalar() -eq 1)
    if ($InitDb -and $dbExists) {
        Write-Host "Dang xoa va tao lai database $DbName..." -ForegroundColor Yellow
        $c.CommandText = "ALTER DATABASE [$DbName] SET SINGLE_USER WITH ROLLBACK IMMEDIATE; DROP DATABASE [$DbName];"
        [void]$c.ExecuteNonQuery()
        $dbExists = $false
    }
} finally {
    $mc.Close()
}

if (-not $dbExists) {
    Write-Host "Dang khoi tao database $DbName tren $Server (14 bang + 4.078 ban ghi)..." -ForegroundColor Cyan
    Exec-SqlFile $masterConnStr (Join-Path $DbDir "00_CreateDatabase.sql")
    Exec-SqlFile $dbConnStr (Join-Path $DbDir "Schema.sql")
    Exec-SqlFile $dbConnStr (Join-Path $DbDir "SeedData.sql")
    Write-Host "Da khoi tao xong database $DbName!" -ForegroundColor Green
}

# 3. Doc & tach 20 cau truy van tu Queries_Q01_Q20.sql
$text = [System.IO.File]::ReadAllText($SqlFile, [System.Text.Encoding]::UTF8)
$declMatch = [regex]::Match($text, '(?s)(DECLARE\s+@.*?)(?=--\s*={5,}|--\s*Q01\b)')
$declHeader = $declMatch.Groups[1].Value.Trim()

$pattern = '(?ms)^--\s*(Q\d{2})\s*:\s*([^\r\n]+)\r?\n(.*?)(?=^--\s*Q\d{2}\s*:|^--\s*={5,}|\z)'
$matches = [regex]::Matches($text, $pattern)

$queries = [ordered]@{}
foreach ($m in $matches) {
    $code = $m.Groups[1].Value.Trim().ToUpper()
    $title = $m.Groups[2].Value.Trim()
    $body = $m.Groups[3].Value.Trim()
    $queries[$code] = [PSCustomObject]@{ Code = $code; Title = $title; Sql = $body }
}

if ($Query.ToUpper() -eq "LIST") {
    Write-Host "`n=== DANH SACH 20 CAU TRUY VAN MIS ($DbName @ $Server) ===" -ForegroundColor Cyan
    foreach ($q in $queries.Values) {
        Write-Host ("  {0} : {1}" -f $q.Code, $q.Title)
    }
    Write-Host "`nCach chay:" -ForegroundColor Yellow
    Write-Host "  .\database\RUN_QUERIES.ps1 Q06             # Chay 1 cau (kem SQL + ket qua)"
    Write-Host "  .\database\RUN_QUERIES.ps1 Q04,Q06,Q14,Q20 # Chay nhieu cau cung luc"
    Write-Host "  .\database\RUN_QUERIES.ps1 ALL             # Chay toan bo 20 cau Q01-Q20"
    Write-Host "  .\database\RUN_QUERIES.ps1 Q01 -TopRows 50 # Hien thi nhieu dong hon`n"
    exit 0
}

$targets = @()
if ($Query.ToUpper() -eq "ALL") {
    $targets = @($queries.Keys)
} else {
    $targets = $Query.ToUpper() -split '[,\s]+' | Where-Object { $_ -ne '' }
}

$conn = New-Object System.Data.SqlClient.SqlConnection($dbConnStr)
$conn.Open()
try {
    foreach ($code in $targets) {
        if (-not $queries.Contains($code)) {
            Write-Host "Khong tim thay truy van: $code (hop le: Q01..Q20 hoac ALL)" -ForegroundColor Red
            continue
        }
        $q = $queries[$code]
        Write-Host "`n================================================================" -ForegroundColor Cyan
        Write-Host "  $($q.Code) - $($q.Title)" -ForegroundColor Yellow
        Write-Host "================================================================" -ForegroundColor Cyan

        if (-not $HideSql -and $targets.Count -le 4) {
            Write-Host $q.Sql -ForegroundColor DarkGray
            Write-Host "----------------------------------------------------------------" -ForegroundColor DarkGray
        }

        $cmd = $conn.CreateCommand()
        $cmd.CommandTimeout = 60
        $cmd.CommandText = $declHeader + "`n" + $q.Sql
        $adapter = New-Object System.Data.SqlClient.SqlDataAdapter($cmd)
        $dt = New-Object System.Data.DataTable
        $rowCount = $adapter.Fill($dt)

        Write-Host "Ket qua: $rowCount dong" -NoNewline -ForegroundColor Green
        if ($rowCount -gt $TopRows) {
            Write-Host " (hien thi $TopRows dong dau)" -ForegroundColor DarkGray
        } else {
            Write-Host ""
        }

        if ($rowCount -gt 0) {
            $dt.Rows | Select-Object -First $TopRows | Format-Table -AutoSize
        }
    }
} finally {
    $conn.Close()
}
