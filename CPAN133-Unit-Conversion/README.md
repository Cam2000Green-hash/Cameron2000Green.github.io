# CPAN133 Unit Conversion Tool

This Bash program converts length, weight, temperature, and volume. It requires Bash 4 or newer and the standard Unix `awk` utility for decimal arithmetic.

## Run it

From this folder, run `bash convert.sh` for the menu. Choose a category, enter a number and two unit codes, and repeat as needed. Enter `0` at the main menu to exit.

You can also pass a category, value, source unit, and destination unit on the command line.

```text
$ bash convert.sh length 1 mi km
1 mi = 1.609344 km
$ bash convert.sh weight 1500 g kg
1500 g = 1.5 kg
$ bash convert.sh temperature 32 F K
32 F = 273.15 K
$ bash convert.sh volume 16 cup gal
16 cup = 1 gal
```

| Category | Unit codes |
| --- | --- |
| length | `m` metres, `km` kilometres, `cm` centimetres, `in` inches, `ft` feet, `mi` miles |
| weight | `g` grams, `kg` kilograms, `lb` pounds, `oz` ounces |
| temperature | `C` Celsius, `F` Fahrenheit, `K` Kelvin |
| volume | `ml` millilitres, `l` litres, `cup` US customary cups, `gal` US gallons |

Use a decimal point for fractions. Unit codes are case-insensitive. Results display up to 10 significant digits. Invalid command-line input exits with status 2. In the menu, an invalid conversion returns you to the main menu.

## How the program works

The main script uses functions for input and conversion, a loop to repeat the menu, and conditionals to validate entries and select the calculation. Length, weight, and volume use factors relative to a base unit. Temperature conversions use Celsius as the intermediate scale.

| Source file | Role in the team proposal |
| --- | --- |
| `convert.sh` | Cameron Green, team lead, main menu, integration |
| `length_weight.sh` | Micheal Zito, length and weight |
| `temperature_volume.sh` | Joseph Filippazzo, temperature and volume |
| `test_converter.sh` | Shared testing and review |

## Test and demonstrate

Run `bash test_converter.sh`. It checks Bash syntax, known conversion results, invalid input, menu recovery, and exit behavior. Expected summary: `24 passed, 0 failed`.

For an in-class demo, open the menu and convert `2 m` to `cm`. Try an invalid menu choice, then perform another valid conversion and exit with `0`. Show a command-line example and run the test script.
