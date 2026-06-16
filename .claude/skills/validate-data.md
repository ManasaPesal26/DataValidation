# validate-data

**Run product hierarchy and prioritization validation**

## Usage

```
validate-data
validate-data --report <path>
validate-data -OutputPath "C:\custom\path\report.txt"
```

## Description

Executes comprehensive validation on your data files:

1. **Coproduct Lines Check** - Finds lines with Coproduct = 'Y'
2. **Mother-Child SKU Verification** - Validates SKU hierarchy structure
3. **Priority Validation** - Ensures all items have priorities and children have higher priority than mothers

## Examples

### Basic usage
```
validate-data
```

### Custom output location
```
validate-data -OutputPath "C:\reports\my_validation.txt"
```

### With report path flag
```
validate-data --report validation_results.txt
```

## What It Validates

### RULE 1: Coproduct Lines
✓ Identifies all lines with Coproduct = 'Y'
✓ Reports BU, Location, Plant, Line details

### RULE 2: Mother-Child SKU Structure
✓ Verifies Mother SKUs exist
✓ Verifies Child SKUs exist  
✓ Validates hierarchy relationships

### RULE 3: Priority Measures
✓ All items have priority values populated
✓ Child priorities are higher than mother priorities
✓ Lower number = Higher priority

## Output

Generates `validation_report.txt` (or custom path) with:
- ✅ PASS/FAIL status for each rule
- Detailed counts and listings
- Any violations found
- Execution timestamp

## Files Required

Place these in the `data/` folder:
- `Line_validation_SCRUBBED.xlsx`
- `List of products_Plant_Location_Rates - line 2.xlsx`
- `Fact.ItemPrioritization SCRUBBED.csv`

## Options

| Option | Description | Default |
|--------|-------------|---------|
| `-OutputPath` | Where to save the report | `validation_report.txt` |
| `--report` | Alternative flag for output path | `validation_report.txt` |

## See Also

- `README.md` - Project overview
- `VALIDATION_RULES.md` - Detailed validation rules
- `QUICK_START.md` - 5-minute setup guide
