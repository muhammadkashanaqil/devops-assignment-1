#!/bin/bash

URL="http://localhost"

CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$CODE" = "200" ]; then
    echo "OK"
    exit 0
else
    echo "FAIL: $CODE"
    exit 1
fi
