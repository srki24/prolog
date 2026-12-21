#!/bin/bash

N=$1
for i in $(seq 1 $N)
do
    VALUE=$(openssl rand -hex 8)
    curl -X POST localhost:8080 -d  "{\"record\": {\"value\": \"$VALUE\"}}"
    echo
done