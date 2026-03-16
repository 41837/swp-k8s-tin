package logger

import (
	"log"
	"os"
)

var Logger *log.Logger

func init() {

	file, _ := os.OpenFile("app.log", os.O_CREATE|os.O_APPEND|os.O_WRONLY, 0666)

	Logger = log.New(file, "", log.Ldate|log.Ltime)
}

func Log(message string) {
	Logger.Println(message)
}