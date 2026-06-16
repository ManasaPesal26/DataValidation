# IntelliJ Setup Guide

## Opening the Project

### Step 1: Open IntelliJ IDEA
- Launch IntelliJ IDEA
- Click **File → Open**
- Navigate to:
  ```
  C:\Users\manasa.reddy.pesal\OneDrive - Accenture\Desktop\09\DataValidation
  ```
- Click **Open**

### Step 2: Trust the Project
IntelliJ will ask to "Load project". Click **Load**.

### Step 3: Wait for Indexing
IntelliJ will index the project files (takes ~30 seconds). Wait until the progress bar completes.

---

## Running the Validation

### Method 1: Run Configuration (Recommended)
1. Click the **Run** menu
2. Select **Run 'Validate Product Data'**
   - Or press **Ctrl+Shift+F10**
3. Output appears in the Run console at the bottom

### Method 2: Run Button
1. Look at the top toolbar
2. Click the green **Play button** (▶)
3. Select **Validate Product Data** from dropdown

### Method 3: Terminal
1. View → Tool Windows → Terminal
2. Type:
   ```powershell
   .\scripts\Validate-ProductHierarchy.ps1
   ```

---

## Project Structure in IntelliJ

```
DataValidation
├── scripts/              ← PowerShell scripts
│   ├── Validate-ProductHierarchy.ps1
│   └── run-validation.bat
├── src/
│   ├── validation/       ← Configuration
│   │   └── config.json
│   └── docs/             ← Documentation
│       └── VALIDATION_RULES.md
├── data/                 ← Input files (place here)
├── reports/              ← Output reports (generated here)
├── .idea/                ← IntelliJ config
├── CLAUDE.md
├── README.md
└── pom.xml
```

---

## Adding Input Data Files

The project expects these files in the `data/` folder:

1. **Line_validation_SCRUBBED.xlsx**
2. **List of products_Plant_Location_Rates - line 2.xlsx**
3. **Fact.ItemPrioritization SCRUBBED.csv**

### How to Add Files:
1. In IntelliJ, right-click the `data/` folder
2. Select **Show in Explorer**
3. Copy your data files into this folder
4. Refresh in IntelliJ (F5)

---

## Customizing Configuration

Edit `src/validation/config.json` to:
- Change file paths
- Adjust column mappings
- Modify validation rules
- Toggle validations on/off

---

## Viewing Results

After running validation:

1. **Check the Run Console**
   - See immediate output in IntelliJ

2. **Open Report File**
   - Go to `reports/` folder in project
   - Open `validation_report.txt`
   - Or right-click → **Open**

---

## Keyboard Shortcuts

| Action | Shortcut |
|--------|----------|
| Run validation | Ctrl+Shift+F10 |
| Stop execution | Ctrl+F2 |
| Open Terminal | Alt+F12 |
| Refresh project | F5 |
| Find in project | Ctrl+Shift+F |

---

## Troubleshooting

### Issue: "Script not found"
**Solution:** Make sure `Validate-ProductHierarchy.ps1` exists in `scripts/` folder

### Issue: "File not found" during validation
**Solution:** Place input files in `data/` folder or update paths in `config.json`

### Issue: PowerShell execution policy error
**Solution:** Run IntelliJ as Administrator, or update execution policy:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Issue: Changes not reflected after editing
**Solution:** Click the refresh button or press **F5** to reload project

---

## IDE Features

### File Navigation
- Press **Ctrl+P** to quickly open any file in project
- Type filename to search

### Search
- Press **Ctrl+Shift+F** to search within project
- Great for finding validation rules or configurations

### Run History
- Click **Run** menu → **Recent Runs**
- Quickly re-run previous validations

---

## Next Steps

1. ✅ Add your data files to `data/` folder
2. ✅ Click the green Run button
3. ✅ Check `reports/validation_report.txt`
4. ✅ Review violations and fix as needed
5. ✅ Re-run validation to verify fixes

---

## Tips & Tricks

- **Quick run:** Ctrl+Shift+F10
- **View output:** Click "Run" tab at bottom
- **Edit config:** Double-click `config.json` in project tree
- **View rules:** Open `src/docs/VALIDATION_RULES.md`

---

For issues or questions, check:
- `README.md` - Project overview
- `VALIDATION_RULES.md` - Detailed rules
- `CLAUDE.md` - Claude Code integration
