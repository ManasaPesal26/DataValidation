# Data Validation Project

## Custom Claude Commands

When the user asks to validate data, run the appropriate validation command.

---

## Command 1: validate-all (RECOMMENDED)

**Runs COMPLETE validation with all 4 rules**

### How to Invoke

User may ask:
- **"validate-all"** ← MAIN COMMAND
- **"Run complete validation"**
- **"Validate everything"**
- **"validate-all --report <path>"** - Custom output path

### Implementation

When the user asks to validate everything, run:

```powershell
cd DataValidation
.\scripts\Validate-ProductHierarchy-Complete.ps1
```

### What It Validates

**STEP 1: Coproduct Lines**
- Checks `Line_validation_SCRUBBED.xlsx` for Coproduct = 'Y'
- Expected: 17 lines

**STEP 2: Mother-Child SKU Structure**
- Verifies Mother SKUs (expected: 5)
- Verifies Child SKUs (expected: 2)

**STEP 3: Priority Validation**
- RULE 1: All items have Priority measures (545 items)
- RULE 2: Children have higher priority than Mothers

**STEP 4: BOM Activity1 Assignment** (NEW)
- RULE 3.1: All mothers have BOM entries
- RULE 3.2: Valid virtual SKU indicators
- RULE 3.3: Child assignment mapping valid

### Output

Displays all 4 STEPS with results, plus **QUICK SUMMARY** showing:
- Status of each STEP [PASS/FAIL/SKIP]
- Key counts and findings
- BOM validation results

### Files

Custom command files:
- `.claude/commands/validate-all.ps1` - Complete validation command
- `.claude/skills/validate-all.md` - Command documentation

---

## Command 2: validate-data (ALTERNATIVE)

**Runs validation with custom options**

### How to Invoke

User may ask:
- **"validate-data"** - Basic validation
- **"Run the validation"**
- **"Check the data"**

### Implementation

```powershell
cd DataValidation
.\scripts\Validate-ProductHierarchy.ps1
```

### Files

- `.claude/commands/validate-data.ps1` - Command script
- `.claude/skills/validate-data.md` - Command documentation

---

## After Running

1. Show the generated `validation_report.txt` to the user
2. Highlight the QUICK SUMMARY section at bottom
3. Show pass/fail status for each STEP
4. For failures, explain what to fix
5. Offer to help troubleshoot or re-run

---

## Data Files Required

Place these in `DataValidation/data/`:
- `Line_validation_SCRUBBED.xlsx`
- `List of products_Plant_Location_Rates - line 2.xlsx`
- `Fact.ItemPrioritization SCRUBBED.csv`
- `Fact.BOM Quantity Produced Per SCRUBBED.csv` (for STEP 4)
