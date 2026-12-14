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

# Compresses $FILE using GZIP
if [[ "$COMPRESSION" == GZIP ]]; then
    gzip "$FILE"
    echo "Compressed $FILE using GZIP"
    
# Compresses $FILE using xz
elif [[ "$COMPRESSION" == XZ ]]; then
    xz "FILE"
    echo "Compressed $FILE using xz"

elif [[ "$COMPRESSION" == BZIP2 ]]; then
    # TODO: COMPRESS $FILE USING BZIP2

elif [[ "$COMPRESSION" == ZIP ]]; then
    # TODO: COMPRESS $FILE to $ZIP USING ZIP

elif [[ "$COMPRESSION" == TAR ]]; then
    # TODO: COMPRESS $FILE to $ARCHIVE USING TAR

else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi