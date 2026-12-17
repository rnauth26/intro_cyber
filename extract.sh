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
# Decompresses $ARCHIVE with gzip
if [[ "$ARCHIVE" == *.gz ]]; then
    gunzip $ARCHIVE
    echo "Decompressing with gzip"

# Decompresses $ARCHIVE with xz
elif [[ "$ARCHIVE" == *.xz ]]; then
    xz -d $ARCHIVE
    echo "Decompressing with xz"

# Decompresses $ARCHIVE with bzip2
elif [[ "$ARCHIVE" == *.bz2 ]]; then
    bzip2 -d $ARCHIVE
    echo "Decompressing with bzip2"

# Decompresses $ARCHIVE with zip
elif [[ "$ARCHIVE" == *.zip ]]; then
    unzip $ARCHIVE 
    echo "Decompressing with zip"

# Decompresses $ARCHIVE with tar
elif [[ "$ARCHIVE" == *.tar ]]; then
    tar -xzvf $ARCHIVE 
    echo "Decompressing with tar"

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# Computes the MD5 hash and compares it to the provided hash
md5sum -c "$HASH"
echo "Stored the output in $HASH"