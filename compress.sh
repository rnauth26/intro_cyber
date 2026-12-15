#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi


# Computes the MD5 hash
md5sum "$FILE" > "$HASH"
echo "Stored the output in $HASH"

# Compresses $FILE using gzip
if [[ "$COMPRESSION" == GZIP ]]; then
    gzip $FILE
    echo "Compressing with gzip"
    
# Compresses $FILE using xz
elif [[ "$COMPRESSION" == XZ ]]; then
    xz $FILE
    echo "Compressing with xz"

# Compresses $FILE using bzip2
elif [[ "$COMPRESSION" == BZIP2 ]]; then
    bzip2 $FILE
    echo "Compressing with bzip2"

# Compresses $FILE with zip
elif [[ "$COMPRESSION" == ZIP ]]; then
    zip "$ARCHIVE" "$FILE"
    echo "Compressing with zip"

# Compresses $FILE with tar
elif [[ "$COMPRESSION" == TAR ]]; then
    tar -czvf "$ARCHIVE" "$FILE"

    echo "Compressing with tar"


else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi