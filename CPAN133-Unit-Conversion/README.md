# CPAN133 Unit Conversion Tool

Convert length, weight, temperature, and volume. You need Bash 4 or later and `awk`.

## Run it

Open this folder in Bash and run:

```bash
bash convert.sh
```

Pick a category, enter a number, and enter the unit codes. Enter `0` to quit.

You can also run a conversion in one line:

```bash
bash convert.sh length 1 mi km
```

This prints `1 mi = 1.609344 km`.

## Unit codes

| Category | Codes |
| --- | --- |
| Length | `m`, `km`, `cm`, `in`, `ft`, `mi` |
| Weight | `g`, `kg`, `lb`, `oz` |
| Temperature | `C`, `F`, `K` |
| Volume | `ml`, `l`, `cup`, `gal` |

Cups and gallons use US measurements.

## Run the tests

```bash
bash test_converter.sh
```

Expected result: `24 passed, 0 failed`.
