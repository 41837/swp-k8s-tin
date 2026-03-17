#!/bin/bash

mkdir -p logs
touch logs/app.log

echo "Starting server on port 8080..."

ncat -l 8080 --keep-open --exec "bash app/handler.sh"