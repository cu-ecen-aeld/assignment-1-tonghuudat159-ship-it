#!/bin/sh
if [ "$#" -ne 2 ]; then
    echo "Loi: sai so tham so."
    exit 1
fi

writefile="$1"
writestr="$2"

dirname=$(dirname  "$writefile")
mkdir -p "$dirname"

if [ $? -ne 0 ]; then
    echo "Loi: khong the tao thu muc."
    exit 1
fi

echo "$writestr" > "$writefile"

if [ $? -ne 0 ]; then
    echo "Loi: khong the ghi vao file."
    exit 1
fi
