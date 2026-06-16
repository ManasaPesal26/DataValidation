# Quick Add New Validation - 5 Minute Guide

## The Formula

```
Copy Template + Change 3 Things = New Validation
```

---

## Step-by-Step (Non-Technical)

### 1️⃣ Open the Script
```
File: DataValidation\scripts\Validate-ProductHierarchy-Tabular.ps1
Open with: Notepad (right-click → Edit)
```

### 2️⃣ Find Where to Add
```
Look for: "# ==================== STEP 4: BOM Activity1 Validation ===================="
Add AFTER the closing brace of STEP 4
(Before the final Report output section)
```

### 3️⃣ Copy This Template

```powershell
# ==================== STEP 5: YOUR NAME HERE ====================
$report += "STEP 5: YOUR NAME HERE"
$report += "-" * 100

if (-not (Test-Path $YourFilePath)) {
    $report += "ERROR: File not found - $YourFilePath"
} else {
    try {
        $yourData = Import-Csv $YourFilePath
        
        $failedCount = 0
        foreach ($item in $yourData) {
            if (CONDITION_HERE) {
                $failedCount++
            }
        }

        if ($failedCount -gt 0) {
            $report += "[FAIL] Your error message: $failedCount items"
            $validationResults += New-TableRow "STEP 5: Your Name" "FAIL" "Details" $failedCount
        } else {
            $report += "[PASS] Your success message"
            $validationResults += New-TableRow "STEP 5: Your Name" "PASS" "All items valid" $yourData.Count
        }
        $report += ""

    } catch {
        $report += "ERROR: Failed to validate - $_"
    }
}
```

### 4️⃣ Change These 3 Things

| Change | From | To |
|--------|------|-----|
| **Number & Name** | `STEP 5: YOUR NAME HERE` | `STEP 5: PRICE VALIDATION` |
| **File Path** | `$YourFilePath` | `C:\path\to\your\file.csv` |
| **Your Check** | `CONDITION_HERE` | `[int]$item.Price -lt 10` |

### 5️⃣ Run It!
```powershell
cd DataValidation
.\scripts\Validate-ProductHierarchy-Tabular.ps1
```

### 6️⃣ See Results
```
New STEP 5 appears in output!
Results in validation_report.txt
```

---

## Real Examples (Just Copy-Paste)

### Example 1: Check Product Exists (Easiest - 2 min)

```powershell
# ==================== STEP 5: PRODUCT EXISTS ====================
$report += "STEP 5: CHECK PRODUCT EXISTS"
$report += "-" * 100

$productFile = "C:\data\products.csv"

try {
    $products = Import-Csv $productFile
    $validCount = $products.Count
    
    if ($validCount -gt 0) {
        $report += "[PASS] Found $validCount products"
        $validationResults += New-TableRow "STEP 5: Product Exists" "PASS" "Products found" $validCount
    } else {
        $report += "[FAIL] No products found"
        $validationResults += New-TableRow "STEP 5: Product Exists" "FAIL" "No products" "0"
    }
} catch {
    $report += "ERROR: $_"
}
$report += ""
```

**Change Only:**
- File path
- "STEP 5" number

---

### Example 2: Check Price Range (Easy - 3 min)

```powershell
# ==================== STEP 5: PRICE RANGE ====================
$report += "STEP 5: VALIDATE PRICE RANGE"
$report += "-" * 100

$priceFile = "C:\data\prices.csv"

try {
    $prices = Import-Csv $priceFile
    $invalidCount = 0
    
    foreach ($item in $prices) {
        $price = [float]$item.Price
        if ($price -lt 10 -or $price -gt 1000) {
            $invalidCount++
        }
    }
    
    if ($invalidCount -eq 0) {
        $report += "[PASS] All prices between 10-1000"
        $validationResults += New-TableRow "STEP 5: Price Range" "PASS" "All valid" $prices.Count
    } else {
        $report += "[FAIL] $invalidCount prices outside range"
        $validationResults += New-TableRow "STEP 5: Price Range" "FAIL" "$invalidCount invalid" $invalidCount
    }
} catch {
    $report += "ERROR: $_"
}
$report += ""
```

**Change Only:**
- File path
- Column name (Price)
- Min/max values (10, 1000)

---

### Example 3: Check for Duplicates (Medium - 5 min)

```powershell
# ==================== STEP 5: DUPLICATE SKU ====================
$report += "STEP 5: CHECK DUPLICATE SKU"
$report += "-" * 100

$skuFile = "C:\data\skus.csv"

try {
    $skuData = Import-Csv $skuFile
    $skuList = $skuData."SKU"
    $duplicates = $skuList | Group-Object | Where-Object {$_.Count -gt 1}
    
    if ($duplicates.Count -eq 0) {
        $report += "[PASS] No duplicate SKUs found"
        $validationResults += New-TableRow "STEP 5: Duplicate SKU" "PASS" "All unique" $skuData.Count
    } else {
        $report += "[FAIL] Found $($duplicates.Count) duplicate SKUs"
        $validationResults += New-TableRow "STEP 5: Duplicate SKU" "FAIL" "$($duplicates.Count) duplicates" $duplicates.Count
    }
} catch {
    $report += "ERROR: $_"
}
$report += ""
```

**Change Only:**
- File path
- Column name (SKU)

---

### Example 4: Check Required Fields (Medium - 5 min)

```powershell
# ==================== STEP 5: REQUIRED FIELDS ====================
$report += "STEP 5: VALIDATE REQUIRED FIELDS"
$report += "-" * 100

$dataFile = "C:\data\orders.csv"

try {
    $data = Import-Csv $dataFile
    $emptyCount = 0
    
    foreach ($item in $data) {
        if ([string]::IsNullOrWhiteSpace($item.OrderID) -or
            [string]::IsNullOrWhiteSpace($item.CustomerName) -or
            [string]::IsNullOrWhiteSpace($item.Amount)) {
            $emptyCount++
        }
    }
    
    if ($emptyCount -eq 0) {
        $report += "[PASS] All required fields populated"
        $validationResults += New-TableRow "STEP 5: Required Fields" "PASS" "All complete" $data.Count
    } else {
        $report += "[FAIL] $emptyCount records missing required fields"
        $validationResults += New-TableRow "STEP 5: Required Fields" "FAIL" "$emptyCount incomplete" $emptyCount
    }
} catch {
    $report += "ERROR: $_"
}
$report += ""
```

**Change Only:**
- File path
- Column names (OrderID, CustomerName, Amount)

---

## Modification Cheat Sheet

| Need | Change | Example |
|------|--------|---------|
| Different file | `$FilePath = "..."` | `$FilePath = "C:\data\new.csv"` |
| Different column | `$item.ColumnName` | `$item.Quantity` |
| Different range | `-lt 10 -or -gt 1000` | `-lt 0 -or -gt 100` |
| Different check | `if ($price...` | `if ($date < [datetime]..."` |
| Different message | `"[PASS] Your msg"` | `"[PASS] All dates valid"` |

---

## Common Conditions (Copy-Paste)

### Check if Empty
```powershell
if ([string]::IsNullOrWhiteSpace($item.ColumnName)) {
    # Is empty
}
```

### Check if Number
```powershell
if ([int]$item.Amount -gt 100) {
    # Greater than 100
}
```

### Check if Match
```powershell
if ($item.Status -eq "Active") {
    # Equals "Active"
}
```

### Check if Contains
```powershell
if ($item.Name -like "*Smith*") {
    # Name contains "Smith"
}
```

### Check Date Range
```powershell
$date = [datetime]$item.Date
if ($date -lt [datetime]"2024-01-01") {
    # Date is before 2024-01-01
}
```

---

## Validation Checklist

- [ ] Changed STEP number (5, 6, 7...)
- [ ] Changed description name
- [ ] Changed file path (point to real file)
- [ ] Changed condition/check
- [ ] Changed error/success messages
- [ ] Saved file (Ctrl+S)
- [ ] Ran script
- [ ] Saw STEP in output
- [ ] Checked report file

---

## If Something Breaks

### Check These First:
1. **File path** - Does file exist? Right path?
2. **Column name** - Spelled exactly right?
3. **Syntax** - Missing quote? Extra comma?
4. **Condition** - Logic makes sense?

### Quick Fix:
1. Find your STEP in script
2. Look at working STEP below it (copy that pattern)
3. Reapply your changes
4. Try again

### Still Broken?
1. Delete your new STEP
2. Original 4 STEPs should work
3. Get help to debug

---

## Time Estimates

| Validation | Time | Difficulty |
|-----------|------|-----------|
| Copy file path only | 2 min | ⭐ |
| Check if value exists | 3 min | ⭐ |
| Check number range | 5 min | ⭐⭐ |
| Check for duplicates | 5 min | ⭐⭐ |
| Check multiple columns | 10 min | ⭐⭐⭐ |
| Compare 2 files | 15 min | ⭐⭐⭐ |
| Custom formula | 30+ min | 👨‍💻 Need Dev |

---

## Yes, You Can Do This!

Even with **ZERO PowerShell experience**:
1. Copy template
2. Change 3 things
3. Run script
4. See results

**That's all!** 

You're not writing code - you're filling in blanks like a form.

---

## Get Help

**For simple changes:**
- File path wrong? Ask IT for the correct path
- Column name? Look at the Excel file
- Number range? Ask your manager

**For validation ideas:**
- "Check if X matches Y" - Doable!
- "Find all Z that don't have Q" - Doable!
- "Count how many ABC" - Doable!

**For complex logic:**
- Contact Claude/Developer
- Describe in plain English
- We'll add it in 5 minutes

---

## Success Example

**You wanted:** Validate that all prices are greater than $5

**Steps taken:**
1. Opened script in Notepad ✓
2. Copied template section ✓
3. Changed:
   - STEP 5 number ✓
   - File path ✓
   - Condition to `$price -gt 5` ✓
4. Saved file ✓
5. Ran script ✓
6. **New validation appeared in report!** ✓

**Total time: 4 minutes**
**Coding experience needed: 0**

---

**You've got this! 🚀**
