# Child SKU Group Assignment Validation - Non-Technical User Guide

## What This Validates

**Requirement:** All Child SKUs (identified in BOM file) must have a GROUP assignment (like GROUP_005)

### Example
| BOM Entry | Item | Group | Status |
|-----------|------|-------|--------|
| BOM_01_LOC001_SKU_00324 | Child_SKU_A | GROUP_005 | ✅ Valid |
| BOM_01_LOC001_SKU_00447 | Child_SKU_B | (empty) | ❌ Missing |
| BOM_02_LOC001_SKU_00453 | Child_SKU_C | GROUP_008 | ✅ Valid |

---

## For Non-Technical Users: What You Need to Know

### INPUT REQUIRED (What We Need From You)

You need to provide **3 pieces of information**:

#### 1. **Which file has the Child SKU details?**
```
File Name: Fact.BOM Quantity Produced Per SCRUBBED.csv
Column with Child SKUs: Activity1.[Activity1]
Example value: BOM_01_LOC001_SKU_00324
```

#### 2. **Which file has the Group assignments?**
```
File Name: Fact.BOM Quantity Produced Per SCRUBBED.csv
Column with Groups: Item.[Item]
Example value: GROUP_005
```

#### 3. **What pattern should the Group follow?**
```
Pattern: GROUP_### (starts with GROUP_ followed by numbers)
Example: GROUP_001, GROUP_005, GROUP_008
```

---

## Input Template - Fill This Out (Very Simple!)

### Question 1: Child SKU File Details
```
Q: Where are the Child SKUs listed?
A: File: Fact.BOM Quantity Produced Per SCRUBBED.csv
   Column: Activity1.[Activity1]
   Sample value: BOM_01_LOC001_SKU_00324
```

### Question 2: Group Assignment File Details
```
Q: Where are the Group assignments?
A: File: Fact.BOM Quantity Produced Per SCRUBBED.csv
   Column: Item.[Item]
   Sample value: GROUP_005
```

### Question 3: Group Pattern
```
Q: What pattern should the Group follow?
A: Start with: GROUP_
   Followed by: Numbers (any count, like 001, 005, 008)
   Pattern format: GROUP_###
```

### Question 4: What to Check (Simple Choices)
```
Select ONE:
☑ A: Check ALL Child SKUs have a Group
☐ B: Check ALL Child SKUs have matching Group format
☐ C: Check ALL of the above
```

**Default (if unsure):** Choose C (check everything)

---

## Non-Technical User Workflow

### Step 1: Understand What We're Checking
```
We're checking that every child SKU in the BOM has been 
assigned to a group (like GROUP_005).

Think of it like: "Is every child product assigned to a department?"
```

### Step 2: Fill Out the Simple Template
```
Just answer these simple questions:
1. Where's the child SKU info? → Fact.BOM file, Activity1 column
2. Where's the group info? → Fact.BOM file, Item column
3. What's the group pattern? → GROUP_### (e.g., GROUP_005)
4. What to check? → All of above
```

### Step 3: We Create the Validation
```
Developer takes your answers
Creates STEP 5 in the validation script
Test it works
Done!
```

### Step 4: Run & Use It
```
Command: validate-all
Output: New validation in report
Result: See which child SKUs are missing groups
```

---

## Simple Input Form

**Just fill this out in an email or message:**

```
VALIDATION REQUEST: Child SKU Group Assignment

1. File with Child SKU list:
   → Name: _______________
   → Column: _______________
   → Sample value: _______________

2. File with Group assignments:
   → Name: _______________
   → Column: _______________
   → Sample value: _______________

3. Group naming pattern:
   → Starts with: _______________
   → Followed by: _______________
   → Example: _______________

4. What to validate:
   ☑ All child SKUs have a group assigned
   ☑ All groups follow the correct pattern
   ☐ Both of above

DONE!
```

---

## Real Example (Your Case)

### What You Told Us:
```
"in excel Fact.BOM Quantity Produced Per SCRUBBED 
all identified child sku like BOM_01_LOC001_SKU_00324 
in column Activity1.[Activity1]
should have group assigned like GROUP_005 in anything 
like GROUP_ with number , Item.[Item]"
```

### How We Parsed It:
```
File 1 (Child SKU): 
  - Name: Fact.BOM Quantity Produced Per SCRUBBED.csv
  - Column: Activity1.[Activity1]
  - Sample: BOM_01_LOC001_SKU_00324

File 2 (Group):
  - Name: Fact.BOM Quantity Produced Per SCRUBBED.csv
  - Column: Item.[Item]
  - Sample: GROUP_005

Pattern:
  - Starts with: GROUP_
  - Followed by: Numbers
  - Pattern: GROUP_###

Check:
  - All child SKUs have group
  - Group follows pattern
```

### Validation Created:
✅ STEP 5: Child SKU Group Assignment

---

## What The Output Will Look Like

### If All Good ✅
```
STEP 5: CHILD SKU GROUP ASSIGNMENT
────────────────────────────────────

[PASS] All child SKUs have group assignments
  Total child SKUs: 157
  With valid groups: 157
  Missing groups: 0

[PASS] All groups follow pattern GROUP_###
  Valid groups: 157
  Invalid pattern: 0
```

### If Problems Found ❌
```
STEP 5: CHILD SKU GROUP ASSIGNMENT
────────────────────────────────────

[FAIL] Some child SKUs missing group assignments
  Total child SKUs: 157
  With groups: 145
  Missing groups: 12

Failed entries:
  1. BOM_01_LOC001_SKU_00447 (no group)
  2. BOM_01_LOC001_SKU_00259 (no group)
  ... and 10 more

[PASS] All groups follow pattern GROUP_###
```

---

## Common Questions

**Q: Do I need to know PowerShell?**
A: No! Just fill out the simple form with your file and column names.

**Q: How long will it take?**
A: 5 minutes to create the validation after you fill the form.

**Q: Can I change it later?**
A: Yes! Just tell us the new requirements and we'll update it.

**Q: What if files are in different formats?**
A: CSV, Excel, JSON - we can handle them. Just tell us the file name and format.

**Q: What if the column names are different?**
A: No problem! We'll adjust. Just give us the correct column names.

**Q: Can we validate multiple groups?**
A: Yes! If child SKUs can belong to GROUP_001 OR GROUP_002, etc., we handle that.

---

## Decision Tree: Is This What You Need?

```
                     Do you have...?
                            ↓
        ┌────────────────────┼────────────────────┐
        ↓                    ↓                    ↓
    A CSV/Excel         A pattern for       Column names
    with child SKUs?    the group?          for each?
        ↓                    ↓                    ↓
       YES                  YES                 YES
        ↓                    ↓                    ↓
     ✅ YOU CAN USE THIS VALIDATION!
```

---

## Effort Required

### From You (Business User):
- **Time:** 5 minutes
- **Effort:** Fill form
- **Skills:** None needed
- **Output:** List of requirements

### From Us (Developer):
- **Time:** 5 minutes
- **Effort:** Add STEP to script
- **Skills:** PowerShell
- **Output:** Working validation

### From System:
- **Time:** 30 seconds per run
- **Effort:** Auto
- **Output:** Professional report

---

## Getting Started Right Now

### Option 1: Email Us This Form
```
CHILD SKU GROUP VALIDATION REQUEST

File 1 (Child SKUs):
  Name: Fact.BOM Quantity Produced Per SCRUBBED.csv
  Column: Activity1.[Activity1]
  Sample: BOM_01_LOC001_SKU_00324

File 2 (Groups):
  Name: Fact.BOM Quantity Produced Per SCRUBBED.csv
  Column: Item.[Item]
  Sample: GROUP_005

Pattern: GROUP_ followed by numbers (e.g., GROUP_005)

Check both: Has group AND follows pattern

READY!
```

### Option 2: Tell Us In Person
"I need to check that all child SKUs in the BOM file have 
a GROUP assignment like GROUP_005"

→ We'll extract the details and create it!

### Option 3: Copy-Paste Your Requirements
Just paste your requirement like you did:
"Check that all BOM entries have group assignments"

→ We'll ask clarifying questions if needed!

---

## Next Steps

1. **Review this guide** (5 min)
2. **Fill out the form** above (2 min)
3. **Send to developer** (1 min)
4. **Validation added** (5 min)
5. **Run and use** (1 min per run)

**Total setup time: 15 minutes**
**Time to value: Same day!**

---

## Support

**Have questions?**
- Check this guide first
- Ask in plain English
- Describe your data
- We'll handle the rest!

**Need something different?**
- Tell us what you need
- We'll adjust the validation
- Takes 5 minutes
- No extra cost!

---

**Ready to add this validation? Fill the form and let's go!** 🚀
