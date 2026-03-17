#!/bin/bash

source app/events/event_handler.sh

PORT=8080

echo "Starting Bash Event Driven Server on port $PORT..."

while true; do
    # รับ request
    REQUEST=$(nc -l -p $PORT)

    # ดึง path จาก HTTP request
    PATH=$(echo "$REQUEST" | head -n 1 | awk '{print $2}')

    RESPONSE=$(handle_event "$PATH")

    # ส่ง HTTP response
    echo -e "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\n\r\n$RESPONSE" | nc -l -p $PORT
done