# a. Source Code

go-event-api
│
├── handlers
│   └── api.go
│
├── models
│   └── response.go
│
├── logger
│   └── logger.go
│
├── main.go
├── go.mod
└── go.sum

Source Code หลักของระบบอยู่ในไฟล์

main.go  
handlers/api.go

------------------------------------------------------------------------

# b. Package Manager

โปรเจคนี้ใช้ Go Modules เป็น Package Manager สำหรับจัดการ Library และ Dependency ต่าง ๆ

Example commands:
  go run main.go
  go mod init go-event-api
  go mod tidy

------------------------------------------------------------------------

# c. Dependency File

ไฟล์ที่ใช้จัดการ Dependency คือ

go.mod  
go.sum

------------------------------------------------------------------------

# d. App Runtime & Executable

Application นี้ทำงานบน Go Runtime

go build จะสร้าง executable file เช่น

go-event-api.exe (Windows)

หรือ

go-event-api (Linux / macOS)

Executable file สามารถรันได้โดยตรง เช่น

./go-event-api

------------------------------------------------------------------------