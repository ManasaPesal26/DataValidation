# Validation Rules Documentation

## Overview
This document details all validation rules enforced by the Data Validation Tool.

## STEP 1: Coproduct Lines Validation

### Description
Identifies and validates all lines marked as coproducts in the Line_validation data.

### File
- **Source:** `Line_validation_SCRUBBED.xlsx`
- **Sheet:** 1 (default)
- **Header Row:** 3

### Rule
- Check column "Coproduct" for value = "Y"
- Extract line details: BU, Location, Plant, Line Description

### Expected Output
```
[PASS] Found 17 lines with Coproduct = 'Y'
  Row 4: BU=WC | Loc=LOC001 | Plant=PLANT_01 | Line=LINE_A
  Row 5: BU=WC | Loc=LOC001 | Plant=PLANT_01 | Line=LINE_A
  ...
```

### Success Criteria
- Lines are found and documented
- All required fields populated

---

## STEP 2: Mother-Child SKU Hierarchy

### Description
Validates the product hierarchy structure - verifies that Mother and Child SKUs are properly designated.

### File
- **Source:** `List of products_Plant_Location_Rates - line 2.xlsx`
- **Sheet:** 1
- **Columns:**
  - Col 4: SKU
  - Col 5: Description
  - Col 6: Type (Mother/Child)

### Rules

#### 2.1 Mother Items Must Exist
- Check for items with Type = "Mother"
- Expected: 5+ mother items

#### 2.2 Child Items Must Exist
- Check for items with Type = "Child"
- Expected: 2+ child items

#### 2.3 SKU Uniqueness
- Each SKU should be unique
- No duplicate SKU assignments

### Expected Output
```
[PASS] Mother-Child SKU structure exists

Mother SKUs (first 10):
  SKU_00323 - DESC_SKU_00323
  SKU_00320 - CHIPS AHOY REG COUNTRY_01 24X6X37G
  ...

Child SKUs (first 10):
  SKU_00324 - DESC_SKU_00324
  SKU_00472 - DESC_SKU_00472
```

---

## STEP 3: Priority Validation

### Description
Validates that all items have priority measures and that child items have higher priority than their mother items.

### File
- **Source:** `Fact.ItemPrioritization SCRUBBED.csv`

### Columns
- `Item.[Item]` - SKU identifier
- `MDLZ_Mother Child Item Priority` - Priority measure

### Rule 3.1: Priority Measure Population

**Statement:** Every Mother-Child Item should have Priority measure populated

**Definition:**
- Check each item in the priority CSV
- Ensure `MDLZ_Mother Child Item Priority` is not empty/null
- Count items with and without priority

**Success Criteria:**
- 0 items have missing priority measures
- All 545 items populated with priority value

**Failure Example:**
```
[FAIL] RULE 1 VIOLATION: 5 items missing Priority measures
  Items: SKU_00001, SKU_00002, SKU_00003, ...
```

---

### Rule 3.2: Child Priority > Mother Priority

**Statement:** Every Child should have higher priority than Mother Item

**Definition:**
- Priority scale: **Lower number = Higher priority** (e.g., 1 > 2 > 3)
- For each Child SKU:
  - Find Mother SKU from hierarchy
  - Get Child Priority value
  - Get Mother Priority value
  - Verify: Child Priority < Mother Priority (numerically)

**Example:**
```
Mother: SKU_00323 (Priority: 2)
Child:  SKU_00324 (Priority: 1)

Check: 1 < 2? YES ✅ (Child has higher priority)
```

**Success Criteria:**
- All child-mother relationships validated
- No child has priority >= mother priority

**Failure Example:**
```
[FAIL] RULE 2 VIOLATION: Found 4 child-mother priority violations
  Mother: SKU_00323 (Priority: 2) | Child: SKU_00324 (Priority: 1) ✓ OK
  Mother: SKU_00325 (Priority: 1) | Child: SKU_00326 (Priority: 2) ✗ FAIL
```

---

## Severity Levels

| Level | Meaning | Action |
|-------|---------|--------|
| ERROR | Validation failed | Must fix before proceeding |
| WARNING | Data quality issue | Review and address |
| INFO | Informational | FYI - no action required |

---

## Handling Violations

### If Step 1 Fails
1. Check `Line_validation_SCRUBBED.xlsx`
2. Verify Coproduct column has correct values
3. Update as needed
4. Re-run validation

### If Step 2 Fails
1. Check `List of products_Plant_Location_Rates - line 2.xlsx`
2. Verify Mother/Child designations in column 6
3. Ensure all SKUs are present
4. Update hierarchy as needed
5. Re-run validation

### If Step 3 Fails

#### Missing Priority Measures
1. Find items without priority
2. Assign priority values
3. Ensure numeric values (1, 2, 3, etc.)
4. Re-run validation

#### Priority Hierarchy Violated
1. Identify violating pairs
2. Adjust child priority to be lower than mother
3. Example: If mother is 2, child must be 1
4. Re-run validation

---

## Test Cases

### Test Case 1: All Pass
```
Input: Valid data with all rules satisfied
Expected: 3 PASS statuses
Output: "VALIDATION COMPLETE" - All tests passed
```

### Test Case 2: Missing Priorities
```
Input: 5 items missing priority value
Expected: RULE 1 FAIL
Output: "5 items missing Priority measures"
```

### Test Case 3: Priority Violation
```
Input: Child priority (3) > Mother priority (1)
Expected: RULE 2 FAIL
Output: "Child priority NOT greater than Mother priority"
```

---

## Notes

- **Priority Direction:** Remember: Lower number = HIGHER priority
- **Column Headers:** Exact match required (spaces, case-sensitive)
- **File Formats:** Excel files must be .xlsx, CSV must be comma-delimited UTF-8
- **Encoding:** All files should use UTF-8 encoding

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | 2026-06-15 | Initial rules documentation |

---

## Related Documentation

- See `README.md` for quick start guide
- See `CLAUDE.md` for Claude Code integration
- See generated reports for detailed validation results
