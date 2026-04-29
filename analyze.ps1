function Analyze-Log {
    param (
        [string]$filePath
    )

    $content = Get-Content $filePath

    $errorCount = 0
    $warningCount = 0
    $infoCount = 0

    foreach ($line in $content) {
        if ($line -match "ERROR") {
            $errorCount++
        }
        elseif ($line -match "WARNING") {
            $warningCount++
        }
        elseif ($line -match "INFO") {
            $infoCount++
        }
    }

    $result = @"
Log Report
-----------
Errors: $errorCount
Warnings: $warningCount
Info: $infoCount
Date: $(Get-Date)
"@

    $result | Out-File "$PSScriptRoot\report.txt"

    Write-Host $result
}

Analyze-Log -filePath "log.txt"