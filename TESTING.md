# Testing

Manual testing of the Room Renovation Estimator app, plus the automated tests in `test/widget_test.dart`.

## Bugs found and confirmed

| # | Where | What happened | Status |
|---|-------|---------------|--------|
| 1 | Room, Paint, Floor tabs | Fields accepted 0 and negative numbers, so the estimate showed wrong or zero results | Fixed: only numbers greater than 0 are accepted |
| 2 | All tabs | Values typed in a field were lost when switching to another tab before pressing Enter | Fixed: values are saved while typing |
| 3 | Reset button | After pressing Reset, the old values still showed in the text fields | Fixed: Reset clears every tab and goes back to the Room tab |

## Manual test checklist

| Test | Expected result | Result |
|------|-----------------|--------|
| Open the app with the default room | Summary total is $460 | Pass |
| Type letters in a number field | The value is not accepted | Pass |
| Type 0 or a negative number | The value is not accepted | Pass |
| Change a value, then switch tabs | The value is kept and the Summary updates | Pass |
| Change the number of paint coats | Liters and paint cost update | Pass |
| Change the tile size or roll width | Tiles / rolls and floor cost update | Pass |
| Turn the waste checkbox on and off | Floor amount changes | Pass |
| Pick a paint color | The color shows on the Summary card | Pass |
| Press Reset | All tabs go back to the default values | Pass |
| Turn dark mode on and off | All tabs are readable in both modes | Pass |

## Automated tests

Run with:

```bash
flutter test
```

The tests check the estimator with the default room: wall area 49.1 m², 10 L of paint, 62 tiles, 11 rolls and a $460 total. All 5 tests pass.
