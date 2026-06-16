# Product Hierarchy & Prioritization Validation Tool

A comprehensive validation tool for checking data integrity across multiple Excel and CSV files.

## Overview

This project validates:
1. **Coproduct Lines** - Identifies lines with Coproduct = 'Y' in Line_validation_SCRUBBED.xlsx
2. **Mother-Child SKU Hierarchy** - Verifies SKU relationships in product list
3. **Priority Measures** - Validates prioritization rules and hierarchy

## Project Structure

```
DataValidation/
├── scripts/
│   ├── Validate-ProductHierarchy.ps1      # Main validation script
│   ├── run-validation.bat                 # Batch runner
│   └── validate.sh                        # Shell wrapper
├── src/
│   ├── validation/
│   │   └── config.json                    # Configuration file
│   └── docs/
│       └── VALIDATION_RULES.md            # Rules documentation
├── data/
│   ├── Line_validation_SCRUBBED.xlsx      # Input: Line data
│   ├── List of products_Plant_Location_Rates - line 2.xlsx  # Input: SKU hierarchy
│   └── Fact.ItemPrioritization SCRUBBED.csv # Input: Priority data
├── reports/
│   └── validation_report.txt              # Generated output
├── .idea/                                 # IntelliJ configuration
├── CLAUDE.md                              # Claude Code instructions
├── README.md                              # This file
└── pom.xml                                # Maven project file (optional)
```

## Quick Start

### Option 1: IntelliJ Run Configuration
1. Open IntelliJ
2. Run → Edit Configurations → Add PowerShell
3. Script: `scripts/Validate-ProductHierarchy.ps1`
4. Working Directory: Project root
5. Click Run

### Option 2: Command Line
```powershell
cd DataValidation
.\scripts\Validate-ProductHierarchy.ps1
```

### Option 3: Batch File
```batch
cd DataValidation
run-validation.bat
```

## Validation Rules

### RULE 1: Coproduct Lines
- Scans Line_validation_SCRUBBED.xlsx for Coproduct = 'Y'
- Reports all matching lines with details

### RULE 2: Mother-Child SKU Structure
- Verifies mother-child relationships exist
- Validates SKU assignments in product list

### RULE 3: Priority Validation
- **Every item must have a Priority measure**
- **Every Child must have HIGHER priority (lower number) than Mother**
- Priority scale: Lower number = Higher priority

## Output

Generates `reports/validation_report.txt` with:
- ✅ PASS/FAIL status for each rule
- Detailed counts and listings
- Violation details if any
- Timestamps and execution info

## Requirements

- PowerShell 5.0+
- Excel installed (for .xlsx file reading)
- Windows OS

## Configuration

Edit `src/validation/config.json` to customize:
- File paths
- Column mappings
- Output locations
- Validation thresholds

## Troubleshooting

### Issue: File not found
**Solution:** Ensure input files exist in `data/` directory

### Issue: Priority validation failed
**Solution:** Check that children SKUs have lower priority numbers than mothers

### Issue: Excel files not readable
**Solution:** Close files in Excel before running validation

## Contributing

To add new validation rules:
1. Edit `Validate-ProductHierarchy.ps1`
2. Add validation logic
3. Update VALIDATION_RULES.md
4. Test with sample data

## Support

For issues or questions:
- Check CLAUDE.md for Claude Code integration
- Review validation output in reports/
- Run with verbose output: Add `-Verbose` flag

## License

Internal Use Only - Accenture
