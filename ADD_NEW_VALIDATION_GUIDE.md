# How to Add New Validations - Easy Guide

## Overview

This solution is designed to make it **VERY EASY** for non-technical people to add new validations. No coding experience needed!

---

## What Makes It Easy?

### 1. **Template-Based Structure**
Every validation follows the same pattern - just copy-paste and modify

### 2. **Clear Step-by-Step Format**
Each validation is a separate "STEP" with:
- Input file path
- Validation logic
- Result table entry
- Pass/Fail status

### 3. **Reusable Helper Function**
```powershell
New-TableRow "Rule Name" "PASS/FAIL" "Details" "Count"
```
No need to understand PowerShell - just fill in the blanks!

### 4. **Auto-Generated Reports**
- Tabular format automatically
- Failure details automatically listed
- Summary automatically created

---

## Example: Adding a New Validation (STEP 5)

Let's say you want to validate "Price Ranges" - prices should be between $10 and $1000.

### Step 1: Identify Your Data
```
File: Price_List.csv
Column: Price
Check: All prices between $10 and $1000
```

### Step 2: Copy Template Pattern

In the script, find this section:

```powershell
# ==================== STEP 4: BOM Activity1 Validation ====================
[Your STEP 4 code here]
```

Add AFTER it:

```powershell
# ==================== STEP 5: PRICE RANGE VALIDATION ====================
$report += "STEP 5: PRICE RANGE VALIDATION"
$report += "-" * 100

if (-not (Test-Path $PriceListPath)) {
    $report += "ERROR: File not found - $PriceListPath"
} else {
    try {
        $priceData = Import-Csv $PriceListPath
        
        $invalidPrices = @()
        foreach ($item in $priceData) {
            $price = [float]$item.Price
            if ($price -lt 10 -or $price -gt 1000) {
                $invalidPrices += @{Product = $item.Product; Price = $price}
            }
        }

        if ($invalidPrices.Count -gt 0) {
            $report += "[FAIL] Prices outside valid range (10-1000)"
            $report += "  Invalid count: $($invalidPrices.Count)"
            $validationResults += New-TableRow "STEP 5: Price Ranges" "FAIL" "$($invalidPrices.Count) prices invalid" $invalidPrices.Count
        } else {
            $report += "[PASS] All prices within valid range"
            $validationResults += New-TableRow "STEP 5: Price Ranges" "PASS" "All prices valid" $priceData.Count
        }
        $report += ""

    } catch {
        $report += "ERROR: Failed to validate - $_"
    }
}
```

That's it! The rest is **automatic**:
- ✅ Table entry created
- ✅ Report formatting done
- ✅ Summary generated
- ✅ Failure list shown

### Step 3: Add File Path Parameter

At the top of the script, add:

```powershell
param(
    ...existing params...
    [string]$PriceListPath = "C:\path\to\Price_List.csv"
)
```

### Step 4: Done!

Run the script and your new STEP 5 validation automatically appears in the report!

---

## What Non-Technical People Can Create

### ✅ Easy Validations (5 minutes to add)

1. **Column Existence Check**
   - "Does column X exist in file Y?"
   - Copy-paste template, change column name

2. **Value Range Check**
   - "Are values between X and Y?"
   - Copy-paste template, change min/max

3. **Duplicate Check**
   - "Are there duplicate IDs?"
   - Copy-paste template, change column name

4. **Null/Empty Check**
   - "Are all values populated?"
   - Copy-paste template, change column name

5. **Exact Match Check**
   - "Does column = specific value?"
   - Copy-paste template, change value

### ✅ Medium Validations (15 minutes to add)

6. **Format Check**
   - "Is date in correct format?"
   - "Does SKU match pattern XXX-000?"
   - Copy-paste template, modify regex

7. **Lookup Check**
   - "Do all IDs in File A exist in File B?"
   - Copy-paste template, modify file references

8. **Relationship Check**
   - "For each X, does Y exist?"
   - Copy-paste template, modify relationships

9. **Count Validation**
   - "Are there exactly N records?"
   - Copy-paste template, change count

10. **Conditional Check**
    - "If X = 'Yes', then Y must be populated?"
    - Copy-paste template, modify condition

### ⚠️ Hard Validations (Need Developer)

- Custom algorithms
- Multi-file complex logic
- Machine learning predictions
- External API integrations

---

## Template - Copy & Use

```powershell
# ==================== STEP X: YOUR VALIDATION NAME ====================
$report += "STEP X: YOUR VALIDATION NAME"
$report += "-" * 100

if (-not (Test-Path $YourFilePath)) {
    $report += "ERROR: File not found - $YourFilePath"
} else {
    try {
        # LOAD YOUR DATA
        $yourData = Import-Csv $YourFilePath
        # OR for Excel:
        # $excel = New-Object -ComObject Excel.Application
        # $workbook = $excel.Workbooks.Open($YourFilePath, $null, $true)
        # $worksheet = $workbook.Sheets.Item(1)

        # VALIDATION LOGIC - Your checks here
        $failedRecords = @()
        foreach ($record in $yourData) {
            if (YOUR_CONDITION_HERE) {
                $failedRecords += $record
            }
        }

        # REPORT RESULT
        if ($failedRecords.Count -gt 0) {
            $report += "[FAIL] Your error message"
            $report += "  Failed count: $($failedRecords.Count)"
            $validationResults += New-TableRow "STEP X: Your Rule Name" "FAIL" "Details here" $failedRecords.Count
        } else {
            $report += "[PASS] Your success message"
            $validationResults += New-TableRow "STEP X: Your Rule Name" "PASS" "Details here" $yourData.Count
        }
        $report += ""

    } catch {
        $report += "ERROR: Failed to validate - $_"
    }
}
```

---

## Simple Examples (Copy These Exactly)

### Example 1: Check if Column Exists
```powershell
# Check if "Status" column exists in CSV
$data = Import-Csv $FilePath
if ($data | Get-Member -Name "Status") {
    $report += "[PASS] Status column found"
} else {
    $report += "[FAIL] Status column missing"
}
```

### Example 2: Count Records
```powershell
# Count total records
$data = Import-Csv $FilePath
$count = $data.Count
if ($count -eq 100) {
    $report += "[PASS] Found exactly 100 records"
} else {
    $report += "[FAIL] Expected 100 records, found $count"
}
```

### Example 3: Check for Nulls
```powershell
# Check if all prices are populated
$data = Import-Csv $FilePath
$nullCount = 0
foreach ($item in $data) {
    if ([string]::IsNullOrWhiteSpace($item.Price)) {
        $nullCount++
    }
}
if ($nullCount -eq 0) {
    $report += "[PASS] All prices populated"
} else {
    $report += "[FAIL] $nullCount prices missing"
}
```

### Example 4: Value Range Check
```powershell
# Check if quantity is between 1 and 1000
$data = Import-Csv $FilePath
$invalidCount = 0
foreach ($item in $data) {
    $qty = [int]$item.Quantity
    if ($qty -lt 1 -or $qty -gt 1000) {
        $invalidCount++
    }
}
if ($invalidCount -eq 0) {
    $report += "[PASS] All quantities in valid range"
} else {
    $report += "[FAIL] $invalidCount quantities out of range"
}
```

### Example 5: Check Duplicate IDs
```powershell
# Check for duplicate Product IDs
$data = Import-Csv $FilePath
$ids = $data."Product ID"
$duplicates = $ids | Group-Object | Where-Object {$_.Count -gt 1} | Select-Object Name

if ($duplicates.Count -eq 0) {
    $report += "[PASS] No duplicate IDs found"
} else {
    $report += "[FAIL] Found $($duplicates.Count) duplicate IDs"
}
```

---

## Non-Technical User Workflow

### Day 1: Add Price Range Validation
1. Open script in Notepad
2. Copy template section
3. Find "STEP 4: BOM" section
4. Paste after it
5. Change:
   - "STEP 5" → "STEP 5: PRICE RANGE"
   - "PriceListPath" → actual file path
   - "YOUR_CONDITION_HERE" → `$price -lt 10 -or $price -gt 1000`
6. Save file
7. Run script
8. ✅ New validation appears in report!

### Day 2: Add Duplicate Check
1. Copy template again
2. Paste after STEP 5
3. Change:
   - "STEP 6" → "STEP 6: DUPLICATE SKU"
   - Load your CSV file
   - Copy Example 5 code for duplicate check
4. Save & run
5. ✅ New validation added!

### Day 3: Add Relationship Check
1. Copy template
2. Paste after STEP 6
3. Use two files (Mother SKUs + BOM like existing STEP 4)
4. Copy logic from existing STEP 4
5. Modify for your data
6. Save & run
7. ✅ Complex validation done!

---

## No Coding? Use These Pre-Built Options

If you don't want to code at all, just ask for:

1. **"Check if value X exists in column Y"**
2. **"Count records matching condition Z"**
3. **"Verify all rows have data in column A"**
4. **"Find duplicates in column B"**
5. **"Check if dates are between X and Y"**

These are pre-built patterns - just tell us:
- File name
- Column name
- What to check
- Expected result

We'll add it in 5 minutes!

---

## Skill Progression

### Level 1: No Skills Needed
- Change file paths
- Change column names
- Change numbers (min/max)
- Change text messages

### Level 2: Basic Excel/CSV Knowledge
- Identify which column to check
- Understand your data structure
- Explain validation rules in plain English

### Level 3: Simple Pattern Matching
- Copy-paste template
- Replace variable names
- Run script
- Read results

### Level 4: Light PowerShell
- Understand basic syntax
- Modify conditions
- Add simple validations
- Debug errors

### Level 5: Advanced (Need Developer)
- Complex algorithms
- Custom functions
- Multiple file relationships
- Performance optimization

---

## Adding Validation Without Opening Script

### Option 1: Tell Us Your Requirements

Send us:
```
VALIDATION NAME: Check Product Categories
FILE: Product_Categories.csv
COLUMN TO CHECK: Category
VALID VALUES: Electronics, Clothing, Food, Books
ACTION: Show all invalid categories
```

**We'll add it in 5 minutes!**

### Option 2: Use Configuration File

Instead of editing the script, use a config file:

```json
{
  "validations": [
    {
      "name": "Price Range Check",
      "file": "prices.csv",
      "column": "Price",
      "type": "range",
      "min": 10,
      "max": 1000
    }
  ]
}
```

**Future enhancement: We can make it read from config!**

---

## FAQ

**Q: Do I need to know PowerShell?**
A: No! Just copy-paste templates and change a few words.

**Q: Can I break the script?**
A: Hard to break! Worst case, the new validation just won't run. The other 4 still work.

**Q: How long does it take to add a validation?**
A: Simple check: 5 minutes
Medium check: 15 minutes
Complex check: Need developer

**Q: Can I add 10 validations?**
A: Yes! Just repeat the template 10 times.

**Q: What if my validation needs special logic?**
A: Easy fixes:
- Change the condition (if/else)
- Change the comparison operators
- Copy logic from existing steps

**Q: Can I see the old code to understand patterns?**
A: Yes! Look at STEP 1, 2, 3, 4 in the script - they're all templates!

---

## Maintenance

### When to Add New Validation
- New file format to validate
- New business rule
- New compliance requirement
- New error pattern found

### How to Test New Validation
1. Add validation to script
2. Run: `.\Validate-ProductHierarchy-Tabular.ps1`
3. Check console output
4. Check `validation_report.txt`
5. Look for your new STEP in report

### How to Debug
If validation doesn't run:
1. Check file path is correct
2. Check column name is spelled right
3. Check file exists
4. Read error message in report
5. Ask for help!

---

## What This Solution Provides

✅ **Easy Framework** - Template-based, copy-paste friendly
✅ **No Coding** - Can be done with just editing text
✅ **Auto-Reporting** - Results appear in formatted table
✅ **Scalable** - Add 1 or 100 validations
✅ **Maintainable** - Clear structure, easy to modify
✅ **Non-Technical** - Business users can maintain it

---

## Bottom Line

**You can add new validations WITHOUT being a programmer!**

- Copy template → 30 seconds
- Modify names/paths → 2 minutes
- Run script → 30 seconds
- View results → 1 minute

**Total: ~5 minutes per simple validation**

Non-technical users can maintain and extend this solution themselves! 🎉
