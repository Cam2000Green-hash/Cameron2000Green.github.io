#!/usr/bin/env bash
# Original assignment: Cameron Green — main menu, validation, and integration.
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || exit 1
source "$script_dir/length_weight.sh" || exit 1
source "$script_dir/temperature_volume.sh" || exit 1

usage() {
    printf '%s\n' 'Usage: bash convert.sh [CATEGORY VALUE FROM TO]' \
        'Run without arguments for the interactive menu.' \
        'length: m km cm in ft mi' 'weight: g kg lb oz' \
        'temperature: C F K' 'volume: ml l cup gal (US customary)'
}

units_for() {
    case "$1" in
        length) printf 'm km cm in ft mi' ;;
        weight) printf 'g kg lb oz' ;;
        temperature) printf 'c f k' ;;
        volume) printf 'ml l cup gal' ;;
        *) return 1 ;;
    esac
}

convert() {
    local category=$1 value=$2 from=${3,,} to=${4,,}
    local units result
    if ! units=$(units_for "$category"); then
        printf 'Unknown category: %s\n' "$category" >&2
        return 2
    fi
    if [[ ! $value =~ ^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?$ ]]; then
        printf 'Enter a valid number.\n' >&2
        return 2
    fi
    if [[ -z $from || -z $to || $from == *[[:space:]]* || $to == *[[:space:]]* ||
          " $units " != *" $from "* || " $units " != *" $to "* ]]; then
        printf 'Unsupported unit. Choose from: %s\n' "$units" >&2
        return 2
    fi

    case "$category" in
        length) result=$(scale_value "$value" "$(length_factor "$from")" "$(length_factor "$to")") ;;
        weight) result=$(scale_value "$value" "$(weight_factor "$from")" "$(weight_factor "$to")") ;;
        volume) result=$(scale_value "$value" "$(volume_factor "$from")" "$(volume_factor "$to")") ;;
        temperature) result=$(convert_temperature "$value" "$from" "$to") ;;
    esac
    if [[ $? != 0 || ! $result =~ ^-?[0-9]+([.][0-9]+)?([eE][+-]?[0-9]+)?$ ]]; then
        printf 'Value or result is outside the supported numeric range.\n' >&2
        return 2
    fi
    if [[ $category == temperature ]]; then
        from=${from^^}
        to=${to^^}
    fi
    printf '%s %s = %s %s\n' "$value" "$from" "$result" "$to"
}

menu() {
    local choice category value from to
    while true; do
        printf '\nUnit Conversion Tool\n1. Length\n2. Weight\n3. Temperature\n4. Volume\n0. Exit\nChoice: '
        IFS= read -r choice || break
        case "$choice" in
            1) category=length ;;
            2) category=weight ;;
            3) category=temperature ;;
            4) category=volume ;;
            0) break ;;
            *) printf 'Invalid choice. Enter 0 through 4.\n'; continue ;;
        esac

        printf 'Units: %s\nValue: ' "$(units_for "$category")"
        IFS= read -r value || break
        printf 'From unit: '
        IFS= read -r from || break
        printf 'To unit: '
        IFS= read -r to || break
        convert "$category" "$value" "$from" "$to"
    done
    printf '\nGoodbye.\n'
}

if [[ $# == 1 && ( $1 == --help || $1 == -h ) ]]; then
    usage
    exit 0
fi
if [[ $# != 0 && $# != 4 ]]; then
    usage >&2
    exit 2
fi
if ! command -v awk >/dev/null 2>&1; then
    printf 'This program requires awk.\n' >&2
    exit 1
fi

if [[ $# == 0 ]]; then
    menu
else
    convert "$@"
fi
