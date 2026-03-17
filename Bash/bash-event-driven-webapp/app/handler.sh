#!/bin/bash

source app/events/event_handler.sh

# อ่าน HTTP request
read request_line

# ตัวอย่าง: GET /api/event HTTP/1.1
path=$(echo $request_line | awk '{print $2}')

response=$(handle_event "$path")

# ส่ง HTTP response
echo -e "HTTP/1.1 200 OK\r"
echo -e "Content-Type: application/json\r"
echo -e "\r"
echo -e "$response"