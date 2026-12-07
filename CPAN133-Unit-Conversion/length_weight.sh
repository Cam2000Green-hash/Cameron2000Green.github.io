#!/usr/bin/env bash
# Original assignment: Micheal Zito — length and weight conversions.

# Length factors are expressed in metres.
length_factor() {
    case "$1" in
        m) printf 1 ;;
        km) printf 1000 ;;
        cm) printf 0.01 ;;
        in) printf 0.0254 ;;
        ft) printf 0.3048 ;;
        mi) printf 1609.344 ;;
    esac
}

# Weight factors are expressed in kilograms.
weight_factor() {
    case "$1" in
        kg) printf 1 ;;
        g) printf 0.001 ;;
        lb) printf 0.45359237 ;;
        oz) printf 0.028349523125 ;;
    esac
}

# Convert through the base unit using decimal arithmetic.
scale_value() {
    LC_ALL=C awk -v value="$1" -v from="$2" -v to="$3" \
        'BEGIN { printf "%.10g\n", (value + 0) * (from / to) }'
}
