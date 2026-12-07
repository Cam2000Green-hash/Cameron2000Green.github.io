#!/usr/bin/env bash
set -u
cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1
passed=0
failed=0

check() {
    local expected_status=$1 expected_output=$2 actual status=0
    shift 2
    actual=$("$@" 2>&1) || status=$?
    if [[ $status == "$expected_status" && $actual == *"$expected_output"* ]]; then
        printf 'PASS %s\n' "$expected_output"
        ((passed += 1))
    else
        printf 'FAIL expected status %s and output containing %s, got status %s and %s\n' \
            "$expected_status" "$expected_output" "$status" "$actual"
        ((failed += 1))
    fi
}

for script in *.sh; do
    bash -n "$script" || exit 1
done
check 0 '1 mi = 1.609344 km' bash convert.sh length 1 mi km
check 0 '2.54 cm = 1 in' bash convert.sh length 2.54 cm in
check 0 '3 ft = 0.9144 m' bash convert.sh length 3 ft m
check 0 '16 oz = 1 lb' bash convert.sh weight 16 oz lb
check 0 '1500 g = 1.5 kg' bash convert.sh weight 1500 g kg
check 0 '0 C = 32 F' bash convert.sh temperature 0 C F
check 0 '32 F = 273.15 K' bash convert.sh temperature 32 F K
check 0 '273.15 K = 0 C' bash convert.sh temperature 273.15 K C
check 0 '-40 F = -40 C' bash convert.sh temperature -40 F C
check 0 '16 cup = 1 gal' bash convert.sh volume 16 cup gal
check 0 '2.5 l = 2500 ml' bash convert.sh volume 2.5 l ml
check 0 '1e3 ml = 1 l' bash convert.sh volume 1e3 ml l
check 0 'Usage:' bash convert.sh --help
check 2 'Usage:' bash convert.sh length 1
check 2 'Unknown category' bash convert.sh time 1 s m
check 2 'Unsupported unit' bash convert.sh length 1 ft kg
check 2 'Enter a valid number' bash convert.sh length abc ft m
check 2 'outside the supported numeric range' bash convert.sh length 1e999 ft m

menu_session() {
    printf 'oops\n1\n2\nm\ncm\n3\nno\nc\nf\n4\n1\ngal\ncup\n0\n' | bash convert.sh
}
check 0 'Invalid choice' menu_session
check 0 '2 m = 200 cm' menu_session
check 0 'Enter a valid number' menu_session
check 0 '1 gal = 16 cup' menu_session
check 0 'Goodbye.' menu_session
check 0 'Goodbye.' bash -c 'printf "1\n" | bash convert.sh'

printf '\n%s passed, %s failed\n' "$passed" "$failed"
[[ $failed == 0 ]]
