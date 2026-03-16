package handlers

import (
	"encoding/json"
	"net/http"
	"time"

	"go-event-api/logger"
	"go-event-api/models"
)

func EventHandler(w http.ResponseWriter, r *http.Request) {

	logger.Log("API Event Triggered")

	response := models.Response{
		Status:  "success",
		Message: "Go Event Driven API",
		Time:    time.Now(),
	}

	w.Header().Set("Content-Type", "application/json")

	json.NewEncoder(w).Encode(response)
}