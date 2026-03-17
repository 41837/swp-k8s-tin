#!/bin/bash

source app/models/event_model.sh
source app/utils/logger.sh

handle_event() {
    local path=$1

    log_info "Request path: $path"

    if [[ "$path" == "/api/event" ]]; then
        create_event_json "Hello from Bash (Windows + ncat)"
    else
        echo "{\"status\":\"error\",\"message\":\"Not Found\"}"
    fi
}