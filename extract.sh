#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    
fi

if [[ "$ARCHIVE" == *.gz ]]; then
    gunzip $ARCHIVE
    echo "Decompressing with gzip"

elif [[ "$ARCHIVE" == *.xz ]]; then
    xz -d $ARCHIVE
    echo "Decompressing with xz"

elif [[ "$ARCHIVE" == *.bz2 ]]; then
    bzip2 -d $ARCHIVE
    echo "Decompressing with bzip2"

elif [[ "$ARCHIVE" == *.zip ]]; then
    unzip $ARCHIVE 
    echo "Decompressing with zip"

elif [[ "$ARCHIVE" == *.tar ]]; then
    tar -zxvf $ARCHIVE 
    echo "Decompressing with zip"

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# TODO: COMPUTE THE MD5SUM HASH OF $FILE AND COMPARE IT TO HASH