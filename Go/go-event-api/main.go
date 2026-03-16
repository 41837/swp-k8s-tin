package main

import (
	"fmt"
	"net/http"

	"go-event-api/handlers"
)

func main() {

	http.HandleFunc("/api/event", handlers.EventHandler)

	fmt.Println("Server running at http://localhost:8080")

	http.ListenAndServe(":8080", nil)
}