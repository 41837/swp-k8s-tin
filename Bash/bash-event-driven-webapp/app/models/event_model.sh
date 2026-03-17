#!/bin/bash

create_event_json() {
    local message=$1
    echo "{\"status\":\"success\",\"message\":\"$message\"}"
}