# ==================== STEP 5: CHILD SKU GROUP ASSIGNMENT ====================
# This code validates that all identified Child SKUs have GROUP assignments
# Insert this AFTER STEP 4 in Validate-ProductHierarchy-Tabular.ps1

$report += "STEP 5: CHILD SKU GROUP ASSIGNMENT VALIDATION"
$report += "-" * 100

$BOMFilePath = "C:\Users\manasa.reddy.pesal\OneDrive - Accenture\Desktop\09\DataValidation\data\Fact.BOM Quantity Produced Per SCRUBBED.csv"

if (-not (Test-Path $BOMFilePath)) {
    $report += "ERROR: BOM file not found - $BOMFilePath"
} else {
    try {
        $bomData = Import-Csv $BOMFilePath

        # Extract Child SKU column (Activity1.[Activity1])
        $childSkuList = @()
        $groupAssignments = @{}

        # Build list of child SKUs and their group assignments
        foreach ($record in $bomData) {
            $activity = $record."Activity1.[Activity1]"
            $item = $record."Item.[Item]"

            if ($activity -and $activity.StartsWith("BOM_")) {
                if (-not ($childSkuList -contains $activity)) {
                    $childSkuList += $activity
                }

                # Store group assignment for this SKU
                if ($item) {
                    $groupAssignments[$activity] = $item
                }
            }
        }

        $report += "Processing $($childSkuList.Count) unique child SKUs..."
        $report += ""

        # RULE 1: Check if all child SKUs have GROUP assignments
        $skusWithoutGroup = @()
        $skusWithGroup = @()

        foreach ($sku in $childSkuList) {
            $group = $groupAssignments[$sku]

            if ([string]::IsNullOrWhiteSpace($group)) {
                $skusWithoutGroup += $sku
            } else {
                $skusWithGroup += $sku
            }
        }

        if ($skusWithoutGroup.Count -gt 0) {
            $report += "[FAIL] RULE 5.1: Some child SKUs missing group assignments"
            $report += "  Total child SKUs: $($childSkuList.Count)"
            $report += "  With groups: $($skusWithGroup.Count)"
            $report += "  Without groups: $($skusWithoutGroup.Count)"
            $report += "  Missing group assignments:"
            for ($i = 0; $i -lt [Math]::Min(10, $skusWithoutGroup.Count); $i++) {
                $report += "    $($i+1). $($skusWithoutGroup[$i])"
            }
            if ($skusWithoutGroup.Count -gt 10) {
                $report += "    ... and $($skusWithoutGroup.Count - 10) more"
            }
            $validationResults += New-TableRow "RULE 5.1: Child SKU Groups" "FAIL" "$($skusWithoutGroup.Count) SKUs missing groups" $skusWithoutGroup.Count
        } else {
            $report += "[PASS] RULE 5.1: All child SKUs have group assignments"
            $report += "  Total child SKUs with groups: $($skusWithGroup.Count)"
            $validationResults += New-TableRow "RULE 5.1: Child SKU Groups" "PASS" "All child SKUs have groups" $skusWithGroup.Count
        }
        $report += ""

        # RULE 2: Check if all group assignments follow the pattern GROUP_###
        $invalidGroups = @()
        $validGroups = @()

        foreach ($sku in $skusWithGroup) {
            $group = $groupAssignments[$sku]

            # Check if group matches pattern: GROUP_ followed by one or more alphanumeric characters
            if ($group -match '^GROUP_[a-zA-Z0-9]+$') {
                $validGroups += $sku
            } else {
                $invalidGroups += @{SKU = $sku; Group = $group}
            }
        }

        if ($invalidGroups.Count -gt 0) {
            $report += "[FAIL] RULE 5.2: Some groups don't follow GROUP_### pattern"
            $report += "  Total groups with SKUs: $($skusWithGroup.Count)"
            $report += "  Valid pattern: $($validGroups.Count)"
            $report += "  Invalid pattern: $($invalidGroups.Count)"
            $report += "  Invalid group assignments:"
            for ($i = 0; $i -lt [Math]::Min(10, $invalidGroups.Count); $i++) {
                $report += "    $($i+1). $($invalidGroups[$i].SKU) → $($invalidGroups[$i].Group)"
            }
            if ($invalidGroups.Count -gt 10) {
                $report += "    ... and $($invalidGroups.Count - 10) more"
            }
            $validationResults += New-TableRow "RULE 5.2: Group Pattern" "FAIL" "$($invalidGroups.Count) invalid patterns" $invalidGroups.Count
        } else {
            $report += "[PASS] RULE 5.2: All groups follow GROUP_### pattern"
            $report += "  Valid group patterns: $($validGroups.Count)"
            $validationResults += New-TableRow "RULE 5.2: Group Pattern" "PASS" "All patterns valid" $validGroups.Count
        }
        $report += ""

        # Overall STEP 5 status
        if ($skusWithoutGroup.Count -eq 0 -and $invalidGroups.Count -eq 0) {
            $summaryData.step5Pass = $true
            $report += "[PASS] STEP 5: All child SKU group assignments valid"
        } else {
            $summaryData.step5Pass = $false
            $report += "[FAIL] STEP 5: Issues found in child SKU group assignments"
        }
        $report += ""

    } catch {
        $report += "ERROR: Failed to validate child SKU groups - $_"
        $report += ""
    }
}

# ==================== END STEP 5 ====================
