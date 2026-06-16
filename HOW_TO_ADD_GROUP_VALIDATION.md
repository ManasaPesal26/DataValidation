# How to Add Child SKU Group Assignment Validation - Implementation Guide

## Quick Overview

You want to validate that all Child SKUs have GROUP assignments like GROUP_005.

This guide shows:
1. What input non-technical users need to provide
2. How developers integrate it
3. How to run and use it

---

## For Non-Technical Users: What Input We Need

### The Simplest Way - Just Answer These 4 Questions:

**Question 1: Where are the Child SKUs?**
```
Answer: The Activity1.[Activity1] column in 
        Fact.BOM Quantity Produced Per SCRUBBED.csv
        (Contains values like: BOM_01_LOC001_SKU_00324)
```

**Question 2: Where are the Group assignments?**
```
Answer: The Item.[Item] column in 
        Fact.BOM Quantity Produced Per SCRUBBED.csv
        (Contains values like: GROUP_005)
```

**Question 3: What GROUP pattern to accept?**
```
Answer: GROUP_### format
        Where ### = any numbers or letters
        Valid examples: GROUP_005, GROUP_A01, GROUP_001
```

**Question 4: What to validate?**
```
Answer: 
  ✅ All child SKUs have a group assignment
  ✅ All groups follow the GROUP_### pattern
```

---

## For Developers: How to Implement

### Step 1: Add to Summary Data Structure

In `Validate-ProductHierarchy-Tabular.ps1`, find:
```powershell
$summaryData = @{
    step1Pass = $false
    step2Pass = $false
    step3Pass = $false
    step4Pass = $false
```

Add:
```powershell
    step5Pass = $false
```

### Step 2: Copy STEP 5 Code

Copy the entire content from: `STEP5_CHILD_SKU_GROUP_TEMPLATE.ps1`

Find this line in the script:
```powershell
# ==================== STEP 4: BOM Activity1 Validation ====================
[...existing STEP 4 code...]
# ==================== END STEP 4 ====================
```

**Add AFTER** the closing comment of STEP 4:
```powershell
# ==================== STEP 5: CHILD SKU GROUP ASSIGNMENT ====================
[...paste STEP 5 code here...]
# ==================== END STEP 5 ====================
```

### Step 3: Update Summary Section

In the FINAL SUMMARY section, find:
```powershell
$report += "Step 4 (BOM Validation):         $(if ($summaryData.step4Pass) {'[PASS]'} else {'[FAIL]'})"
```

Add after it:
```powershell
$report += "Step 5 (Child SKU Groups):      $(if ($summaryData.step5Pass) {'[PASS]'} else {'[FAIL]'})"
```

### Step 4: Test

Run the script:
```powershell
.\scripts\Validate-ProductHierarchy-Tabular.ps1
```

Look for STEP 5 in output:
```
STEP 5: CHILD SKU GROUP ASSIGNMENT VALIDATION
──────────────────────────────────────────────

[PASS/FAIL] RULE 5.1: Child SKU Groups
[PASS/FAIL] RULE 5.2: Group Pattern
```

### Step 5: Done!

The new validation now runs automatically with all others.

---

## Step-by-Step Implementation (Copy-Paste Ready)

### Implementation Checklist:

```
□ 1. Open: scripts/Validate-ProductHierarchy-Tabular.ps1
□ 2. Find: $summaryData = @{ section
□ 3. Add: step5Pass = $false after step4Pass
□ 4. Find: STEP 4 closing comment
□ 5. Copy-paste: STEP 5 code block after it
□ 6. Find: FINAL VALIDATION STATUS section
□ 7. Add: Step 5 line before closing
□ 8. Save file
□ 9. Run: .\scripts\Validate-ProductHierarchy-Tabular.ps1
□ 10. Verify: STEP 5 in output
```

---

## What Non-Technical Users Provide

### Input Format 1: Simple Form

```
VALIDATION REQUEST: Child SKU Group Assignment

Child SKU Column:
  File: Fact.BOM Quantity Produced Per SCRUBBED.csv
  Column: Activity1.[Activity1]
  Sample: BOM_01_LOC001_SKU_00324

Group Assignment Column:
  File: Fact.BOM Quantity Produced Per SCRUBBED.csv
  Column: Item.[Item]
  Sample: GROUP_005

Pattern to Check:
  Starts with: GROUP_
  Example valid: GROUP_005, GROUP_A01
  Example invalid: GROUP, 005, GROUPABC

Validation Rules:
  ✓ All child SKUs must have a group
  ✓ All groups must follow GROUP_### pattern
```

### Input Format 2: Plain English

```
"I need to validate that every child SKU in the BOM file 
(identified in Activity1 column) has a GROUP assignment 
(from Item column) that follows the GROUP_### pattern"
```

### Input Format 3: Example Data

```
This should PASS:
- BOM_01_LOC001_SKU_00324 → GROUP_005 ✓

This should FAIL:
- BOM_01_LOC001_SKU_00447 → (empty) ✗
- BOM_01_LOC001_SKU_00453 → INVALID_FORMAT ✗
```

---

## How to Present to Non-Technical User

### Step 1: Show the Input Template

"Please fill this out:"
```
1. Child SKU column name: _______________
2. Group assignment column name: _______________
3. Group pattern (e.g., GROUP_005): _______________
4. What to check: ☑ Both rules
```

### Step 2: Developer Creates (5 minutes)

"Based on your input, we're creating STEP 5 in the validation script"

### Step 3: Show the Result

"Run: validate-all"

"You'll see STEP 5 with results like:"
```
[PASS] All 157 child SKUs have group assignments
[PASS] All groups follow GROUP_### pattern
```

### Step 4: They Use It

"Every time you run validation, STEP 5 automatically checks this."

---

## Customization Options

### Option 1: Different File
If child SKUs and groups are in different files:

**User says:** "Child SKUs in BOM file, Groups in Pricing file"

**Developer changes:**
```powershell
$BOMFilePath = "...\Fact.BOM...csv"
$GroupsFilePath = "...\Pricing...csv"

# Load both files
$bomData = Import-Csv $BOMFilePath
$groupData = Import-Csv $GroupsFilePath

# Join them on SKU column
```

**Effort:** 10 minutes

### Option 2: Different Pattern
If pattern is different like GROUP_SKU or SKU-GROUP:

**User says:** "Groups follow SKU-### pattern"

**Developer changes:**
```powershell
if ($group -match '^SKU-[a-zA-Z0-9]+$') {
    # Valid pattern
}
```

**Effort:** 2 minutes

### Option 3: Additional Checks
If you also want to check GROUP_??? exists in another file:

**User says:** "Also verify each GROUP exists in Master Groups file"

**Developer changes:**
```powershell
# Load Master Groups file
# For each group in BOM, check if exists in Master
# Report missing groups
```

**Effort:** 15 minutes

---

## Common Scenarios & Inputs

### Scenario 1: Your Current Need
```
Input:
- BOM file: Fact.BOM Quantity Produced Per SCRUBBED.csv
- Child SKU column: Activity1.[Activity1]
- Group column: Item.[Item]
- Pattern: GROUP_###

Status: ✅ Ready to implement (5 min)
```

### Scenario 2: Multiple File Sources
```
Input:
- BOM file: Fact.BOM...csv
- Group file: Fact.Groups.csv
- Join on: SKU column
- Pattern: GROUP_###

Status: ⚠️ Needs 10 min dev time
```

### Scenario 3: Complex Logic
```
Input:
- Child SKU from: BOM file
- Groups from: Master file
- Also check: Each group is valid
- Also check: No duplicate assignments
- Pattern: GROUP_###

Status: ⏱️ Needs 20-30 min dev time
```

---

## Testing the Implementation

### Test Case 1: All Valid (Should PASS)
```
Child SKU              Group         Status
BOM_01_LOC001_SKU_00324   GROUP_005     ✅
BOM_01_LOC001_SKU_00320   GROUP_001     ✅
BOM_01_LOC001_SKU_00321   GROUP_008     ✅

Expected Output:
[PASS] All child SKUs have group assignments
[PASS] All groups follow GROUP_### pattern
```

### Test Case 2: Missing Groups (Should FAIL)
```
Child SKU              Group         Status
BOM_01_LOC001_SKU_00324   GROUP_005     ✅
BOM_01_LOC001_SKU_00447   (empty)       ❌
BOM_01_LOC001_SKU_00453   GROUP_008     ✅

Expected Output:
[FAIL] Some child SKUs missing group assignments
  Without groups: 1 (BOM_01_LOC001_SKU_00447)
[PASS] All groups follow GROUP_### pattern
```

### Test Case 3: Invalid Pattern (Should FAIL)
```
Child SKU              Group         Status
BOM_01_LOC001_SKU_00324   GROUP_005     ✅
BOM_01_LOC001_SKU_00320   INVALID       ❌
BOM_01_LOC001_SKU_00321   GROUP_008     ✅

Expected Output:
[PASS] All child SKUs have group assignments
[FAIL] Some groups don't follow GROUP_### pattern
  Invalid: 1 (BOM_01_LOC001_SKU_00320 → INVALID)
```

---

## Integration with Existing System

### Current Script Structure
```
STEP 1: Coproduct Lines ✅
STEP 2: Mother-Child SKUs ✅
STEP 3: Priority Validation ✅
STEP 4: BOM Activity1 Validation ✅
─────────────────────────────
STEP 5: Child SKU Groups ← NEW!
─────────────────────────────
QUICK SUMMARY
FINAL STATUS
```

### Auto-Updated Features
✅ Summary table updates automatically
✅ Final status includes STEP 5
✅ Report formatting automatic
✅ Failure details automatic

---

## User Experience: What They See

### Command They Run
```powershell
validate-all
```

### Output They Get
```
STEP 5: CHILD SKU GROUP ASSIGNMENT VALIDATION
──────────────────────────────────────────────
[PASS/FAIL] RULE 5.1: Child SKU Groups
[PASS/FAIL] RULE 5.2: Group Pattern

...

VALIDATION SUMMARY TABLE
Rule                           Status  Details
STEP 5: Child SKU Groups      PASS    All 157 SKUs valid

...

FINAL VALIDATION STATUS
Step 5 (Child SKU Groups): [PASS/FAIL]
```

### Report File
Automatically saved to: `validation_report.txt`

Same format, can be shared with team.

---

## Maintenance & Updates

### If Requirement Changes

**Scenario:** "Now we also need to check groups are unique per SKU"

**Process:**
1. User: "Add a check for unique groups"
2. Developer: Adds RULE 5.3 in ~5 minutes
3. System: Auto-includes in next run

### If File Changes

**Scenario:** "Groups moved to different column"

**Process:**
1. User: "Column name changed to new_column"
2. Developer: Update column reference (30 seconds)
3. System: Works with new structure

### If Pattern Changes

**Scenario:** "Now groups are DEPT_### instead of GROUP_###"

**Process:**
1. User: "Groups now start with DEPT_"
2. Developer: Change regex (30 seconds)
3. System: Validates new pattern

---

## Bottom Line for Non-Technical Users

### What You Do:
✅ Describe what you want to check
✅ Provide column/file names
✅ Provide valid examples
✅ Run validation when needed

### What Developers Do:
✅ Create the validation code (5 min)
✅ Test it works (5 min)
✅ Maintain it if changed (5 min per change)

### What System Does:
✅ Runs automatically (30 sec per run)
✅ Reports results clearly (tabular format)
✅ Tracks issues (detailed failure list)

---

## Ready to Implement?

### Checklist for Non-Technical Users:

```
□ I understand what we're checking
  (Child SKUs have GROUP assignments)

□ I have the file names
  (Fact.BOM Quantity Produced Per SCRUBBED.csv)

□ I know the column names
  (Activity1.[Activity1] for SKUs, Item.[Item] for Groups)

□ I know the pattern
  (GROUP_### - any numbers/letters after GROUP_)

□ I'm ready to provide this info to the developer
```

### Checklist for Developers:

```
□ Copy STEP 5 code template
□ Paste after STEP 4
□ Add step5Pass to summaryData
□ Add STEP 5 to summary section
□ Test with validate-all
□ Verify output includes STEP 5
□ Show results to user
```

---

## Questions?

**For Non-Technical Users:**
- "Is my file the right one?" → Check for sample values
- "Are the column names right?" → Open file, find exact names
- "What's a valid group?" → Use existing examples as guide

**For Developers:**
- "How to customize?" → See Customization Options section
- "How to test?" → See Testing section with test cases
- "How to maintain?" → See Maintenance section

**For Everyone:**
- Reference: [CHILD_SKU_GROUP_ASSIGNMENT_GUIDE.md](CHILD_SKU_GROUP_ASSIGNMENT_GUIDE.md)
- Template: [STEP5_CHILD_SKU_GROUP_TEMPLATE.ps1](STEP5_CHILD_SKU_GROUP_TEMPLATE.ps1)

---

**Ready? Let's create STEP 5!** 🚀
