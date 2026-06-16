# PowerShell Scripts Inventory

## Final Scripts (Cleaned Up)

### Main Scripts (in `scripts/` folder)

#### 1. ✅ Validate-ProductHierarchy-Tabular.ps1 (PRIMARY)
**Purpose:** Main validation script with tabular report format
- **Use:** Default choice for all validations
- **Output:** Clean tabular format with summary table and failure details
- **Best For:** Production use, easy to read reports

**Run:**
```powershell
cd DataValidation
.\scripts\Validate-ProductHierarchy-Tabular.ps1
```

**Features:**
- All 4 validation steps
- Mother SKU-focused RULE 3.2 validation
- Tabular summary of all rules
- Detailed failure report (if any)
- Saved to `validation_report.txt`

---

#### 2. □ Validate-ProductHierarchy-Complete.ps1 (BACKUP)
**Purpose:** Alternative validation script with basic output
- **Use:** Backup if Tabular version has issues
- **Output:** Standard text format
- **Best For:** Fallback option

**Run:**
```powershell
.\scripts\Validate-ProductHierarchy-Complete.ps1
```

---

### Command Wrapper (in `.claude/commands/`)

#### ✅ validate-all.ps1
**Purpose:** Custom Claude command that calls the main validation script
- **Invoked by:** `validate-all` (custom command in Claude Code)
- **Points to:** `Validate-ProductHierarchy-Tabular.ps1`
- **Features:** Nice formatting, status messages

**Usage in Claude Code:**
```
validate-all
```

Or with custom output:
```
validate-all --report C:\path\to\report.txt
```

---

## Deleted Files (No Longer Needed)

| File | Reason |
|------|--------|
| `Validate-ProductHierarchy.ps1` | Original 3-step validation (incomplete) |
| `Validate-ProductHierarchy-Enhanced.ps1` | Duplicate of Tabular (outdated) |
| `.claude/commands/validate-data.ps1` | Replaced by validate-all.ps1 |

---

## How to Use

### Option 1: Custom Command (Easiest)
```
In Claude Code, type: validate-all
```

### Option 2: Direct PowerShell Execution
```powershell
cd "C:\Users\manasa.reddy.pesal\OneDrive - Accenture\Desktop\09\DataValidation"
.\scripts\Validate-ProductHierarchy-Tabular.ps1
```

### Option 3: With Custom Output Path
```powershell
.\scripts\Validate-ProductHierarchy-Tabular.ps1 -OutputPath "C:\reports\my_validation.txt"
```

---

## What Gets Validated

### STEP 1: Coproduct Lines
- **File:** `Line_validation_SCRUBBED.xlsx`
- **Check:** Lines with Coproduct = 'Y'

### STEP 2: Mother-Child SKU Structure
- **File:** `List of products_Plant_Location_Rates - line 2.xlsx`
- **Check:** Identify 5 mothers and 2 children

### STEP 3: Priority Validation
- **File:** `Fact.ItemPrioritization SCRUBBED.csv`
- **Check:** All 545 items have priority measures

### STEP 4: BOM Activity1 Validation
- **File:** `Fact.BOM Quantity Produced Per SCRUBBED.csv`
- **Check:** Only the 5 Mother SKUs (from STEP 2)
  - RULE 3.1: All mothers have BOM entries
  - RULE 3.2: All mother BOM entries have virtual indicators
  - RULE 3.3: Indicator mapping validated

---

## Expected Output

### Console Output
```
====================================================================================================
PRODUCT HIERARCHY AND PRIORITIZATION VALIDATION REPORT
Timestamp: 2026-06-16 00:27:30
====================================================================================================

[PASS] Found 17 coproduct lines
[PASS] Mother-Child SKU structure verified (5 mothers, 2 children)
[PASS] All priority measures validated (545 items)
[PASS] RULE 3.1: All Mother SKUs have BOM entries (5)
[PASS] RULE 3.2: All Mother SKU BOM entries have valid virtual indicators (5/5)
[PASS] RULE 3.3: Virtual indicator mapping validated

====================================================================================================
VALIDATION SUMMARY TABLE
====================================================================================================

[Table showing all results]

====================================================================================================
FINAL VALIDATION STATUS
====================================================================================================

Overall Status: [PASS]

Step 1 (Coproduct Lines):         [PASS]
Step 2 (Mother-Child SKUs):      [PASS]
Step 3 (Priority Validation):    [PASS]
Step 4 (BOM Validation):         [PASS]

====================================================================================================
```

### Report File
- **Location:** `validation_report.txt` (in DataValidation folder)
- **Format:** Same as console output
- **Auto-saved:** Yes, after each run

---

## Quick Reference

| Task | Command |
|------|---------|
| Run validation (Claude Code) | `validate-all` |
| Run validation (PowerShell) | `.\scripts\Validate-ProductHierarchy-Tabular.ps1` |
| View report | `Get-Content validation_report.txt` |
| Run with custom output | `.\scripts\Validate-ProductHierarchy-Tabular.ps1 -OutputPath "path"` |
| Use backup script | `.\scripts\Validate-ProductHierarchy-Complete.ps1` |

---

## Summary

### Files You Need
✅ **1 Primary:** `Validate-ProductHierarchy-Tabular.ps1`
✅ **1 Backup:** `Validate-ProductHierarchy-Complete.ps1`
✅ **1 Command:** `.claude/commands/validate-all.ps1`

### Total: 3 PowerShell files (down from 6)

---

**All validations passing ✅**
