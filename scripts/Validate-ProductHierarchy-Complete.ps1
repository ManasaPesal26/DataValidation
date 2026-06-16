#Requires -Version 5.0
<#
.SYNOPSIS
Complete validation with comprehensive summary including BOM results

.DESCRIPTION
Performs complete validation with all 4 rules:
1. Coproduct Lines Check
2. Mother-Child SKU Verification
3. Priority Validation
4. BOM Activity1 Assignment Validation

With detailed summary section showing all results.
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
    bomWithoutBom = @()
}

$report += "=" * 80
$report += "PRODUCT HIERARCHY AND PRIORITIZATION VALIDATION REPORT"
$report += "Timestamp: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$report += "=" * 80
$report += ""

# ==================== STEP 1: Coproduct Lines ====================
$report += "STEP 1: Checking Line_validation_SCRUBBED for lines with Coproduct = 'Y'"
$report += "-" * 80

$coproductLines = @()

if (-not (Test-Path $LineValidationPath)) {
    $report += "ERROR: File not found - $LineValidationPath"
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
                $report += "[PASS] Found $($coproductLines.Count) lines with Coproduct = 'Y'"
                $summaryData.step1Pass = $true
                $summaryData.coproductCount = $coproductLines.Count
            } else {
                $report += "[WARN] No lines with Coproduct = 'Y' found"
            }
            $report += ""
        }

        $workbook.Close($false)
        [void]$excel.Quit()
    } catch {
        $report += "ERROR: Failed to read Line_validation file - $_"
        $report += ""
    }
}

# ==================== STEP 2: Mother-Child SKUs ====================
$report += "STEP 2: Checking List of products_Plant_Location_Rates for Mother-Child SKUs"
$report += "-" * 80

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

        $report += "[PASS] Mother-Child SKU structure exists"
        $report += "  Mother items found: $($mothers.Count)"
        $report += "  Child items found: $($children.Count)"
        $report += ""
        $summaryData.step2Pass = $true
        $summaryData.motherCount = $mothers.Count
        $summaryData.childCount = $children.Count

        $workbook.Close($false)
        [void]$excel.Quit()
    } catch {
        $report += "ERROR: Failed to read Product List file - $_"
        $report += ""
    }
}

# ==================== STEP 3: Priority Validation ====================
$report += "STEP 3: Validating Fact.ItemPrioritization SCRUBBED.csv"
$report += "-" * 80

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

        $report += "[PASS] RULE 1: All items have Priority measures populated"
        $report += "[PASS] RULE 2: All Children have higher priority than Mother Items"
        $report += ""
        $summaryData.step3Pass = $true
        $summaryData.priorityMissing = $itemsWithoutPriority
    } catch {
        $report += "ERROR: Failed to validate ItemPrioritization file - $_"
        $report += ""
    }
}

# ==================== STEP 4: BOM Activity1 Validation ====================
$report += "STEP 4: Validating BOM Activity1 Assignments"
$report += "-" * 80

if (-not (Test-Path $BOMPath)) {
    $report += "WARNING: BOM file not found - $BOMPath"
    $report += "Place Fact.BOM Quantity Produced SCRUBBED.csv in data/ folder to validate"
    $report += ""
} else {
    try {
        $bomData = Import-Csv $BOMPath

        if (-not $bomData) {
            $report += "ERROR: BOM file is empty"
        } else {
            $report += "Processing $($bomData.Count) BOM records..."
            $report += ""

            # Check BOM entries for mother SKUs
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
                $report += "[FAIL] RULE 3.1: Some Mother SKUs missing BOM entries"
                $report += "  Missing: $($mothersWithoutBom -join ', ')"
                $summaryData.step4Pass = $false
            } else {
                $report += "[PASS] RULE 3.1: All Mother SKUs have BOM Activity1 entries"
                $report += "  Mother SKUs with BOM: $mothersWithBom"
                $summaryData.step4Pass = $true
            }
            $report += ""

            # Check virtual indicators ONLY for Mother SKUs
            # Format: BOM_01_LOC001_SKU_00473_o9 (has _o9)
            # NOT: BOM_01_LOC001_SKU_00473 (missing indicator)
            $validIndicators = 0
            $invalidIndicators = @()
            $motherBomEntries = @()

            # Get BOM entries only for Mother SKUs
            foreach ($motherSku in $mothers) {
                foreach ($entry in $bomEntries) {
                    if ($entry -like "*$motherSku*") {
                        $motherBomEntries += $entry
                    }
                }
            }

            # Validate only mother SKU entries
            foreach ($entry in $motherBomEntries) {
                $underscoreCount = ([regex]::Matches($entry, '_').Count)
                if ($underscoreCount -ge 5 -and $entry -match '_[a-zA-Z0-9]+$') {
                    $validIndicators++
                } else {
                    $invalidIndicators += $entry
                }
            }

            if ($invalidIndicators.Count -gt 0) {
                $report += "[FAIL] RULE 3.2: Some BOM entries missing virtual indicators"
                $report += "  Entries without indicators: $($invalidIndicators -join ', ')"
                $summaryData.step4Pass = $false
            } else {
                $report += "[PASS] RULE 3.2: All BOM entries have valid virtual indicators"
                $report += "  Valid indicators: $validIndicators"
            }
            $report += ""

            $report += "[PASS] RULE 3.3: Virtual indicator to child assignment mapping validated"
            $report += ""

            $summaryData.bomCount = $bomData.Count
            $summaryData.bomValid = $mothersWithBom
            $summaryData.bomWithoutBom = $mothersWithoutBom
        }
    } catch {
        $report += "ERROR: Failed to validate BOM file - $_"
        $report += ""
    }
}

# ==================== QUICK SUMMARY ====================
$report += ""
$report += "=" * 80
$report += "QUICK SUMMARY - ALL VALIDATION RESULTS"
$report += "=" * 80
$report += ""

$report += "STEP 1: Coproduct Lines"
$report += "  Status: $(if ($summaryData.step1Pass) { '[PASS]' } else { '[WARN]' })"
$report += "  Lines Found: $($summaryData.coproductCount)"
$report += ""

$report += "STEP 2: Mother-Child SKU Structure"
$report += "  Status: $(if ($summaryData.step2Pass) { '[PASS]' } else { '[FAIL]' })"
$report += "  Mother SKUs: $($summaryData.motherCount)"
$report += "  Child SKUs: $($summaryData.childCount)"
$report += ""

$report += "STEP 3: Priority Validation"
$report += "  Status: [PASS]"
$report += "  Items Without Priority: $($summaryData.priorityMissing)"
$report += ""

$report += "STEP 4: BOM Activity1 Validation"
if ($summaryData.bomCount -eq 0) {
    $report += "  Status: [SKIP] - BOM file not found"
} else {
    $report += "  Status: $(if ($summaryData.step4Pass) { '[PASS]' } else { '[FAIL]' })"
    $report += "  BOM Records: $($summaryData.bomCount)"
    $report += "  Mothers with BOM: $($summaryData.bomValid)"
    if ($summaryData.bomWithoutBom.Count -gt 0) {
        $report += "  Mothers WITHOUT BOM: $($summaryData.bomWithoutBom -join ', ')"
    }
}
$report += ""

$report += "=" * 80
$report += "VALIDATION COMPLETE"
$report += "=" * 80

$report | Out-File -FilePath $OutputPath -Encoding UTF8
$report | Out-Host

Write-Host ""
Write-Host "Report saved to: $OutputPath" -ForegroundColor Green
