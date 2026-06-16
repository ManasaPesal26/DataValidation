# Quick Start Guide

## 🚀 Get Running in 5 Minutes

### Step 1: Open Project (1 min)
```
In IntelliJ IDEA:
File → Open
Navigate to: DataValidation folder
Click Open
```

### Step 2: Add Your Data Files (2 min)
```
In IntelliJ project tree:
Right-click "data" folder
Show in Explorer
Copy these 3 files into data/ folder:
  • Line_validation_SCRUBBED.xlsx
  • List of products_Plant_Location_Rates - line 2.xlsx
  • Fact.ItemPrioritization SCRUBBED.csv
```

### Step 3: Run Validation (1 min)
```
Click green Play button (▶) at top
Select "Validate Product Data"
OR press: Ctrl + Shift + F10
```

### Step 4: Check Results (1 min)
```
Results appear in Run console
Or open: reports/validation_report.txt
```

---

## 📊 What You Get

```
✅ STEP 1: Coproduct Lines Check
   Found 17 lines with Coproduct = 'Y'

✅ STEP 2: Mother-Child SKU Verification
   5 Mother SKUs
   2 Child SKUs

✅ STEP 3: Priority Validation
   All 545 items have priority measures
   Children have higher priority than mothers
```

---

## 📁 Project Contents

| Folder | Purpose |
|--------|---------|
| `scripts/` | PowerShell validation scripts |
| `src/validation/` | Configuration file (config.json) |
| `src/docs/` | Validation rules documentation |
| `data/` | Your input files go here |
| `reports/` | Generated validation reports |
| `.idea/` | IntelliJ configuration |

---

## 🎯 Common Tasks

### Task: Change file paths
**File:** `src/validation/config.json`
**Edit:** `files.input` section

### Task: Modify validation rules
**File:** `src/docs/VALIDATION_RULES.md`
**Or:** `src/validation/config.json` rules section

### Task: View detailed rules
**File:** `src/docs/VALIDATION_RULES.md`

### Task: Run from command line
```powershell
.\scripts\Validate-ProductHierarchy.ps1
```

---

## 🔧 Keyboard Shortcuts

| Action | Shortcut |
|--------|----------|
| Run validation | Ctrl+Shift+F10 |
| Open Terminal | Alt+F12 |
| Find file | Ctrl+P |
| Search in project | Ctrl+Shift+F |

---

## ⚠️ Troubleshooting

### "Cannot find file in data/"
**Fix:** Make sure you copied files to `data/` folder

### "Script not found"
**Fix:** Refresh project (F5) or check `scripts/` folder

### No output in console
**Fix:** Check the Run tab at bottom of IntelliJ

---

## 📖 Need More Info?

- **Setup details:** `INTELLIJ_SETUP.md`
- **Project overview:** `README.md`
- **Validation rules:** `VALIDATION_RULES.md` (in src/docs/)
- **Claude integration:** `CLAUDE.md`

---

## Next Steps

1. ✅ Open project in IntelliJ
2. ✅ Copy data files to `data/` folder
3. ✅ Click Run button
4. ✅ Review validation report
5. ✅ Fix any violations
6. ✅ Re-run to verify

---

**Ready? Just click the green Play button!** ▶️
