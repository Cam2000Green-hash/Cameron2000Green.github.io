#!/usr/bin/env bash
# Original assignment: Joseph Filippazzo — temperature and volume conversions.

# Volume factors are in litres. Cup and gallon are US customary units.
volume_factor() {
    case "$1" in
        ml) printf 0.001 ;;
        l) printf 1 ;;
        cup) printf 0.2365882365 ;;
        gal) printf 3.785411784 ;;
    esac
}

convert_temperature() {
    LC_ALL=C awk -v value="$1" -v from="$2" -v to="$3" '
        BEGIN {
            if (from == to) {
                result = value + 0
            } else {
                celsius = value + 0
                if (from == "f") celsius = (value - 32) * (5 / 9)
                if (from == "k") celsius = value - 273.15

                result = celsius
                if (to == "f") result = celsius * (9 / 5) + 32
                if (to == "k") result = celsius + 273.15
            }
            printf "%.10g\n", result
        }'
}
