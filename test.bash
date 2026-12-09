#!/bin/bash -xv
# SPDX-FileCopyrightText: 2026 YUKIFUMI ITOHIYA
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目が違うよ"
    res=1
}

res=0

out=$(echo "." | ./access100)
[ "$?" = 0 ]      || ng "$LINENO"
echo "$out" | grep -q "access100" || ng "$LINENO"

out=$(echo "." | ./access100 2)
[ "$?" = 0 ]      || ng "$LINENO"
lines=$(echo "$out" | wc -l)
[ "$lines" -le 2 ] || ng "$LINENO"

out=$(echo "." | ./access100 abc 2>/dev/null)
[ "$?" != 0 ]     || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo -n "" | ./access100 2>/dev/null)
[ "$?" != 0 ]     || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

[ "$res" = 0 ] && echo "OK"
exit $res
