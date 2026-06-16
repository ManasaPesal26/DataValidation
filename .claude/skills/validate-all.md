# validate-all

**Run complete product hierarchy validation (all 4 rules)**

## Usage

```
validate-all
validate-all --report <path>
```

## Description

Executes comprehensive validation including all 4 rules in one command:

1. **STEP 1:** Coproduct Lines Check
   - Finds lines with Coproduct = 'Y'

2. **STEP 2:** Mother-Child SKU Verification  
   - Validates Mother and Child SKU structure

3. **STEP 3:** Priority Validation
   - Ensures all items have priority measures
   - Verifies children have higher priority than mothers

4. **STEP 4:** BOM Activity1 Validation (NEW)
   - Checks all Mother SKUs have BOM entries
   - Validates virtual SKU indicators
   - Verifies child assignment mapping

## Examples

### Run complete validation
```
validate-all
```

### Custom report location
```
validate-all --report C:\reports\full_validation.txt
```

## Output

Displays:
- ✅ All 4 STEPS with results
- ✅ QUICK SUMMARY with all findings
- ✅ Final report showing pass/fail status

## What It Validates

### RULE 1: Coproduct Lines
✓ Lines with Coproduct = 'Y' identified
✓ Expected: 17 lines

### RULE 2: Mother-Child SKU Structure
✓ Mother SKUs exist (expected: 5)
✓ Child SKUs exist (expected: 2)
✓ Hierarchy structure valid

### RULE 3: Priority Measures
✓ All 545 items have priority values
✓ Children have HIGHER priority than mothers
✓ (Lower number = Higher priority)

### RULE 4: BOM Activity1 Assignment
✓ All mothers have BOM entries
✓ BOM format: BOM_{LINE}_{LOC}_{SKU}_{VIRTUAL_ID}
✓ Virtual indicators valid
✓ Child assignments correct

## Output Example

```
================================================================================
PRODUCT HIERARCHY AND PRIORITIZATION VALIDATION REPORT
Timestamp: 2026-06-15 23:44:11
================================================================================

STEP 1: Checking Line_validation_SCRUBBED
[PASS] Found 17 lines with Coproduct = 'Y'

STEP 2: Checking Mother-Child SKUs
[PASS] Mother-Child SKU structure exists
  Mother items found: 5
  Child items found: 2

STEP 3: Validating ItemPrioritization
[PASS] RULE 1: All items have Priority measures
[PASS] RULE 2: All Children have higher priority

STEP 4: Validating BOM Activity1
[PASS] RULE 3.1: All Mother SKUs have BOM entries
[PASS] RULE 3.2: Valid virtual indicators
[PASS] RULE 3.3: Child assignment mapping valid

================================================================================
QUICK SUMMARY - ALL VALIDATION RESULTS
================================================================================

STEP 1: Coproduct Lines
  Status: [PASS]
  Lines Found: 17

STEP 2: Mother-Child SKU Structure
  Status: [PASS]
  Mother SKUs: 5
  Child SKUs: 2

STEP 3: Priority Validation
  Status: [PASS]
  Items Without Priority: 0

STEP 4: BOM Activity1 Validation
  Status: [PASS]
  BOM Records: 100
  Mothers with BOM: 5
  Mothers WITHOUT BOM: None

================================================================================
VALIDATION COMPLETE
================================================================================
```

## Required Files

Place these in the `data/` folder:
- `Line_validation_SCRUBBED.xlsx`
- `List of products_Plant_Location_Rates - line 2.xlsx`
- `Fact.ItemPrioritization SCRUBBED.csv`
- `Fact.BOM Quantity Produced Per SCRUBBED.csv` (for STEP 4)

## Options

| Option | Description | Default |
|--------|-------------|---------|
| `--report <path>` | Custom output file path | `validation_report.txt` |

## Tips

- **Quick check:** Just type `validate-all`
- **Custom location:** Add `--report C:\path\report.txt`
- **Interactive:** Ask Claude follow-up questions about results
- **Monitor:** Watch console for real-time STEP outputs

## Related Commands

- `validate-data` - Run with custom options
- See `VALIDATION_RULES.md` for detailed rule documentation
- See `BOM_SUMMARY_VISIBILITY.md` for BOM output guide

## Return Values

- **[PASS]** = All checks succeeded
- **[FAIL]** = Issues found (review details)
- **[SKIP]** = Required file not found

## Next Steps

1. Ensure all data files in `data/` folder
2. Run: `validate-all`
3. Review QUICK SUMMARY at bottom
4. Fix any failures
5. Re-run to verify
