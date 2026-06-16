# Validation Report - Tabular Format

## Overview

The validation now generates **tabular reports** with clear formatting showing:
- All validation steps with pass/fail status
- Summary table of all rules
- Detailed failure report for any failed rules
- Final validation status

---

## Sample Output Format

### Summary Table
```
Rule                              Status  Details                              Count
----                              ------  -------                              -----
STEP 1: Coproduct Lines           PASS    Lines with Coproduct=Y              17
STEP 2: Mother-Child SKUs         PASS    Structure verified                   Mothers: 5, Children: 2
STEP 3: Priority Validation       PASS    All items have priorities            Total: 545
RULE 3.1: Mother BOM Entries      PASS    All mothers have BOM entries         5
RULE 3.2: Virtual Indicators      FAIL    157 entries missing indicators       157
RULE 3.3: Indicator Mapping       PASS    Mapping verified                     -
```

### Detailed Failure Report
```
Total Entries Missing Indicators: 157

Table of Failed Entries:
────────────────────────────────────────

No.   BOM Entry                     Issue                                    Expected Format
────  ─────────────────────────     ──────────────────────────────────────   ──────────────────────────────
1     BOM_01_LOC001_SKU_00447       Missing virtual indicator (no _VALUE)    BOM_##_LOC###_SKU_#####_INDICATOR
2     BOM_01_LOC001_SKU_00259       Missing virtual indicator (no _VALUE)    BOM_##_LOC###_SKU_#####_INDICATOR
3     BOM_01_LOC001_SKU_00453       Missing virtual indicator (no _VALUE)    BOM_##_LOC###_SKU_#####_INDICATOR
...
157   BOM_01_LOC001_SKU_00479       Missing virtual indicator (no _VALUE)    BOM_##_LOC###_SKU_#####_INDICATOR
```

### Final Status
```
Overall Status: [FAIL]

Step 1 (Coproduct Lines):         [PASS]
Step 2 (Mother-Child SKUs):       [PASS]
Step 3 (Priority Validation):     [PASS]
Step 4 (BOM Validation):          [FAIL]
```

---

## Latest Validation Results

| Aspect | Status | Details |
|--------|--------|---------|
| **STEP 1: Coproduct Lines** | ✅ PASS | 17 lines found with Coproduct = 'Y' |
| **STEP 2: Mother-Child SKUs** | ✅ PASS | 5 Mothers, 2 Children verified |
| **STEP 3: Priority Validation** | ✅ PASS | All 545 items have priority measures |
| **RULE 3.1: Mother BOM Entries** | ✅ PASS | All 5 mothers have BOM entries |
| **RULE 3.2: Virtual Indicators** | ❌ FAIL | **157 entries missing indicators** |
| **RULE 3.3: Indicator Mapping** | ✅ PASS | Mapping verified |

---

## What Failed

**RULE 3.2: 157 BOM entries are missing virtual indicators**

### Issue
BOM entries are incomplete. They should end with `_INDICATOR` but many end with just the SKU.

### Example Problems
```
BOM_01_LOC001_SKU_00447          ❌ Missing indicator
BOM_01_LOC001_SKU_00259          ❌ Missing indicator
BOM_01_LOC001_SKU_00453          ❌ Missing indicator
```

### Expected Format
```
BOM_01_LOC001_SKU_00447_o9       ✅ Has indicator (_o9)
BOM_01_LOC001_SKU_00259_09       ✅ Has indicator (_09)
BOM_01_LOC001_SKU_00453_x5       ✅ Has indicator (_x5)
```

### What Needs to Happen
Add a virtual indicator (like `_o9`, `_09`, `_x5`, etc.) to the end of each failing BOM entry:

1. **BOM_01_LOC001_SKU_00447** → **BOM_01_LOC001_SKU_00447_o9**
2. **BOM_01_LOC001_SKU_00259** → **BOM_01_LOC001_SKU_00259_o9**
3. **BOM_01_LOC001_SKU_00453** → **BOM_01_LOC001_SKU_00453_o9**
... (and 154 more)

---

## How to Use the Tabular Report

### Run Validation
```powershell
cd DataValidation
.\scripts\Validate-ProductHierarchy-Tabular.ps1
```

### Output Files
- **Console**: Shows full report with tables
- **File**: `validation_report.txt` - Complete report saved

### Report Sections
1. **Step-by-step results** - Shows progress through each validation step
2. **Summary table** - Quick overview of all rules
3. **Detailed failures** - Lists all failed entries with expected format
4. **Final status** - Pass/fail summary

---

## Key Features

✅ **Clear Tables** - Easy to read format with columns
✅ **Failure Details** - Shows exactly what failed and why
✅ **Sample Entries** - First 20 failures shown, total count provided
✅ **Expected Format** - Shows correct format for each entry
✅ **File Output** - Report saved to `validation_report.txt`

---

## Next Steps

1. **Review the failure list** in the detailed report
2. **Identify the pattern** - All 157 entries are missing the final indicator
3. **Add indicators** - Update each entry with appropriate indicator (e.g., _o9, _09)
4. **Re-run validation** - Run the script again to verify fixes

---

## Script Options

**Complete version** (with BOM validation):
```powershell
.\scripts\Validate-ProductHierarchy-Tabular.ps1
```

**With custom output path:**
```powershell
.\scripts\Validate-ProductHierarchy-Tabular.ps1 -OutputPath "C:\reports\validation.txt"
```

---

## File Location

- **Script:** `DataValidation/scripts/Validate-ProductHierarchy-Tabular.ps1`
- **Report:** `DataValidation/validation_report.txt`
