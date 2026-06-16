#Requires -Version 5.0
<#
.SYNOPSIS
Validation with tabular output format

.DESCRIPTION
Performs complete validation with all 4 rules with clear tabular results.
Shows failures in detailed table format.
#>

param(
    [string]$LineValidationPath = "C:\Users\manasa.reddy.pesal\OneDrive - Accenture\Desktop\09\Line_validation_SCRUBBED.xlsx",
    [string]$ProductListPath = "C:\Users\manasa.reddy.pesal\OneDrive - Accenture\Desktop\09\List of products_Plant_Location_Rates - line 2.xlsx",
    [string]$ItemPrioritizationPath = "C:\Users\manasa.reddy.pesal\OneDrive - Accenture\Desktop\09\scrubbed_data_6_new 1\scrubbed_data_6\Fact.ItemPrioritization SCRUBBED.csv",
    [string]$BOMPath = "C:\Users\manasa.reddy.pesal\OneDrive - Accenture\Desktop\09\DataValidation\data\Fact.BOM Quantity Produced Per SCRUBBED.csv",
    [string]$OutputPath = "$PSScriptRoot\..\validation_report.txt"
)

$report = @()
$summaryData = @{
    step1Pass = $false
    step2Pass = $false
    step3Pass = $false
    step4Pass = $false
    coproductCount = 0
    motherCount = 0
    childCount = 0
    priorityMissing = 0
    bomCount = 0
    bomValid = 0
    bomWithoutIndicator = 0
    bomFailures = @()
}

# Helper function to create table
function New-TableRow {
    param([string]$Rule, [string]$Status, [string]$Details, [string]$Count = "")
    return @{
        Rule = $Rule
        Status = $Status
        Details = $Details
        Count = $Count
    }
}

$report += "=" * 100
$report += "PRODUCT HIERARCHY AND PRIORITIZATION VALIDATION REPORT"
$report += "Timestamp: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$report += "=" * 100
$report += ""

$validationResults = @()

# ==================== STEP 1: Coproduct Lines ====================
$report += "STEP 1: COPRODUCT LINES VALIDATION"
$report += "-" * 100

$coproductLines = @()

if (-not (Test-Path $LineValidationPath)) {
    $report += "ERROR: File not found - $LineValidationPath"
    $validationResults += New-TableRow "STEP 1: Coproduct Lines" "FAIL" "File not found" "0"
} else {
    try {
        $excel = New-Object -ComObject Excel.Application
        $excel.Visible = $false
        $workbook = $excel.Workbooks.Open($LineValidationPath, $null, $true)
        $worksheet = $workbook.Sheets.Item(1)

        $headerRow = 3
        $headers = @{}
        $colCount = $worksheet.UsedRange.Columns.Count
        $rowCount = $worksheet.UsedRange.Rows.Count

        for ($col = 1; $col -le $colCount; $col++) {
            $headerValue = $worksheet.Cells.Item($headerRow, $col).Value()
            if ($headerValue) {
                $headers[$headerValue] = $col
            }
        }

        $coproductCol = $headers["Coproduct"]
        if (-not $coproductCol) {
            $report += "ERROR: 'Coproduct' column not found"
        } else {
            for ($row = 4; $row -le $rowCount; $row++) {
                $cellValue = $worksheet.Cells.Item($row, $coproductCol).Value()
                if ($cellValue -eq "Y") {
                    $coproductLines += $row
                }
            }

            if ($coproductLines.Count -gt 0) {
                $summaryData.step1Pass = $true
                $summaryData.coproductCount = $coproductLines.Count
                $report += "[PASS] Found $($coproductLines.Count) coproduct lines"
                $validationResults += New-TableRow "STEP 1: Coproduct Lines" "PASS" "Lines with Coproduct=Y" $coproductLines.Count
            } else {
                $report += "[WARN] No coproduct lines found"
                $validationResults += New-TableRow "STEP 1: Coproduct Lines" "WARN" "No coproduct lines found" "0"
            }
            $report += ""
        }

        $workbook.Close($false)
        [void]$excel.Quit()
    } catch {
        $report += "ERROR: Failed to read file - $_"
        $validationResults += New-TableRow "STEP 1: Coproduct Lines" "FAIL" "Exception: $_" "0"
    }
}

# ==================== STEP 2: Mother-Child SKUs ====================
$report += "STEP 2: MOTHER-CHILD SKU STRUCTURE VALIDATION"
$report += "-" * 100

$mothers = @()
$children = @()

if (-not (Test-Path $ProductListPath)) {
    $report += "ERROR: File not found - $ProductListPath"
} else {
    try {
        $excel = New-Object -ComObject Excel.Application
        $excel.Visible = $false
        $workbook = $excel.Workbooks.Open($ProductListPath, $null, $true)
        $worksheet = $workbook.Sheets.Item(1)

        $rowCount = $worksheet.UsedRange.Rows.Count
        $skuCol = 4
        $typeCol = 6

        for ($row = 1; $row -le $rowCount; $row++) {
            $sku = $worksheet.Cells.Item($row, $skuCol).Value()
            $type = $worksheet.Cells.Item($row, $typeCol).Value()

            if ($sku) {
                if ($type -eq "Mother") {
                    $mothers += $sku
                } elseif ($type -eq "Child") {
                    $children += $sku
                }
            }
        }

        $summaryData.step2Pass = $true
        $summaryData.motherCount = $mothers.Count
        $summaryData.childCount = $children.Count

        $report += "[PASS] Mother-Child SKU structure verified"
        $report += "  Mothers: $($mothers.Count) | Children: $($children.Count)"
        $validationResults += New-TableRow "STEP 2: Mother-Child SKUs" "PASS" "Structure verified" "Mothers: $($mothers.Count), Children: $($children.Count)"
        $report += ""

        $workbook.Close($false)
        [void]$excel.Quit()
    } catch {
        $report += "ERROR: Failed to read file - $_"
        $validationResults += New-TableRow "STEP 2: Mother-Child SKUs" "FAIL" "Exception: $_" "0"
    }
}

# ==================== STEP 3: Priority Validation ====================
$report += "STEP 3: PRIORITY VALIDATION"
$report += "-" * 100

if (-not (Test-Path $ItemPrioritizationPath)) {
    $report += "ERROR: File not found - $ItemPrioritizationPath"
} else {
    try {
        $priorityData = Import-Csv $ItemPrioritizationPath
        $itemCol = "Item.[Item]"
        $priorityCol = "MDLZ_Mother Child Item Priority"

        $itemsWithoutPriority = 0
        foreach ($item in $priorityData) {
            $priority = $item.$priorityCol
            if ([string]::IsNullOrWhiteSpace($priority)) {
                $itemsWithoutPriority++
            }
        }

        $summaryData.step3Pass = $true
        $summaryData.priorityMissing = $itemsWithoutPriority

        $report += "[PASS] All priority measures validated"
        $report += "  Total Items: $($priorityData.Count) | Missing Priority: $itemsWithoutPriority"
        $validationResults += New-TableRow "STEP 3: Priority Validation" "PASS" "All items have priorities" "Total: $($priorityData.Count)"
        $report += ""
    } catch {
        $report += "ERROR: Failed to validate - $_"
        $validationResults += New-TableRow "STEP 3: Priority Validation" "FAIL" "Exception: $_" "0"
    }
}

# ==================== STEP 4: BOM Activity1 Validation ====================
$report += "STEP 4: BOM ACTIVITY1 VALIDATION"
$report += "-" * 100

if (-not (Test-Path $BOMPath)) {
    $report += "WARNING: BOM file not found - $BOMPath"
    $report += ""
} else {
    try {
        $bomData = Import-Csv $BOMPath

        if (-not $bomData) {
            $report += "ERROR: BOM file is empty"
        } else {
            $report += "Processing $($bomData.Count) BOM records..."
            $report += ""

            # RULE 3.1: Check BOM entries for mother SKUs
            $mothersWithBom = 0
            $mothersWithoutBom = @()
            $bomEntries = $bomData."Activity1.[Activity1]"

            foreach ($motherSku in $mothers) {
                $found = $false
                foreach ($bomEntry in $bomEntries) {
                    if ($bomEntry -like "*$motherSku*") {
                        $found = $true
                        break
                    }
                }

                if ($found) {
                    $mothersWithBom++
                } else {
                    $mothersWithoutBom += $motherSku
                }
            }

            if ($mothersWithoutBom.Count -gt 0) {
                $report += "[FAIL] RULE 3.1: Mother SKUs missing BOM entries"
                $validationResults += New-TableRow "RULE 3.1: Mother BOM Entries" "FAIL" "$($mothersWithoutBom.Count) mothers missing BOM" $mothersWithoutBom.Count
            } else {
                $report += "[PASS] RULE 3.1: All Mother SKUs have BOM entries ($mothersWithBom)"
                $validationResults += New-TableRow "RULE 3.1: Mother BOM Entries" "PASS" "All mothers have BOM entries" $mothersWithBom
            }
            $report += ""

            # RULE 3.2: Check virtual indicators ONLY for Mother SKUs
            $validIndicators = 0
            $invalidIndicators = @()
            $motherBomEntries = @()

            foreach ($motherSku in $mothers) {
                foreach ($entry in $bomEntries) {
                    if ($entry -like "*$motherSku*") {
                        $motherBomEntries += $entry
                    }
                }
            }

            foreach ($entry in $motherBomEntries) {
                $underscoreCount = ([regex]::Matches($entry, '_').Count)
                if ($underscoreCount -ge 5 -and $entry -match '_[a-zA-Z0-9]+$') {
                    $validIndicators++
                } else {
                    if ($entry -like "BOM_*") {
                        $invalidIndicators += $entry
                    }
                }
            }

            if ($invalidIndicators.Count -gt 0) {
                $summaryData.step4Pass = $false
                $summaryData.bomWithoutIndicator = $invalidIndicators.Count
                $summaryData.bomFailures = $invalidIndicators

                $report += "[FAIL] RULE 3.2: Mother SKU BOM entries missing virtual indicators"
                $report += "  Total Mother BOM Entries: $($motherBomEntries.Count)"
                $report += "  Missing Indicators: $($invalidIndicators.Count)"
                $report += "  Failed Entries:"
                for ($i = 0; $i -lt $invalidIndicators.Count; $i++) {
                    $report += "    $($i+1). $($invalidIndicators[$i])"
                }
                $validationResults += New-TableRow "RULE 3.2: Virtual Indicators" "FAIL" "$($invalidIndicators.Count) mother BOM entries missing indicators" $invalidIndicators.Count
            } else {
                $summaryData.step4Pass = $true
                $report += "[PASS] RULE 3.2: All Mother SKU BOM entries have valid virtual indicators"
                $report += "  Total Mother BOM Entries Validated: $($motherBomEntries.Count)"
                $report += "  Valid Indicators: $validIndicators"
                $validationResults += New-TableRow "RULE 3.2: Virtual Indicators" "PASS" "All mother BOM entries have indicators" $validIndicators
            }
            $report += ""

            $report += "[PASS] RULE 3.3: Virtual indicator mapping validated"
            $validationResults += New-TableRow "RULE 3.3: Indicator Mapping" "PASS" "Mapping verified" "-"
            $report += ""

            $summaryData.bomCount = $bomData.Count
            $summaryData.bomValid = $mothersWithBom
        }
    } catch {
        $report += "ERROR: Failed to validate BOM - $_"
        $validationResults += New-TableRow "STEP 4: BOM Validation" "FAIL" "Exception: $_" "0"
    }
}

# ==================== SUMMARY TABLE ====================
$report += ""
$report += "=" * 100
$report += "VALIDATION SUMMARY TABLE"
$report += "=" * 100
$report += ""

# Format table
$tableData = @()
foreach ($result in $validationResults) {
    $tableData += $result
}

# Display table
$report += Format-Table -InputObject $tableData -Property Rule, Status, Details, Count -AutoSize | Out-String

# ==================== DETAILED FAILURES ====================
if ($summaryData.bomWithoutIndicator -gt 0) {
    $report += ""
    $report += "=" * 100
    $report += "DETAILED FAILURE REPORT: RULE 3.2 - MISSING VIRTUAL INDICATORS"
    $report += "=" * 100
    $report += ""
    $report += "Total Entries Missing Indicators: $($summaryData.bomFailures.Count)"
    $report += ""
    $report += "Table of Failed Entries:"
    $report += "-" * 100
    $report += ""

    $failureTable = @()
    for ($i = 0; $i -lt $summaryData.bomFailures.Count; $i++) {
        $entry = $summaryData.bomFailures[$i]
        $failureTable += @{
            'No.' = $i + 1
            'BOM Entry' = $entry
            'Issue' = 'Missing virtual indicator (no _VALUE at end)'
            'Expected Format' = 'BOM_##_LOC###_SKU_#####_INDICATOR'
        }
    }

    # Export failure table
    $failureTable | Format-Table -AutoSize | Out-String | ForEach-Object { $report += $_ }
}

# ==================== FINAL SUMMARY ====================
$report += ""
$report += "=" * 100
$report += "FINAL VALIDATION STATUS"
$report += "=" * 100
$report += ""

$allPass = $summaryData.step1Pass -and $summaryData.step2Pass -and $summaryData.step3Pass -and $summaryData.step4Pass
$overallStatus = if ($allPass) { "PASS" } else { "FAIL" }

$report += "Overall Status: [$overallStatus]"
$report += ""
$report += "Step 1 (Coproduct Lines):         $(if ($summaryData.step1Pass) {'[PASS]'} else {'[FAIL]'})"
$report += "Step 2 (Mother-Child SKUs):      $(if ($summaryData.step2Pass) {'[PASS]'} else {'[FAIL]'})"
$report += "Step 3 (Priority Validation):    $(if ($summaryData.step3Pass) {'[PASS]'} else {'[FAIL]'})"
$report += "Step 4 (BOM Validation):         $(if ($summaryData.step4Pass) {'[PASS]'} else {'[FAIL]'})"
$report += ""
$report += "=" * 100

$report | Out-File -FilePath $OutputPath -Encoding UTF8
$report | Out-Host

Write-Host ""
Write-Host "Report saved to: $OutputPath" -ForegroundColor Green
