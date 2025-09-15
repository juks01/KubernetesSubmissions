#!/bin/sh

# Path and filename
cd /serverdata/
FILE="random.bin"

# Create a file with random data
dd bs=1024 count=1 </dev/urandom > $FILE
# Create a MD5 checksum hash from the file and write it in a file
md5sum $FILE > $FILE.md5

chown nginx $FILE*

# Start nginx to serve the files with HTTP
exec /usr/sbin/nginx
